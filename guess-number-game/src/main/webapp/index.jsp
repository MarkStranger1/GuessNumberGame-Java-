<%@ page contentType="text/html;charset=UTF-8" %>
<html>
    <head>
        <style>
            /* Общий стиль для body */
            body {
                background-color: #f4f4f4;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                color: #333;
                margin: 0;
                padding: 2rem;
                display: flex;
                flex-direction: column;
                align-items: center;
                min-height: 100vh;
            }

            /* Заголовки */
            h2 {
                color: #444;
                font-size: 1.8rem;
                margin-bottom: 1rem;
                text-align: center;
            }

            /* Абзацы */
            p {
                font-size: 1.1rem;
                margin-bottom: 1.5rem;
                text-align: center;
            }

            /* Ссылки */
            a {
                text-decoration: none;
                color: #555;
                background-color: #e0e0e0;
                padding: 0.5rem 1rem;
                border-radius: 6px;
                transition: all 0.2s ease;
            }

            a:hover {
                background-color: #d5d5d5;
                color: #222;
            }

            /* Формы */
            form {
                display: flex;
                flex-direction: column;
                gap: 0.75rem;
                width: 100%;
                max-width: 320px;
            }

            /* Поля ввода */
            input[type="number"] {
                padding: 0.5rem;
                border: 1px solid #ccc;
                border-radius: 4px;
                background-color: #fff;
                color: #333;
            }

            /* Кнопки */
            button {
                padding: 0.6rem 1.2rem;
                border: none;
                border-radius: 6px;
                background-color: #888;
                color: white;
                font-size: 1rem;
                cursor: pointer;
                transition: background-color 0.2s ease;
            }

            button:hover {
                background-color: #777;
            }

            /* Выравнивание группы кнопок */
            form button {
                margin-top: 0.5rem;
            }
        </style>

        <title>Начать игру</title>
    </head>
    <body>
        <!-- Форма начала игры: пользователь задаёт диапазон -->
        <h2>Загадайте число в диапазоне</h2>
    
        <form action="game" method="post">
            <!-- Ввод минимального значения диапазона -->
            Минимум: <input type="number" name="min" required /><br />
    
            <!-- Ввод максимального значения диапазона -->
            Максимум: <input type="number" name="max" required /><br />
    
            <!-- Скрытое поле для указания действия старта игры -->
            <input type="hidden" name="action" value="start" />
    
            <!-- Кнопка для запуска игры -->
            <button type="submit">Начать игру</button>
        </form>
    </body>
</html>
