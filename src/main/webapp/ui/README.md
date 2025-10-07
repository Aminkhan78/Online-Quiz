# Online Quiz UI (Vanilla JS)

This is a modern, accessible quiz UI ready to integrate into a JSP/Servlet app.

## Files
- `index.html` — demo page using static questions.
- `styles.css` — theming via CSS variables, dark/light themes.
- `app.js` — vanilla JS, keyboard a11y, animations, result modal.
- `logo.svg` — simple SVG logo.

## Features
- Inter font, CSS variables for tokens (colors, radii, speeds).
- Header with logo + theme toggle (persists to localStorage).
- Quiz card with progress bar, micro-interactions, keyboard support (N/P, Enter/Space).
- Result modal with answer review and retry.
- Responsive layout (grid options on desktop, stacked on mobile).

## Integrating with JSP/Servlet
1. Copy `ui/` folder to your webapp static files (e.g., `src/main/webapp/ui/`).
2. Include `ui/styles.css` and `ui/app.js` in your JSP or compose using includes:
   ```jsp
   <%@ include file="/ui/head.jspf" %>
   <%@ include file="/ui/quiz.jspf" %>
   ```
3. Replace `demoQuestions` in `app.js` with data from the server:
   - Render JSON into the page from a servlet:
     ```jsp
     <script>
       window.serverQuestions = ${questionsJson}; // produced by servlet
     </script>
     <script src="/ui/app.js"></script>
     ```
   - In `app.js`, read `window.serverQuestions` if present.
4. Submit answers to your servlet via `fetch` or `<form>` post.

## Tokens (CSS Variables)
See `styles.css` `:root` section for all variables: colors, radii, shadows, speeds.

## Split into JSP includes (optional)
- `ui/head.jspf`: font + styles link + theme init.
- `ui/header.jspf`: header markup (logo + toggle).
- `ui/quiz.jspf`: quiz card markup.
- `ui/result.jspf`: modal markup.

## Development
Open `index.html` directly to view the demo.

