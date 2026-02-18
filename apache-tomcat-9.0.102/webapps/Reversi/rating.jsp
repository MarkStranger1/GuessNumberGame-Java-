<%@ page import="java.util.Scanner" %>
<%@ page import="java.io.File" %>
<%@ page import="java.io.FileNotFoundException" %>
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
<h3>Win Rating</h3>
<div class = "_form">
    <form action ="Rating" method ="POST">
            <table>
                <tr><th>Login</th><th>Points</th></tr>
                <%
                    String fileName = "C:/Users/User/Desktop/Reversi/src/main/resources/records.txt";
                    Scanner scanner = new Scanner(new File(fileName));
                        while (scanner.hasNext()) {
                            %>
                <tr><td><%= scanner.next() %></td><td><%= scanner.nextInt() %></td></tr>
                <%
                        }
                    %>
            </table>
    </form>
</div>
</body>
</html>
