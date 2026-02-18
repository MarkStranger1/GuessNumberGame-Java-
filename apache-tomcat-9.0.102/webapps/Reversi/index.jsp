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
<h3 id="hh">Login</h3>
<div class = "_form">
    <form action ="Login" method ="POST">
        <div id="divv">
        <input type="text" id="username" name="Username" class="Username" placeholder="Username">
        <br>
                <p id="p"><c:choose>
                    <c:when test="${emptyfield == 'empty'}">
                        Empty field!
                    </c:when>
                    <c:otherwise>
                        <br/>
                    </c:otherwise>
                </c:choose></p>
        <br>
        <input type = "submit" id="start" name = "skip" value = "Start">
        </div>
    </form>
</div>
</body>
</html>
