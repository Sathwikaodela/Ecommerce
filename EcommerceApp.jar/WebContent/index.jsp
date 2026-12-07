<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, model.Product" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${param.lang != null ? param.lang : 'en'}" />
<fmt:setBundle basename="i18n.messages" />

<html>
<head>
    <title><fmt:message key="title" /></title>
</head>
<body>
    <h1><fmt:message key="product.list" /></h1>
    <ul>
        <c:forEach var="product" items="${products}">
            <li>${product.name} - $${product.price}</li>
        </c:forEach>
    </ul>
</body>
</html>