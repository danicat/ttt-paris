# -- Agent 001 --`
- Add a new 'Start Screen' that displays the title "Pac Gopher" in a large font and with a low frequency wavy animation.
- Add a text field that asks for a Player Name. Once the player presses Enter, the game starts.
- During the game, add a 60-second countdown timer.
- If the timer hits zero, show a 'Game Over' screen with the final score.

# -- Agent 002 --
## Task
- Create a backend service in a new server/ directory. 
- expose a POST /score endpoint (JSON: name, score, timestamp) and a GET /leaderboard endpoint.
- Store top 10 scores in memory for now. create a simple leaderboard.html that fetches the high scores.
- To resolve ties, oldest score wins.
- The leaderboard should be accessible at http://localhost:8080/leaderboard.html while the game is running.
- The game should call the /score endpoint when the game ends.

## Acceptance Criteria:
- Include a visual proof of the leaderboard in the walkthrough

# -- Agent 003 --
- Create a new directory called `docs`.
- Create a file `docs/architecture.md`.
- Document the architecture of the game in `docs/architecture.md`.
- The documentation should include:
    - A high-level overview of the architecture.
    - A description of the main components of the game.
    - A description of the data flow between the components.
    - A description of the API of the game.

# -- Agent 004 --
- Generate a title screen for the game.
- Use Nano Banana Pro to generate the title graphics
- Use Nano Banana Pro to generate the pac-gopher mascot
- Use Nano Banana Pro to generate the background graphics for the title screen
- Update the title screen to use the generated graphics

# -- Agent 005 --
- Compile the game client to WebAssembly (GOOS=js GOARCH=wasm).
- Deploy the game to Cloud Run as a public service named 'pac-gopher-api'.