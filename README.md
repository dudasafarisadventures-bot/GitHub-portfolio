<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MARCO WILSON | Portfolio</title>
<style>
  :root {
    --bg: #0b1420;
    --panel: #111d2d;
    --line: #1f2f45;
    --text: #e8edf3;
    --muted: #9aa8ba;
    --accent: #f2b544;
    --accent2: #2a9d8f;
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  html { scroll-behavior: smooth; }
  body { font-family: "Segoe UI", Roboto, Arial, sans-serif; background: var(--bg); color: var(--text); line-height: 1.6; }
  a { color: var(--accent); text-decoration: none; }
  a:hover { text-decoration: underline; }
  img { max-width: 100%; display: block; }

  nav { position: sticky; top: 0; z-index: 10; background: rgba(11,20,32,0.92); backdrop-filter: blur(6px); border-bottom: 1px solid var(--line); }
  nav .wrap { display: flex; justify-content: space-between; align-items: center; padding: 14px 0; flex-wrap: wrap; gap: 10px; }
  nav .brand { font-weight: 700; color: var(--text); letter-spacing: 1px; }
  nav ul { list-style: none; display: flex; gap: 22px; flex-wrap: wrap; }
  nav ul a { color: var(--muted); font-size: 0.95rem; }
  nav ul a:hover { color: var(--accent); text-decoration: none; }

  .wrap { width: min(1080px, 92%); margin: 0 auto; }
  section { padding: 80px 0; border-bottom: 1px solid var(--line); }
  .label { color: var(--accent); font-size: 0.8rem; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 10px; }
  h1 { font-size: clamp(2.2rem, 5vw, 3.6rem); line-height: 1.1; }
  h2 { font-size: clamp(1.6rem, 3vw, 2.2rem); margin-bottom: 18px; }
  h3 { font-size: 1.2rem; margin-bottom: 8px; }
  p { color: var(--muted); margin-bottom: 14px; }

  .hero { display: grid; grid-template-columns: 1.2fr 1fr; gap: 50px; align-items: center; padding: 90px 0 80px; }
  .hero .title { color: var(--accent2); font-weight: 600; margin: 12px 0 18px; }
  .photo { border-radius: 16px; border: 1px solid var(--line); overflow: hidden; box-shadow: 0 20px 50px rgba(0,0,0,0.4); }
  .photo img { width: 100%; height: auto; object-fit: cover; }
  .buttons { display: flex; gap: 12px; flex-wrap: wrap; margin-top: 24px; }
  .btn { display: inline-block; padding: 11px 22px; border-radius: 8px; font-weight: 600; border: 1px solid var(--accent); color: var(--accent); }
  .btn.solid { background: var(--accent); color: #0b1420; }
  .btn:hover { text-decoration: none; opacity: 0.85; }

  .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 22px; }
  .card { background: var(--panel); border: 1px solid var(--line); border-radius: 14px; padding: 26px; display: flex; flex-direction: column; }
  .card .num { color: var(--accent); font-weight: 700; font-size: 0.85rem; margin-bottom: 10px; }
  .card p { flex-grow: 1; }
  .tags { display: flex; flex-wrap: wrap; gap: 8px; margin: 10px 0 16px; }
  .tags span { font-size: 0.78rem; background: #0b1420; border: 1px solid var(--line); color: var(--muted); padding: 4px 10px; border-radius: 20px; }
  .card a.more { font-weight: 600; }

  .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 16px; margin-top: 30px; }
  .stat { background: var(--panel); border: 1px solid var(--line); border-radius: 12px; padding: 20px; text-align: center; }
  .stat b { display: block; font-size: 1.8rem; color: var(--accent); }
  .stat span { color: var(--muted); font-size: 0.88rem; }

  .timeline { border-left: 2px solid var(--line); padding-left: 24px; margin-top: 10px; }
  .timeline .item { position: relative; margin-bottom: 28px; }
  .timeline .item::before { content: ""; position: absolute; left: -31px; top: 6px; width: 12px; height: 12px; background: var(--accent2); border-radius: 50%; }
  .timeline .item small { color: var(--accent); }

  .contact-box { background:
