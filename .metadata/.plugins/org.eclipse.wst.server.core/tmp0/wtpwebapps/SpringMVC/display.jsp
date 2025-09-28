<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Styled JSP Page</title>
<style>
    body {
        font-family: Arial, sans-serif;
    }
    .message {
        color: blue;
        font-size: 20px;
    }
</style>
</head>
<body>
    <div class="message">
        ${msg}
    </div>
</body>
</html>
