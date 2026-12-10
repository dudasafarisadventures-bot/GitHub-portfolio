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

  .contact-box { background: var(--panel); border: 1px solid var(--line); border-radius: 16px; padding: 40px; text-align: center; }
  .contact-box p { margin-bottom: 8px; }

  footer { text-align: center; color: var(--muted); padding: 30px 0; font-size: 0.9rem; }

  @media (max-width: 800px) {
    .hero { grid-template-columns: 1fr; }
    .hero .photo { order: -1; max-width: 360px; }
    section { padding: 60px 0; }
  }
</style>
</head>
<body>

<nav>
  <div class="wrap">
    <div class="brand">MARCO WILSON</div>
    <ul>
      <li><a href="#work">Work</a></li>
      <li><a href="#about">About</a></li>
      <li><a href="#experience">Experience</a></li>
      <li><a href="#education">Education</a></li>
      <li><a href="#contact">Contact</a></li>
    </ul>
  </div>
</nav>

<header class="hero wrap">
  <div>
    <div class="label">Welcome to my portfolio</div>
    <h1>MARCO<br>WILSON.</h1>
    <p class="title">IT Support Specialist | Computer Technology Instructor | Aspiring SOC Analyst</p>
    <p>I teach computer technology, build practical IT and Linux systems, and run my own businesses in Dar es Salaam, Tanzania. I'm working toward a career in cybersecurity and systems administration.</p>
    <div class="buttons">
      <a class="btn solid" href="#work">View my work</a>
      <a class="btn" href="#contact">Let's connect</a>
    </div>
  </div>
  <div class="photo">
    <img src="pch_6ddc77.jpeg" alt="Portrait of MARCO WILSON">
  </div>
</header>

<section id="work">
  <div class="wrap">
    <div class="label">Selected work</div>
    <h2>Projects with purpose.</h2>
    <div class="grid">

      <article class="card">
        <div class="num">01</div>
        <h3>Linux Server Deployment for PromisedLand.com</h3>
        <p>A Linux server on AWS EC2 with dedicated storage, Samba file sharing, UFW firewall rules, Mutt, and scheduled cron maintenance. Each component was verified with command output.</p>
        <div class="tags"><span>AWS EC2</span><span>Ubuntu</span><span>Samba</span><span>UFW</span><span>cron</span></div>
        <a class="more" href="https://drive.google.com/file/d/1c7CL9VTbe29bHK3GOKeX7BjL-UUEnCB0/view?usp=sharing" target="_blank">Watch demo ↗</a>
      </article>

      <article class="card">
        <div class="num">02</div>
        <h3>WilsonTech CCTV Installation</h3>
        <p>Installation and maintenance of CCTV surveillance systems for homes and businesses, including camera placement, cabling, and system configuration.</p>
        <div class="tags"><span>CCTV</span><span>Networking</span><span>Maintenance</span></div>
      </article>

      <article class="card">
        <div class="num">03</div>
        <h3>Duda Safaris Adventures</h3>
        <p>A safari and adventure travel business that I founded and manage, covering trip planning, client coordination, and online presence.</p>
        <div class="tags"><span>Business</span><span>Tourism</span><span>Digital presence</span></div>
      </article>

    </div>
  </div>
</section>

<section id="about">
  <div class="wrap">
    <div class="label">About</div>
    <h2>Teaching, building, and learning.</h2>
    <p>I am a Computer Technology teacher at St. Columba's Parish School in Dar es Salaam, where I have taught since 2023 and have led ICT work for the last three years. I bring a teacher's habit of explaining things clearly to my technical work.</p>
    <p>I am currently studying toward a Bachelor of Applied Science in IT System Administration at Ensign College (BYU-Pathway Worldwide). My focus is Linux administration, networking, and security operations.</p>

    <div class="stats">
      <div class="stat"><b>10+</b><span>Years of teaching experience</span></div>
      <div class="stat"><b>3+</b><span>Years of ICT experience</span></div>
      <div class="stat"><b>3</b><span>Businesses and projects led</span></div>
      <div class="stat"><b>6</b><span>Linux components verified</span></div>
    </div>
  </div>
</section>

<section id="experience">
  <div class="wrap">
    <div class="label">Experience</div>
    <h2>Where I've worked.</h2>
    <div class="timeline">
      <div class="item">
        <small>2023 — Present</small>
        <h3>Computer Technology Teacher & ICT Lead</h3>
        <p>St. Columba's Parish School, Upanga, Dar es Salaam</p>
      </div>
      <div class="item">
        <small>2019 — 2022</small>
        <h3>Geography and Civic & Moral Teacher</h3>
        <p>Shalom Mission School</p>
      </div>
      <div class="item">
        <small>2016 — 2018</small>
        <h3>Teacher</h3>
        <p>St. Columba Makongo</p>
      </div>
      <div class="item">
        <small>2011 — 2015</small>
        <h3>Class Teacher (Class 3) — Geography, History, Kiswahili</h3>
        <p>East Africa International School</p>
      </div>
    </div>
  </div>
</section>

<section id="education">
  <div class="wrap">
    <div class="label">Education & certifications</div>
    <h2>A foundation built through practice.</h2>
    <div class="grid">
      <article class="card">
        <h3>Bachelor of Applied Science</h3>
        <p>IT System Administration, Ensign College (BYU-Pathway Worldwide). In progress.</p>
      </article>
      <article class="card">
        <h3>Diploma in Teaching</h3>
        <p>Bunda Teachers Training College (TTC).</p>
      </article>
      <article class="card">
        <h3>Technical certifications</h3>
        <p>CompTIA Linux+ (XK0-006) prep, Microsoft SQL Server 2022, Cisco Networking Academy (Network Technician Career Path), Python (Coursera), OSHA (NOSCH 1 & 2).</p>
      </article>
    </div>
  </div>
</section>

<section id="contact">
  <div class="wrap">
    <div class="contact-box">
      <div class="label">Contact</div>
      <h2>Let's build something together.</h2>
      <p>I'm open to IT, Linux, networking, and cybersecurity opportunities, and to conversations about teaching and technology.</p>
      <p>Email: <a href="mailto:wilsonmichael0014@gmail.com">wilsonmichael0014@gmail.com</a></p>
      <p>Phone: <a href="tel:+255785268770">+255 785 268 770</a></p>
      <div class="buttons" style="justify-content:center;">
        <a class="btn solid" href="https://www.linkedin.com/in/wilson-marco-43a80b1b4" target="_blank">LinkedIn</a>
        <a class="btn" href="https://github.com/dudasafarisadventures-bot" target="_blank">GitHub</a>
      </div>
    </div>
  </div>
</section>

<footer>
  <div class="wrap">© 2026 MARCO WILSON · Dar es Salaam, Tanzania</div>
</footer>

</body>
</html>
