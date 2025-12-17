<%--
  Created by IntelliJ IDEA.
  User: benmo
  Date: 11/12/2025
  Time: 21:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<html>
<head>
    <title>Register</title>
</head>
<body>
<h1>User Register Form</h1>
<c:choose>
    <c:when test="${param.register=='true'}">
        <p style="color: green;">Register Successfully!</p>
    </c:when>
    <c:otherwise>
        <form action="./RegistreProcess.jsp" method="post">


            <p>username: <input type="text" placeholder="username" name="username" value="${param.username}"></p>
            <p>password: <input type="password" placeholder="password" name="password" value="${param.password}"></p>
            <p><input type="submit" value="Register"></p>


        </form>
    </c:otherwise>

</c:choose>


</body>
</html>
