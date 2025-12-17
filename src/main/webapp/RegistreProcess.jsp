<%--
  Created by IntelliJ IDEA.
  User: benmo
  Date: 11/12/2025
  Time: 21:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"  %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"  %>
<html>
<head>
    <title>Register process</title>
</head>
<h1>Register process</h1>
<body>
<c:choose>
    <c:when test="${empty param.username ||empty param.password}">
        <p style="color: red">Both username and password are required</p>
    </c:when>
    <c:when test="${fn: length(param.username)<5 || fn: length(param.password)<8 }">
        <p style="color: red">Invalid username or password </p>
    </c:when>
    <c:otherwise>
        <c:redirect url="register.jsp?register=true"/>
    </c:otherwise>
</c:choose>
<a href="register.jsp?username=${param.username}&&password=${param.password}">Go Back to register form</a>

</body>
</html>
