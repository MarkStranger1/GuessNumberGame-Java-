<%@ page contentType="text/html;charset=UTF-8" %>
<c:set var="guess" value="${sessionScope.guess != null ? sessionScope.guess : -1}" />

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
                text-align: center;
                color: #333;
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
                align-items: center;
                gap: 10px;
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
                width: 200px;
                padding: 10px;
                background-color: #888;
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 16px;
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

        <title>Игра</title>
    </head>
    <body>
        <c:if test="${guess != -1}">
            <!-- Показывает пользователю текущую догадку компьютера -->
            <h2>Вы загадали число. Компьютер думает, что это ${guess}</h2>
    
            <!-- Форма для ответа пользователя:
                 - "Меньше" → загаданное число меньше текущей догадки
                 - "Больше" → загаданное число больше
                 - "Угадал" → догадка верна -->
            <form action="game" method="post">
                <!-- Скрытое поле формы: передаёт на сервер информацию о том, 
                    что текущее действие — это ответ пользователя (respond) 
                    на догадку компьютера, а не начало новой игры -->
                <input type="hidden" name="action" value="respond" />
                <button name="result" value="less">Меньше</button>
                <button name="result" value="greater">Больше</button>
                <button name="result" value="equal">Угадал</button>
            </form>
        </c:if>
    </body>
</html>
