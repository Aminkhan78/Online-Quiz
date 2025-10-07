// Source questions: prefer server-provided when available, fallback to demo
const demoQuestions = [
    { id: 1, text: 'What is the capital of France?', options: ['Berlin', 'Madrid', 'Paris', 'Rome'], correct: 2 },
    { id: 2, text: '2 + 2 equals?', options: ['3', '4', '5', '6'], correct: 1 },
    { id: 3, text: 'Which is a JavaScript framework?', options: ['Django', 'Laravel', 'React', 'Rails'], correct: 2 },
];
const serverQuestions = Array.isArray(window.serverQuestions) ? window.serverQuestions : null;
const QUESTIONS = serverQuestions && serverQuestions.length ? serverQuestions : demoQuestions;

// State
let state = {
    idx: 0,
    answers: new Map(), // questionId -> selectedIndex
    theme: localStorage.getItem('theme') || (matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark')
};

// Elements
const root = document.documentElement;
const quizCard = document.getElementById('quizCard');
const questionMeta = document.getElementById('questionMeta');
const questionText = document.getElementById('questionText');
const optionsForm = document.getElementById('optionsForm');
const progressBar = document.getElementById('progressBar');
const prevBtn = document.getElementById('prevBtn');
const nextBtn = document.getElementById('nextBtn');
const skipBtn = document.getElementById('skipBtn');
const themeToggle = document.getElementById('themeToggle');
const resultModal = document.getElementById('resultModal');
const resultSummary = document.getElementById('resultSummary');
const answerReview = document.getElementById('answerReview');
const retryBtn = document.getElementById('retryBtn');

// Theme init
function applyTheme(theme) {
    document.body.setAttribute('data-theme', theme);
    themeToggle.setAttribute('aria-pressed', theme === 'dark' ? 'true' : 'false');
}
applyTheme(state.theme);
themeToggle.addEventListener('click', () => {
    state.theme = state.theme === 'dark' ? 'light' : 'dark';
    localStorage.setItem('theme', state.theme);
    applyTheme(state.theme);
});

// Render helpers
function renderProgress() {
    const pct = ((state.idx) / QUESTIONS.length) * 100;
    progressBar.style.setProperty('--progress', pct + '%');
}

function renderQuestion() {
    const q = QUESTIONS[state.idx];
    questionMeta.textContent = `Question ${state.idx + 1} of ${QUESTIONS.length}`;
    questionText.textContent = q.text;

    optionsForm.innerHTML = '';
    q.options.forEach((label, i) => {
        const selected = state.answers.get(q.id) === i;
        const wrapper = document.createElement('label');
        wrapper.className = 'option' + (selected ? ' selected' : '');
        wrapper.setAttribute('role', 'button');
        wrapper.setAttribute('tabindex', '0');
        wrapper.setAttribute('aria-pressed', String(selected));

        const input = document.createElement('input');
        input.type = 'radio';
        input.name = 'option';
        input.value = String(i);
        if (selected) input.checked = true;

        const chip = document.createElement('span');
        chip.className = 'chip';
        chip.textContent = String.fromCharCode(65 + i);

        const span = document.createElement('span');
        span.className = 'label';
        span.textContent = label;

        // Interaction
        function select() {
            state.answers.set(q.id, i);
            document.querySelectorAll('.option').forEach(el => { el.classList.remove('selected'); el.setAttribute('aria-pressed', 'false'); });
            wrapper.classList.add('selected');
            wrapper.setAttribute('aria-pressed', 'true');
        }

        wrapper.addEventListener('click', select);
        wrapper.addEventListener('keydown', (e) => {
            if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); select(); }
        });

        wrapper.appendChild(input);
        wrapper.appendChild(chip);
        wrapper.appendChild(span);
        optionsForm.appendChild(wrapper);
    });

    prevBtn.disabled = state.idx === 0;
    nextBtn.textContent = state.idx === QUESTIONS.length - 1 ? 'Finish' : 'Next (N)';
    renderProgress();
}

// Controls
function next() {
    if (state.idx < QUESTIONS.length - 1) {
        state.idx++;
        renderQuestion();
    } else {
        showResults();
    }
}
function prev() { if (state.idx > 0) { state.idx--; renderQuestion(); } }
function skip() { next(); }

nextBtn.addEventListener('click', next);
prevBtn.addEventListener('click', prev);
skipBtn.addEventListener('click', skip);
document.addEventListener('keydown', (e) => {
    if (e.target.closest('.option')) return; // avoid stealing focus when picking option
    if (e.key.toLowerCase() === 'n') next();
    if (e.key.toLowerCase() === 'p') prev();
});

// Results
function showResults() {
    let score = 0;
    const review = [];
    QUESTIONS.forEach((q) => {
        const selected = state.answers.get(q.id);
        const isCorrect = selected === q.correct;
        if (isCorrect) score++;
        review.push({ q, selected, isCorrect });
    });

    const percentage = Math.round((score / QUESTIONS.length) * 100);
    resultSummary.textContent = `You scored ${score} / ${QUESTIONS.length} (${percentage}%)`;

    answerReview.innerHTML = '';
    review.forEach(({ q, selected, isCorrect }) => {
        const div = document.createElement('div');
        div.className = 'review-item';
        const selectedLabel = selected != null ? `${String.fromCharCode(65 + selected)}. ${q.options[selected]}` : 'No answer';
        const correctLabel = `${String.fromCharCode(65 + q.correct)}. ${q.options[q.correct]}`;
        div.innerHTML = `
            <div><strong>${q.text}</strong></div>
            <div>Selected: <span class="${isCorrect ? 'correct' : 'incorrect'}">${selectedLabel}</span></div>
            <div>Correct: <span class="correct">${correctLabel}</span></div>
        `;
        answerReview.appendChild(div);
    });

    resultModal.setAttribute('aria-hidden', 'false');

    // If server expects POST to persist results, submit a hidden form
    if (window.serverPostUrl) {
        try {
            const form = document.createElement('form');
            form.method = 'post';
            form.action = window.serverPostUrl;
            // Map selections to server field names: question_<id> with values A-D
            const indexToLetter = ['A', 'B', 'C', 'D'];
            QUESTIONS.forEach((q) => {
                const selected = state.answers.get(q.id);
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = `question_${q.id}`;
                input.value = selected != null ? indexToLetter[selected] : '';
                form.appendChild(input);
            });
            // Delay a bit to let user see modal, then post
            setTimeout(() => {
                document.body.appendChild(form);
                form.submit();
            }, 700);
        } catch (_) {}
    }
}

document.querySelectorAll('[data-close]').forEach(el => el.addEventListener('click', () => {
    resultModal.setAttribute('aria-hidden', 'true');
}));

retryBtn.addEventListener('click', () => {
    state.idx = 0;
    state.answers.clear();
    resultModal.setAttribute('aria-hidden', 'true');
    renderQuestion();
});

// Initial render
renderQuestion();

