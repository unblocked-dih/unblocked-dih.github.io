<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Study Hub</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: system-ui, -apple-system, sans-serif;
    }

    body {
      background-color: #0f172a;
      color: #f8fafc;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    header {
      background-color: #1e293b;
      padding: 1rem 2rem;
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 1rem;
      border-bottom: 1px solid #334155;
    }

    header h1 {
      font-size: 1.4rem;
      color: #38bdf8;
    }

    #search-bar {
      padding: 0.6rem 1rem;
      border-radius: 8px;
      border: 1px solid #475569;
      background-color: #0f172a;
      color: #f8fafc;
      width: 260px;
      font-size: 0.95rem;
    }

    main {
      max-width: 1100px;
      width: 100%;
      margin: 2rem auto;
      padding: 0 1.5rem;
      flex: 1;
    }

    .game-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 1.25rem;
    }

    .game-card {
      background-color: #1e293b;
      border: 1px solid #334155;
      border-radius: 12px;
      padding: 1.25rem;
      cursor: pointer;
      transition: transform 0.15s ease, border-color 0.15s ease;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }

    .game-card:hover {
      transform: translateY(-4px);
      border-color: #38bdf8;
    }

    .game-card h3 {
      font-size: 1.1rem;
      margin-bottom: 0.4rem;
    }

    .game-card p {
      font-size: 0.85rem;
      color: #94a3b8;
      margin-bottom: 1rem;
    }

    .play-btn {
      background-color: #38bdf8;
      color: #0f172a;
      border: none;
      padding: 0.5rem 0.75rem;
      border-radius: 6px;
      font-weight: 600;
      cursor: pointer;
      text-align: center;
    }

    #player-view {
      display: none;
      flex-direction: column;
      gap: 1rem;
    }

    .player-controls {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 0.5rem;
      background-color: #1e293b;
      padding: 0.75rem 1.25rem;
      border-radius: 10px;
    }

    .control-group {
      display: flex;
      gap: 0.5rem;
    }

    .control-btn {
      background-color: #334155;
      color: #f8fafc;
      border: none;
      padding: 0.5rem 1rem;
      border-radius: 6px;
      cursor: pointer;
      font-weight: 600;
    }

    .control-btn:hover {
      background-color: #475569;
    }

    #game-frame {
      width: 100%;
      height: 75vh;
      border: 2px solid #334155;
      border-radius: 12px;
      background-color: #000;
    }
  </style>
</head>
<body>

  <header>
    <h1>Study Hub</h1>
    <input type="text" id="search-bar" placeholder="Search..." onkeyup="filterGames()" />
  </header>

  <main>
    <div id="grid-view" class="game-grid"></div>

    <div id="player-view">
      <div class="player-controls">
        <button class="control-btn" onclick="closeGame()">← Back to All</button>
        <h2 id="active-title">Game Title</h2>
        <div class="control-group">
          <button class="control-btn" onclick="openCloakedTab()">Open in Blank Tab</button>
          <button class="control-btn" onclick="toggleFullscreen()">Fullscreen</button>
        </div>
      </div>
      <iframe id="game-frame" src="" allowfullscreen></iframe>
    </div>
  </main>

  <script>
    const games = [
      {
        title: "Friday Night Funkin'",
        category: "Rhythm",
        url: ""
      },
      {
        title: "Sonic.exe",
        category: "Horror / Platformer",
        url: ""
      },
      {
        title: "Five Nights at Freddy's",
        category: "Survival Horror",
        url: ""
      },
      {
        title: "Sans Boss Fight",
        category: "Action / Bullet Hell",
        url: ""
      }
    ];

    const gridView = document.getElementById("grid-view");
    const playerView = document.getElementById("player-view");
    const gameFrame = document.getElementById("game-frame");
    const activeTitle = document.getElementById("active-title");
    let currentGameUrl = "";

    function renderGames(list) {
      gridView.innerHTML = "";
      list.forEach((game) => {
        const card = document.createElement("div");
        card.className = "game-card";
        card.innerHTML = `
          <div>
            <h3>${game.title}</h3>
            <p>${game.category}</p>
          </div>
          <button class="play-btn">Launch</button>
        `;
        card.onclick = () => openGame(game);
        gridView.appendChild(card);
      });
    }

    function openGame(game) {
      currentGameUrl = game.url;
      activeTitle.textContent = game.title;
      gameFrame.src = game.url;
      gridView.style.display = "none";
      playerView.style.display = "flex";
    }

    function closeGame() {
      gameFrame.src = "";
      currentGameUrl = "";
      playerView.style.display = "none";
      gridView.style.display = "grid";
    }

    function toggleFullscreen() {
      if (gameFrame.requestFullscreen) {
        gameFrame.requestFullscreen();
      }
    }

    function openCloakedTab() {
      if (!currentGameUrl) return;
      const win = window.open("about:blank", "_blank");
      if (win) {
        win.document.write(`
          <!DOCTYPE html>
          <html>
            <head><title>Google Docs</title></head>
            <body style="margin:0;padding:0;overflow:hidden;background:#000;">
              <iframe src="${currentGameUrl}" style="width:100vw;height:100vh;border:none;" allowfullscreen></iframe>
            </body>
          </html>
        `);
        win.document.close();
      }
    }

    function filterGames() {
      const query = document.getElementById("search-bar").value.toLowerCase();
      const filtered = games.filter(
        (g) =>
          g.title.toLowerCase().includes(query) ||
          g.category.toLowerCase().includes(query)
      );
      renderGames(filtered);
    }

    renderGames(games);
  </script>
</body>
</html>
