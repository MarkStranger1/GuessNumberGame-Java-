<%@ page isELIgnored="false"%>
<%@ page language="java" contentType="text/html;
charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<style><%@include file="styles2.css"%></style>

<!DOCTYPE html>
<html>
<head>
<meta charset="Win-1251" />
<link rel="stylesheet" href="styles2.css" />
<title>Reversi</title>
</head>
<body>
	<form action="Game" method="POST">
		<div id="content">
			<div id="menu">
				<div id="b1">
					<button type="submit" name="action" id = "bb1" value="exit">Exit</button>
				</div>
				<div  id="h">
					<h1>Reversi</h1>
				</div>
				<div id="b2">
					<button type="submit" name="action" id = "bb2" value="rating">Rating</button>
				</div>
		</div>
			<div>
				<span id="dark">${loginn}: ${game.darkCount}</span><span id="light">Computer:
					${game.lightCount}</span>
			</div>
			<div class="board" id="board">
				<div class="label"></div>
				<div class="label">A</div>
				<div class="label">B</div>
				<div class="label">C</div>
				<div class="label">D</div>
				<div class="label">E</div>
				<div class="label">F</div>
				<div class="label">G</div>
				<div class="label">H</div>
				<div class="label"></div>

				<c:forEach items="${grids}" var="mark" varStatus="count">
					<c:choose>
						<c:when test="${count.index == 0}">
							<div class="label">1</div>
						</c:when>
						<c:when test="${count.index % 8 == 0}">
							<div class="label">
								<fmt:formatNumber type="number" pattern="#"
									value="${count.index/8}" />
							</div>
							<div class="label">
								<fmt:formatNumber type="number" pattern="#"
									value="${(count.index/8)+1}" />
							</div>
						</c:when>
					</c:choose>

					<c:choose>
						<c:when test="${mark == null && valid[count.index]}">
							<button class="cell button" type="submit" name="action"
								value="loc ${count.index}"></button>
						</c:when>
						<c:otherwise>
							<div class="cell ${mark}"></div>
						</c:otherwise>
					</c:choose>
				</c:forEach>

				<div class="label">8</div>
				<div class="label"></div>
				<div class="label">A</div>
				<div class="label">B</div>
				<div class="label">C</div>
				<div class="label">D</div>
				<div class="label">E</div>
				<div class="label">F</div>
				<div class="label">G</div>
				<div class="label">H</div>
				<div class="label"></div>

				<c:if test="${over}">
					<div class="winning-message">
						${game.winner} !
						<button type="submit" name="action" value="restart">Start over</button>
					</div>
				</c:if>

			</div>
			<br />
			<button type="submit" name="action" value="restart">Start over</button>
		</div>
	</form>
</body>
</html>
