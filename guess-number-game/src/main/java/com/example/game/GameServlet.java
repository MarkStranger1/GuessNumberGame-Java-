package com.example.game;

// Импорт необходимых классов для работы сервлетов
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

// Аннотация, указывающая путь, по которому будет доступен сервлет
@WebServlet("/game")
public class GameServlet extends HttpServlet {

    // Обработка POST-запросов к сервлету
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Получаем текущую сессию пользователя (создаём новую, если нет)
        HttpSession session = request.getSession(true);

        // Получаем параметр "action" из запроса — определяет, что пользователь хочет сделать
        String action = request.getParameter("action");

        try {
            // Обработка начала новой игры
            if ("start".equals(action)) {
                // Получаем минимальное и максимальное значения от пользователя
                int min = Integer.parseInt(request.getParameter("min"));
                int max = Integer.parseInt(request.getParameter("max"));

                // Проверка на корректность диапазона (min должен быть меньше max)
                if (min >= max) {
                    response.sendRedirect("error.jsp"); // Переход на страницу ошибки
                    return;
                }

                // Вычисляем первую попытку компьютера — середину диапазона
                int guess = (min + max) / 2;

                // Сохраняем данные в сессию для последующих шагов игры
                session.setAttribute("min", min);
                session.setAttribute("max", max);
                session.setAttribute("guess", guess);

                // Переходим на страницу игры, чтобы показать пользователю текущую попытку
                response.sendRedirect("game.jsp");

            // Обработка ответа пользователя на предыдущую попытку
            } else if ("respond".equals(action)) {
                // Получаем результат ответа пользователя: "greater", "less" или "equal"
                String result = request.getParameter("result");

                // Получаем текущие значения из сессии
                Integer min = (Integer) session.getAttribute("min");
                Integer max = (Integer) session.getAttribute("max");
                Integer guess = (Integer) session.getAttribute("guess");

                // Если что-то из параметров не найдено в сессии — ошибка
                if (min == null || max == null || guess == null) {
                    response.sendRedirect("error.jsp");
                    return;
                }

                // В зависимости от ответа пользователя — корректируем диапазон
                switch (result) {
                    case "greater": // Загаданное число больше — сдвигаем нижнюю границу вверх
                        min = guess + 1;
                        break;
                    case "less": // Загаданное число меньше — сдвигаем верхнюю границу вниз
                        max = guess - 1;
                        break;
                    case "equal": // Угадали — переход на страницу победы
                        response.sendRedirect("win.jsp");
                        return;
                }

                // Если границы стали некорректными — пользователь, возможно, обманывает
                if (min > max) {
                    response.sendRedirect("cheat.jsp"); // Страница с сообщением о нечестной игре
                    return;
                }

                // Вычисляем новую попытку — снова середина обновлённого диапазона
                guess = (min + max) / 2;

                // Сохраняем новые данные в сессию
                session.setAttribute("min", min);
                session.setAttribute("max", max);
                session.setAttribute("guess", guess);

                // Переход на страницу игры для отображения новой попытки
                response.sendRedirect("game.jsp");

            // Если действие не распознано — ошибка
            } else {
                response.sendRedirect("error.jsp");
            }

        // Обработка любых исключений, чтобы приложение не упало
        } catch (Exception e) {
            e.printStackTrace(); // Выводим стек ошибки в консоль (для разработчика)
            response.sendRedirect("error.jsp"); // Перенаправляем пользователя на страницу ошибки
        }
    }
}
