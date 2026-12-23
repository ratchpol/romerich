$ErrorActionPreference = 'Stop'
$path = 'c:\Users\RW\Desktop\Romerich\science\science52.html'
$c = [System.IO.File]::ReadAllText($path)

$css = @'
<style>
    :root {
      --bg: #030906;
      --card: rgba(8, 22, 15, 0.72);
      --primary: #059669;
      --primary-hover: #047857;
      --primary-light: rgba(5,150,105,0.15);
      --primary-border: rgba(5,150,105,0.4);
      --primary-glow: rgba(5,150,105,0.35);
      --focus-ring: rgba(5,150,105,0.3);
      --btn-shadow: rgba(4,120,87,0.4);
      --header-grad: linear-gradient(135deg,#021a12 0%,#064e3b 50%,#0a7a5a 100%);
      --nav-answered-bg: rgba(5,150,105,0.2);
      --stat-bg2: rgba(255,255,255,0.02);
      --th-bg: rgba(255,255,255,0.04);
      --success: #4ade80;
      --success-bg: rgba(21,128,61,0.2);
      --danger: #f87171;
      --danger-bg: rgba(185,28,28,0.2);
      --warn: #fbbf24;
      --warn-bg: rgba(180,83,9,0.2);
      --text: #f1f5f9;
      --muted: #94a3b8;
      --border: rgba(255,255,255,0.1);
      --radius: 16px;
      --shadow: 0 8px 32px rgba(0,0,0,0.4);
      --shadow-hover: 0 16px 48px rgba(0,0,0,0.5);
    }

    * { box-sizing: border-box; }

    html { scroll-behavior: smooth; }

    body {
      margin: 0;
      font-family: 'Sarabun', 'Segoe UI', Tahoma, system-ui, sans-serif;
      background:
        radial-gradient(circle at 12% 0%, rgba(5,150,105,0.10), transparent 40%),
        radial-gradient(circle at 88% 8%, rgba(5,150,105,0.06), transparent 36%),
        var(--bg);
      color: var(--text);
      line-height: 1.6;
      overflow-x: hidden;
    }

    body::before{content:"";position:fixed;inset:0;background-image:linear-gradient(rgba(255,255,255,0.025) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,0.025) 1px,transparent 1px);background-size:60px 60px;animation:gridMove 20s linear infinite;pointer-events:none;z-index:0;}
    @keyframes gridMove{from{background-position:0 0;}to{background-position:60px 60px;}}
    .orb{position:fixed;border-radius:50%;filter:blur(90px);pointer-events:none;z-index:0;}
    .orb-a{width:500px;height:500px;background:rgba(5,150,105,0.2);top:-150px;left:-100px;animation:orbA 14s ease-in-out infinite alternate;}
    .orb-b{width:350px;height:350px;background:rgba(5,150,105,0.1);bottom:-100px;right:-100px;animation:orbB 18s ease-in-out infinite alternate;}
    @keyframes orbA{0%{transform:translate(0,0) scale(1);}100%{transform:translate(60px,80px) scale(1.1);}}
    @keyframes orbB{0%{transform:translate(0,0) scale(1);}100%{transform:translate(-60px,-60px) scale(1.08);}}
    #particles{position:fixed;inset:0;pointer-events:none;z-index:0;}

    ::selection { background: rgba(5,150,105,0.35); color: #fff; }

    header {
      position: relative;
      z-index: 1;
      overflow: hidden;
      background: var(--header-grad);
      color: #fff;
      padding: 48px 16px 58px;
      box-shadow: 0 12px 40px rgba(0,0,0,0.5);
      border-bottom: 1px solid var(--primary-border);
    }
    header::before {
      content: "";
      position: absolute;
      inset: 0;
      background:
        radial-gradient(circle at 18% 22%, rgba(255,255,255,0.10), transparent 42%),
        radial-gradient(circle at 84% 82%, rgba(110,231,183,0.16), transparent 45%);
      pointer-events: none;
    }
    header::after {
      content: "";
      position: absolute;
      left: 0; right: 0; bottom: 0;
      height: 1px;
      background: linear-gradient(90deg, transparent, rgba(110,231,183,0.6), transparent);
      pointer-events: none;
    }
    header .container {
      position: relative;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 12px;
      text-align: center;
    }

    .container { max-width: 1120px; margin: 0 auto; padding: 0 16px; }

    .back-link {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 15px;
      border-radius: 999px;
      background: rgba(255,255,255,0.10);
      border: 1px solid rgba(255,255,255,0.22);
      color: #fff;
      text-decoration: none;
      font-size: 0.88rem;
      font-weight: 600;
      transition: background 0.18s ease, transform 0.18s ease, box-shadow 0.18s ease;
    }
    .back-link:hover {
      background: rgba(110,231,183,0.18);
      border-color: rgba(110,231,183,0.45);
      box-shadow: 0 6px 18px rgba(5,150,105,0.25);
      transform: translateY(-1px);
    }

    .hero-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 5px 14px;
      border-radius: 999px;
      background: rgba(5,150,105,0.22);
      border: 1px solid var(--primary-border);
      color: #d1fae5;
      font-size: 0.84rem;
      font-weight: 600;
      letter-spacing: 0.02em;
    }

    header h1 {
      margin: 0;
      font-size: clamp(1.4rem, 3vw, 2.05rem);
      font-weight: 800;
      letter-spacing: -0.01em;
      background: linear-gradient(135deg,#fff,#6ee7b7);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
      -webkit-text-fill-color: transparent;
    }
    header p {
      margin: 0;
      max-width: 740px;
      font-size: 0.98rem;
      opacity: 0.9;
      color: #d1fae5;
    }

    main {
      padding: 28px 0 56px;
      position: relative;
      z-index: 1;
    }

    .card {
      background: var(--card);
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 24px;
      box-shadow: var(--shadow);
      margin-bottom: 22px;
      transition: box-shadow 0.2s ease, border-color 0.2s ease;
    }
    .card:hover { box-shadow: var(--shadow-hover); border-color: rgba(5,150,105,0.28); }

    .hidden { display: none !important; }

    h2 { margin-top: 0; font-size: 1.28rem; font-weight: 800; color: #fff; }
    h3 { margin-top: 0; font-size: 1.06rem; font-weight: 700; color: #fff; }

    .grid-2 {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 16px;
    }
    label.field-label {
      display: block;
      font-weight: 700;
      margin-bottom: 6px;
      font-size: 0.95rem;
      color: var(--text);
    }
    input[type="text"], input[type="password"], input[type="number"] {
      width: 100%;
      padding: 11px 13px;
      border: 1.5px solid rgba(255,255,255,0.14);
      border-radius: 12px;
      font-size: 1rem;
      font-family: inherit;
      outline: none;
      background: rgba(255,255,255,0.04);
      color: var(--text);
      transition: border-color 0.15s ease, box-shadow 0.15s ease, background 0.15s ease;
    }
    input[type="text"]::placeholder, input[type="password"]::placeholder, input[type="number"]::placeholder { color: var(--muted); }
    input[type="text"]:focus, input[type="password"]:focus, input[type="number"]:focus {
      border-color: var(--primary);
      background: rgba(5,150,105,0.08);
      box-shadow: 0 0 0 4px var(--focus-ring);
    }
    input[type="range"] { accent-color: var(--primary); }

    button { font-family: inherit; }

    .chapter-list {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 10px;
      margin-top: 10px;
    }
    .chapter-item {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 11px 13px;
      border: 1.5px solid var(--border);
      border-radius: 12px;
      cursor: pointer;
      background: rgba(255,255,255,0.03);
      transition: border-color 0.15s ease, background 0.15s ease, box-shadow 0.15s ease;
    }
    .chapter-item:hover {
      border-color: var(--primary-border);
      background: rgba(5,150,105,0.08);
      box-shadow: 0 4px 16px rgba(5,150,105,0.15);
    }
    .chapter-item:has(input:checked) {
      border-color: var(--primary);
      background: var(--primary-light);
      box-shadow: 0 0 0 3px rgba(5,150,105,0.12);
    }
    .chapter-item input { width: 18px; height: 18px; accent-color: var(--primary); }

    .count-box {
      display: flex;
      align-items: center;
      gap: 14px;
      flex-wrap: wrap;
      margin-top: 10px;
    }
    .count-display {
      font-size: 1.6rem;
      font-weight: 800;
      color: #6ee7b7;
      min-width: 96px;
      text-align: center;
    }

    .pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 5px 12px;
      border-radius: 999px;
      font-size: 0.84rem;
      font-weight: 700;
      border: 1px solid transparent;
    }
    .pill-blue { background: rgba(5,150,105,0.16); border-color: rgba(5,150,105,0.3); color: #6ee7b7; }
    .pill-purple { background: rgba(5,150,105,0.16); border-color: rgba(5,150,105,0.3); color: #6ee7b7; }
    .pill-amber { background: var(--warn-bg); border-color: rgba(251,191,36,0.3); color: var(--warn); }
    .pill-green { background: var(--success-bg); border-color: rgba(74,222,128,0.3); color: var(--success); }
    .pill-red { background: var(--danger-bg); border-color: rgba(248,113,113,0.3); color: var(--danger); }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 11px 20px;
      border: 0;
      border-radius: 12px;
      font-size: 0.96rem;
      font-weight: 700;
      cursor: pointer;
      color: #fff;
      background: var(--primary);
      text-decoration: none;
      transition: filter 0.15s ease, transform 0.12s ease, box-shadow 0.15s ease;
    }
    .btn:hover { filter: brightness(1.12); transform: translateY(-1px); }
    .btn:active { transform: translateY(1px); }
    .btn:disabled { opacity: 0.45; cursor: not-allowed; transform: none; filter: none; }
    .btn:focus-visible { outline: 3px solid var(--focus-ring); outline-offset: 2px; }
    .btn-primary {
      background: linear-gradient(135deg, var(--primary), var(--primary-hover));
      box-shadow: 0 8px 20px var(--btn-shadow);
    }
    .btn-primary:hover { box-shadow: 0 10px 26px var(--primary-glow); }
    .btn-secondary {
      background: rgba(255,255,255,0.07);
      color: var(--text);
      border: 1px solid var(--border);
      box-shadow: none;
    }
    .btn-secondary:hover { background: rgba(255,255,255,0.13); border-color: rgba(5,150,105,0.35); filter: none; }
    .btn-success { background: linear-gradient(135deg, #10b981, #047857); box-shadow: 0 8px 20px rgba(4,120,87,0.4); }
    .btn-danger { background: linear-gradient(135deg, #dc2626, #b91c1c); box-shadow: 0 8px 20px rgba(185,28,28,0.35); }
    .btn-sm { padding: 7px 13px; font-size: 0.85rem; border-radius: 10px; }

    .exam-topbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 12px;
      padding: 14px 18px;
      background: rgba(6,20,14,0.85);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      margin-bottom: 18px;
      box-shadow: var(--shadow);
      position: sticky;
      top: 10px;
      z-index: 20;
    }
    .timer {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-size: 1.3rem;
      font-weight: 800;
      font-variant-numeric: tabular-nums;
      color: #6ee7b7;
      padding: 6px 16px;
      background: rgba(5,150,105,0.15);
      border: 1px solid var(--primary-border);
      border-radius: 999px;
      text-shadow: 0 0 18px rgba(110,231,183,0.45);
    }
    .timer::before { content: '\23F1'; font-size: 1rem; }
    .timer.low { color: var(--danger); background: var(--danger-bg); border-color: rgba(248,113,113,0.45); text-shadow: 0 0 18px rgba(248,113,113,0.5); }

    .exam-layout {
      display: grid;
      grid-template-columns: 1fr 300px;
      gap: 18px;
      align-items: start;
    }
    @media (max-width: 900px) {
      .exam-layout { grid-template-columns: 1fr; }
    }

    .question-text {
      font-size: 1.15rem;
      font-weight: 700;
      margin: 14px 0 18px;
      line-height: 1.7;
      color: #fff;
    }
    .options-list { display: flex; flex-direction: column; gap: 12px; }
    .option-btn {
      display: flex;
      align-items: center;
      gap: 14px;
      width: 100%;
      text-align: left;
      padding: 13px 16px;
      border: 2px solid var(--border);
      border-radius: 14px;
      background: rgba(255,255,255,0.03);
      color: var(--text);
      cursor: pointer;
      font-size: 1rem;
      transition: border-color 0.13s ease, background 0.13s ease, transform 0.13s ease, box-shadow 0.13s ease;
    }
    .option-btn:hover {
      border-color: var(--primary-border);
      background: rgba(5,150,105,0.08);
      transform: translateY(-1px);
      box-shadow: 0 6px 18px rgba(5,150,105,0.15);
    }
    .option-btn.selected {
      border-color: var(--primary);
      background: var(--primary-light);
      color: #fff;
      font-weight: 700;
      box-shadow: 0 0 0 4px var(--focus-ring), 0 8px 24px rgba(5,150,105,0.2);
    }
    .option-key {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      background: rgba(255,255,255,0.08);
      color: var(--muted);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 800;
      flex-shrink: 0;
      transition: background 0.13s ease, color 0.13s ease;
    }
    .option-btn.selected .option-key {
      background: linear-gradient(135deg, var(--primary), var(--primary-hover));
      color: #fff;
      box-shadow: 0 0 14px var(--primary-glow);
    }
    .option-btn.selected .option-key + span { color: #d1fae5; }

    .short-input-wrap {
      display: flex;
      align-items: center;
      gap: 10px;
      max-width: 380px;
      margin-top: 8px;
    }
    .unit-tag { font-weight: 700; color: var(--muted); white-space: nowrap; }

    .nav-grid {
      display: grid;
      grid-template-columns: repeat(5, 1fr);
      gap: 7px;
      max-height: 400px;
      overflow-y: auto;
      padding: 4px 6px 4px 0;
    }
    .nav-grid::-webkit-scrollbar { width: 8px; }
    .nav-grid::-webkit-scrollbar-track { background: rgba(255,255,255,0.04); border-radius: 8px; }
    .nav-grid::-webkit-scrollbar-thumb { background: rgba(5,150,105,0.4); border-radius: 8px; }
    .nav-btn {
      padding: 9px 0;
      border: 1.5px solid var(--border);
      border-radius: 10px;
      background: rgba(255,255,255,0.04);
      color: var(--text);
      font-weight: 700;
      font-size: 0.85rem;
      cursor: pointer;
      position: relative;
      transition: border-color 0.12s ease, background 0.12s ease, transform 0.12s ease;
    }
    .nav-btn:hover { border-color: var(--primary-border); background: rgba(5,150,105,0.12); transform: translateY(-1px); }
    .nav-btn.answered { background: rgba(5,150,105,0.2); border-color: var(--primary-border); color: #6ee7b7; }
    .nav-btn.current {
      background: linear-gradient(135deg, var(--primary), var(--primary-hover));
      border-color: var(--primary);
      color: #fff;
      box-shadow: 0 6px 16px var(--btn-shadow);
    }
    .nav-btn.flagged::after {
      content: '\25CF';
      color: var(--warn);
      position: absolute;
      top: 2px;
      right: 5px;
      font-size: 0.6rem;
    }

    .summary-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
      gap: 14px;
      margin: 18px 0;
    }
    .stat-box {
      padding: 18px 16px;
      border-radius: 14px;
      background: linear-gradient(180deg, rgba(255,255,255,0.05), rgba(255,255,255,0.015));
      border: 1px solid var(--border);
      text-align: center;
      box-shadow: 0 4px 18px rgba(0,0,0,0.3);
    }
    .stat-val { font-size: 1.8rem; font-weight: 800; color: #6ee7b7; text-shadow: 0 0 24px rgba(110,231,183,0.35); }
    .stat-label { font-size: 0.85rem; color: var(--muted); margin-top: 2px; }

    .review-item {
      border: 1px solid var(--border);
      border-left: 5px solid rgba(255,255,255,0.2);
      border-radius: 12px;
      padding: 16px;
      margin-bottom: 14px;
      background: rgba(255,255,255,0.03);
      box-shadow: 0 4px 16px rgba(0,0,0,0.25);
      transition: box-shadow 0.15s ease;
    }
    .review-item:hover { box-shadow: 0 10px 26px rgba(0,0,0,0.4); }
    .review-item.correct { border-left-color: var(--success); background: linear-gradient(180deg, rgba(21,128,61,0.14), rgba(255,255,255,0.02)); }
    .review-item.wrong { border-left-color: var(--danger); background: linear-gradient(180deg, rgba(185,28,28,0.14), rgba(255,255,255,0.02)); }

    table { width: 100%; border-collapse: collapse; margin-top: 10px; }
    th, td { padding: 11px 13px; border-bottom: 1px solid var(--border); text-align: left; font-size: 0.95rem; color: var(--text); }
    th { background: var(--th-bg); color: var(--muted); font-weight: 700; }
    tbody tr:hover td { background: rgba(5,150,105,0.07); }

    .status-banner {
      padding: 13px 16px;
      border-radius: 12px;
      margin-top: 16px;
      font-size: 0.95rem;
      border: 1px solid var(--border);
      background: rgba(255,255,255,0.04);
      color: var(--text);
    }
    .status-banner.ok { background: var(--success-bg); border-color: rgba(74,222,128,0.4); color: var(--success); }
    .status-banner.err { background: var(--danger-bg); border-color: rgba(248,113,113,0.4); color: var(--danger); }

    .page-footer {
      padding: 22px 16px 36px;
      text-align: center;
      color: var(--muted);
      font-size: 0.88rem;
      position: relative;
      z-index: 1;
    }
    .footer-links { display: flex; justify-content: center; align-items: center; gap: 12px; flex-wrap: wrap; }
    .footer-links a { color: #6ee7b7; text-decoration: none; font-weight: 700; }
    .footer-links a:hover { text-decoration: underline; text-shadow: 0 0 16px rgba(110,231,183,0.45); }
    .footer-links .dot { opacity: 0.5; }

    .muted { color: var(--muted); font-size: 0.9rem; }
    .flex-between { display: flex; justify-content: space-between; align-items: center; gap: 10px; flex-wrap: wrap; }
    .mt-2 { margin-top: 10px; }
    .mt-3 { margin-top: 16px; }

    @media (prefers-reduced-motion: reduce) {
      body::before, .orb-a, .orb-b { animation: none; }
    }
  </style>
'@

$tail = @'
<canvas id="particles"></canvas>
<div class="orb orb-a"></div>
<div class="orb orb-b"></div>
<script>
const canvas=document.getElementById('particles');
const ctx=canvas.getContext('2d');
const COLORS=['rgba(52,211,153,','rgba(110,231,183,','rgba(255,255,255,'];
let W,H,pts=[];
function resize(){W=canvas.width=window.innerWidth;H=canvas.height=window.innerHeight;}
function rand(a,b){return Math.random()*(b-a)+a;}
function initParticles(){pts=[];const count=Math.floor(W*H/16000);for(let i=0;i<count;i++){pts.push({x:rand(0,W),y:rand(0,H),r:rand(0.8,2),vx:rand(-0.15,0.15),vy:rand(-0.2,-0.06),color:COLORS[Math.floor(Math.random()*COLORS.length)],alpha:rand(0.2,0.6),pulse:rand(0,Math.PI*2),pulseSpeed:rand(0.008,0.02)});}}
function draw(){ctx.clearRect(0,0,W,H);for(const p of pts){p.pulse+=p.pulseSpeed;const a=p.alpha*(0.6+0.4*Math.sin(p.pulse));ctx.beginPath();ctx.arc(p.x,p.y,p.r,0,Math.PI*2);ctx.fillStyle=p.color+a+')';ctx.fill();p.x+=p.vx;p.y+=p.vy;if(p.y<-4){p.y=H+4;p.x=rand(0,W);}if(p.x<-4)p.x=W+4;if(p.x>W+4)p.x=-4;}requestAnimationFrame(draw);}
window.addEventListener('resize',()=>{resize();initParticles();});
resize();initParticles();draw();
</script>
'@

$i1 = $c.IndexOf('<style>')
$j1 = $c.IndexOf('</style>') + 8
if ($i1 -lt 0 -or $j1 -le 8) { throw 'style block not found' }
$c = $c.Substring(0, $i1) + $css + "`r`n" + $c.Substring($j1)

$idx = $c.LastIndexOf('</body>')
if ($idx -lt 0) { throw 'body close tag not found' }
$c = $c.Substring(0, $idx) + "  " + $tail + "`r`n" + $c.Substring($idx)

[System.IO.File]::WriteAllText($path, $c, [System.Text.UTF8Encoding]::new($false))
Write-Output 'DONE'
