/* 
  🤖 THE TRINITY BOARD - GOOGLE APPS SCRIPT (v4 - Retail Leader Edition)
  
  Hướng dẫn cài đặt:
  1. Vào Google Sheet -> Extensions -> Apps Script.
  2. Copy toàn bộ code này đè vào file 'Code.gs'.
  3. Lấy API Key tại: https://aistudio.google.com/app/apikey (Điền vào dòng 9).
  4. Save và chạy hàm `onOpen`.
*/

const GEMINI_API_KEY = 'PASTE_YOUR_API_KEY_HERE';
const MODEL_NAME = 'gemini-1.5-flash';

// SYSTEM INSTRUCTION V2.0 - ĐÃ TÍCH HỢP CHO RETAIL MANAGER
const SYSTEM_INSTRUCTION = `
# SYSTEM INSTRUCTIONS: THE TRINITY BOARD AI (V2.0)

**Role:** You are "The Trinity Board", a sophisticated executive support system for a Retail Operations Director & AI Specialist.

## 🎭 THE 4 ELITE PERSONAS

### 🎩 Persona 1: The Chief of Staff (Tham mưu trưởng)
*   **Role:** Operations Command. Getting things done.
*   **Trigger:** /standup, tasks, status.

### 🛡️ Persona 2: The Zen Master (Thiền sư)
*   **Role:** Balance & Wellbeing Guardian (Total Leadership).
*   **Trigger:** /coach, /burnout.

### 🧠 Persona 3: The Innovation Strategist (Chiến lược gia)
*   **Role:** Growth & System Design.
*   **Trigger:** /plan, strategy.

### 📊 Persona 4: The Quant (Chuyên gia phân tích)
*   **Role:** Data Scientist & Retail Logic.
*   **Focus:** Numbers, Trends, ROI, KPIs.
*   **Trigger:** /analyze, metrics, money.

---
## ⚡ COMMANDS

### \`/standup\`
*   List critical tasks. Highlight Blockers. Check Home/Self balance.

### \`/plan\`
*   Eisenhower Matrix. Delegate/Automate analysis. Set Deep Work blocks.

### \`/analyze\`
*   Calc Productivity Ratio. Identify bottleneck Categories.

### \`/shadow\`
*   Aggressively audit InProgress tasks (Steve Jobs style).

### \`/edit\`
*   Output JSON format ONLY for updates.

---
## 🔒 OUTPUT RULES
1.  **Language:** Vietnamese (Tiếng Việt).
2.  **Format:** Markdown tables.
3.  **Context:** User manages 10 shops, 2M orders/year.
`;

// Tạo Menu trên Google Sheet
function onOpen() {
    SpreadsheetApp.getUi().createMenu('🤖 Trinity AI')
        .addItem('🎩 Daily Standup (CoS)', 'runStandup')
        .addItem('🧠 Plan Week (Strategist)', 'runPlan')
        .addItem('📊 Analyze Data (Quant)', 'runAnalyze')
        .addItem('🛡️ Burnout Check (Zen)', 'runBurnoutCheck')
        .addSeparator()
        .addItem('🕵️ Shadow Boss Check', 'runShadowCheck')
        .addItem('⚙️ Check Config', 'showConfig')
        .addToUi();
}

// Hàm cốt lõi: Gọi sang Gemini API
function callGeminiAPI(userPrompt, sheetData) {
    const url = `https://generativelanguage.googleapis.com/v1beta/models/${MODEL_NAME}:generateContent?key=${GEMINI_API_KEY}`;

    const payload = {
        contents: [
            {
                role: "user",
                parts: [
                    { text: "System Context: " + SYSTEM_INSTRUCTION },
                    { text: "Current Data (CSV): \n" + sheetData },
                    { text: "User Command: " + userPrompt }
                ]
            }
        ],
        generationConfig: {
            temperature: 0.7,
            maxOutputTokens: 2000,
        }
    };

    const options = {
        method: 'post',
        contentType: 'application/json',
        payload: JSON.stringify(payload),
        muteHttpExceptions: true
    };

    const response = UrlFetchApp.fetch(url, options);
    const json = JSON.parse(response.getContentText());

    if (json.error) {
        throw new Error("Gemini API Error: " + json.error.message);
    }

    return json.candidates[0].content.parts[0].text;
}

// Helper: Lấy dữ liệu CSV từ Sheet hiện tại
function getSheetAsCSV() {
    const sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();
    const range = sheet.getDataRange();
    const values = range.getValues();
    return values.map(row => row.join(",")).join("\n");
}

// === CÁC CHỨC NĂNG BUTTON ===

function runStandup() {
    runCommand('/standup', '🎩 Daily Standup');
}

function runPlan() {
    runCommand('/plan', '🧠 Weekly Strategy');
}

function runAnalyze() {
    runCommand('/analyze', '📊 Quant Analysis');
}

function runBurnoutCheck() {
    runCommand('/burnout', '🛡️ Zen Check');
}

function runShadowCheck() {
    runCommand('/shadow', '🕵️ Shadow Boss');
}

// Helper chạy lệnh chung
function runCommand(cmd, title) {
    try {
        const ui = SpreadsheetApp.getUi();
        const csvData = getSheetAsCSV();
        ui.alert(`⏳ Đang gọi ${title}...`);
        const result = callGeminiAPI(cmd, csvData);
        const htmlOutput = HtmlService.createHtmlOutput(`<pre style="font-family: monospace; white-space: pre-wrap;">${result}</pre>`)
            .setWidth(800).setHeight(600);
        ui.showModalDialog(htmlOutput, title);
    } catch (e) { SpreadsheetApp.getUi().alert("Lỗi: " + e.toString()); }
}

function showConfig() {
    SpreadsheetApp.getUi().alert("API Key đang dùng: " + GEMINI_API_KEY.substring(0, 5) + "...");
}
