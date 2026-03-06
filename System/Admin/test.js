const STORAGE_KEY = "lostCampusCreatedGames";

const statusText = document.getElementById("statusText");
const createBtn = document.getElementById("createBtn");
const previewBtn = document.getElementById("previewBtn");
const leaderboardBtn = document.getElementById("leaderboardBtn");
const insightsBtn = document.getElementById("insightsBtn");
const createBtnAlt = document.getElementById("createBtnAlt");
const insightsBtnAlt = document.getElementById("insightsBtnAlt");
const exitBtn = document.getElementById("exitBtn");
const insightsPanel = document.getElementById("insightsPanel");
const insightGames = document.getElementById("insightGames");
const insightLast = document.getElementById("insightLast");

function sanitizeClassName(name) {
    return (name || "").replace(/\s+/g, "").replace(/[^a-zA-Z0-9_]/g, "");
}

function loadCreatedGames() {
    try {
        const parsed = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
        return Array.isArray(parsed) ? parsed : [];
    } catch (e) {
        return [];
    }
}

function saveCreatedGames(games) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(games));
}

function buildJavaTemplate(className) {
    const pkg = `GAMES.${className}`;
    return [
        `package ${pkg};`,
        "",
        "import javax.swing.*;",
        "import java.awt.*;",
        "",
        `public class ${className} extends JFrame {`,
        "",
        `    public ${className}() {`,
        `        setTitle("Project: ${className}");`,
        "        setSize(800, 600);",
        "        setDefaultCloseOperation(DISPOSE_ON_CLOSE);",
        "        setLocationRelativeTo(null);",
        "        JPanel canvas = new JPanel() {",
        "            @Override",
        "            protected void paintComponent(Graphics g) {",
        "                super.paintComponent(g);",
        "                this.setBackground(Color.BLACK);",
        "                g.setColor(Color.WHITE);",
        "                g.setFont(new Font(\"Arial\", Font.BOLD, 20));",
        `                g.drawString("GAME LOADED: ${className}", 50, 100);`,
        "            }",
        "        };",
        "        add(canvas);",
        "    }",
        "",
        "    public static void main(String[] args) {",
        `        EventQueue.invokeLater(() -> new ${className}().setVisible(true));`,
        "    }",
        "}"
    ].join("\n");
}

function downloadJavaFile(className, content) {
    const blob = new Blob([content], { type: "text/plain;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const anchor = document.createElement("a");
    anchor.href = url;
    anchor.download = `${className}.java`;
    document.body.appendChild(anchor);
    anchor.click();
    anchor.remove();
    URL.revokeObjectURL(url);
}

function updateInsights() {
    const games = loadCreatedGames();
    insightGames.textContent = `Created game templates: ${games.length}`;
    insightLast.textContent = games.length
        ? `Last created: ${games[games.length - 1].name}`
        : "Last created: none";
}

createBtn.addEventListener("click", () => {
    const input = prompt("Enter Game Class Name:");
    const className = sanitizeClassName(input);

    if (!className) {
        statusText.textContent = "Creation cancelled.";
        return;
    }

    const content = buildJavaTemplate(className);
    downloadJavaFile(className, content);

    const games = loadCreatedGames();
    games.push({ name: className, createdAt: new Date().toISOString() });
    saveCreatedGames(games);
    updateInsights();

    statusText.textContent = `Created template: ${className}.java`;
});

previewBtn.addEventListener("click", () => {
    const options = [
        "maze -> open Maze game",
        "platform -> open Platform game",
        "iq -> open IQ game",
        "leaderboard -> open Leaderboard",
        "admin -> stay in Admin"
    ];
    const selected = prompt(`Select Preview Target:\n${options.join("\n")}\n\nType one key: maze/platform/iq/leaderboard/admin`);

    switch ((selected || "").trim().toLowerCase()) {
        case "maze":
            window.open("../Maze/index.html", "_blank", "noopener");
            return;
        case "platform":
            window.open("../Platform/index.html", "_blank", "noopener");
            return;
        case "iq":
            window.open("../IQ%20Games/index.html", "_blank", "noopener");
            return;
        case "leaderboard":
            window.open("../Leaderboard/leaderboard.html", "_blank", "noopener");
            return;
        case "admin":
            statusText.textContent = "Preview stayed in Admin.";
            return;
        default:
            statusText.textContent = "Invalid preview selection.";
    }
});

leaderboardBtn.addEventListener("click", () => {
    window.open("../Leaderboard/leaderboard.html", "_blank", "noopener");
});

insightsBtn.addEventListener("click", () => {
    insightsPanel.classList.toggle("hidden");
    updateInsights();
});

if (createBtnAlt) {
    createBtnAlt.addEventListener("click", () => createBtn.click());
}

if (insightsBtnAlt) {
    insightsBtnAlt.addEventListener("click", () => insightsBtn.click());
}

if (exitBtn) {
    exitBtn.addEventListener("click", () => {
        window.close();
        setTimeout(() => {
            if (!window.closed) {
                window.location.href = "../Login/logout.php";
            }
        }, 120);
    });
}

updateInsights();
