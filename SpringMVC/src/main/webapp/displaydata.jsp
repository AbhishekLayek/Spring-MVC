<%@page import="springmvc.dto.PilotDto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Display Data</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #74ebd5, #acb6e5);
            margin: 0;
            padding: 40px 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            width: 90%;
            max-width: 900px;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        h2 {
            color: #333;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
        }
        tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        tr:hover {
            background-color: #e0e7ff;
        }
        td {
            color: #555;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Pilot Credentials</h2>
        <% PilotDto pdto = (PilotDto)request.getAttribute("msg"); %>
        <table>
            <tr>
                <th>Email</th>
                <th>Password</th>
            </tr>
            <tr>
                <td><%= pdto.getEmail() %></td>
                <td><%= pdto.getPassword() %></td>
            </tr>
        </table>
    </div>
</body>
</html>
