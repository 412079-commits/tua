<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>國文常識小達人</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style>
        body { font-family: 'PingFang TC', 'Microsoft JhengHei', sans-serif; }
    </style>
</head>
<body class="bg-amber-50 min-h-screen flex flex-col items-center justify-between p-4">

    <header class="text-center my-6">
        <h1 class="text-3xl font-bold text-amber-900 drop-shadow-sm">???? 國文常識大挑戰</h1>
        <p class="text-amber-700 mt-2">和同學一起提升國文實力吧！</p>
    </header>

    <main class="w-full max-w-md bg-white rounded-2xl shadow-xl p-6 border border-amber-100 flex-grow flex flex-col justify-between">
        
        <div class="flex justify-between items-center border-b border-amber-100 pb-3 mb-4 text-sm text-gray-600">
            <span id="progress">題目：1 / 5</span>
            <span id="score-display">得分：0</span>
        </div>

        <div id="quiz-container" class="flex-grow flex flex-col justify-center">
            <h2 id="question" class="text-xl font-semibold text-gray-800 mb-6 leading-relaxed">正在載入題目...</h2>
            
            <div id="options" class="space-y-3">
                </div>
        </div>

        <div id="feedback-container" class="hidden mt-6 pt-4 border-t border-amber-100">
            <div id="feedback-text" class="font-bold text-lg mb-2"></div>
            <p id="explanation" class="text-gray-600 text-sm mb-4 bg-gray-50 p-3 rounded-lg border border-gray-100"></p>
            <button id="next-btn" class="w-full bg-amber-700 hover:bg-amber-800 text-white font-semibold py-3 rounded-xl transition duration-200 shadow-md">
                下一題
            </button>
        </div>

        <div id="result-container" class="hidden text-center py-8">
            <div class="text-5xl mb-4">????</div>
            <h2 class="text-2xl font-bold text-gray-800 mb-2">挑戰結束！</h2>
            <p id="final-score" class="text-xl text-amber-800 font-semibold mb-6"></p>
            <button onclick="restartQuiz()" class="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-semibold py-3 rounded-xl transition duration-200 shadow-md">
                再挑戰一次
            </button>
        </div>

    </main>

    <footer class="text-center text-xs text-amber-700/60 my-6">
        Made for Classmates with ???? | Powered by GitHub Pages
    </footer>

    <script>
        // 題庫設定（你可以自己自由修改或增加題目！）
        const quizData = [
            {
                question: "下列哪一位古代書法家被後世尊稱為「書聖」？",
                options: ["顏真卿", "王羲之", "柳公權", "歐陽詢"],
                correct: 1,
                explanation: "王羲之，字逸少，東晉著名書法家，其代表作《蘭亭集序》被譽為「天下第一行書」，後人尊稱他為「書聖」。"
            },
            {
                question: "我們常說的「歲寒三友」指的是哪三種植物？",
                options: ["梅、蘭、竹", "松、竹、梅", "梅、菊、竹", "松、竹、菊"],
                correct: 1,
                explanation: "歲寒三友是指「松、竹、梅」。因為這三種植物在寒冬中依然能保持頑強的生命力，常用來比喻高尚的人格。"
            },
            {
                question: "成語「青梅竹馬」出自唐代哪位詩人的作品？",
                options: ["李白", "杜甫", "王維", "白居易"],
                correct: 0,
                explanation: "出自李白的《長干行》：「郎騎竹馬來，繞床弄青梅。同居長干里，兩小無嫌猜。」形容小兒女從小在一起玩耍，感情融洽。"
            },
            {
                question: "成語「撲朔迷離」原本是用來形容什麼動物的雌雄難辨？",
                options: ["蝴蝶", "馬", "兔子", "鳥類"],
                correct: 2,
                explanation: "出自《木蘭詩》：「雄兔腳撲朔，雌兔眼迷離；雙兔傍地走，安能辨我是雄雌？」原指兔子的特徵，後用來形容事情錯綜複雜，不易看清真相。"
            },
            {
                question: "下列哪一個節日，古代有「登高、飲菊花酒、佩茱萸」的習俗？",
                options: ["端午節", "中秋節", "重陽節", "元宵節"],
                correct: 2,
                explanation: "農曆九月九日為「重陽節」，古人有登高、賞菊、飲菊花酒、佩戴茱萸以辟邪求壽的習俗。"
            }
        ];

        let currentIdx = 0;
        let score = 0;
        let hasAnswered = false;

        const questionEl = document.getElementById('question');
        const optionsContainer = document.getElementById('options');
        const progressEl = document.getElementById('progress');
        const scoreDisplayEl = document.getElementById('score-display');
        const feedbackContainer = document.getElementById('feedback-container');
        const feedbackText = document.getElementById('feedback-text');
        const explanationEl = document.getElementById('explanation');
        const nextBtn = document.getElementById('next-btn');
        const quizContainer = document.getElementById('quiz-container');
        const resultContainer = document.getElementById('result-container');

        function loadQuiz() {
            hasAnswered = false;
            feedbackContainer.classList.add('hidden');
            
            if (currentIdx < quizData.length) {
                const currentQuiz = quizData[currentIdx];
                progressEl.innerText = `題目：${currentIdx + 1} / ${quizData.length}`;
                questionEl.innerText = currentQuiz.question;
                
                optionsContainer.innerHTML = '';
                currentQuiz.options.forEach((option, i) => {
                    const btn = document.createElement('button');
                    btn.innerText = option;
                    btn.className = "w-full text-left p-4 rounded-xl border border-gray-200 hover:bg-amber-100 hover:border-amber-300 transition duration-150 font-medium text-gray-700";
                    btn.onclick = () => selectAnswer(i, btn);
                    optionsContainer.appendChild(btn);
                });
            } else {
                showResult();
            }
        }

        function selectAnswer(selectedIdx, clickedBtn) {
            if (hasAnswered) return; // 防止重複點選
            hasAnswered = true;

            const currentQuiz = quizData[currentIdx];
            const allButtons = optionsContainer.querySelectorAll('button');

            // 禁用所有按鈕
            allButtons.forEach(btn => btn.disabled = true);

            if (selectedIdx === currentQuiz.correct) {
                score += 20;
                scoreDisplayEl.innerText = `得分：${score}`;
                clickedBtn.className = "w-full text-left p-4 rounded-xl bg-emerald-100 border border-emerald-500 text-emerald-800 font-bold";
                feedbackText.innerText = "???? 答對了！太厲害了！";
                feedbackText.className = "font-bold text-lg mb-2 text-emerald-700";
            } else {
                clickedBtn.className = "w-full text-left p-4 rounded-xl bg-rose-100 border border-rose-500 text-rose-800 font-bold";
                // 顯示正確答案
                allButtons[currentQuiz.correct].className = "w-full text-left p-4 rounded-xl bg-emerald-50 border border-emerald-300 text-emerald-700 font-semibold";
                feedbackText.innerText = "❌ 答錯囉！再接再厲！";
                feedbackText.className = "font-bold text-lg mb-2 text-rose-700";
            }

            explanationEl.innerText = currentQuiz.explanation;
            feedbackContainer.classList.remove('hidden');
        }

        nextBtn.onclick = () => {
            currentIdx++;
            loadQuiz();
        };

        function showResult() {
            quizContainer.classList.add('hidden');
            progressEl.parentElement.classList.add('hidden');
            resultContainer.classList.remove('hidden');
            document.getElementById('final-score').innerText = `總共得到 ${score} 分！`;
        }

        function restartQuiz() {
            currentIdx = 0;
            score = 0;
            scoreDisplayEl.innerText = `得分：${score}`;
            quizContainer.classList.remove('hidden');
            progressEl.parentElement.classList.remove('hidden');
            resultContainer.classList.add('hidden');
            loadQuiz();
        }

        // 初始化載入
        loadQuiz();
    </script>
</body>
</html>
