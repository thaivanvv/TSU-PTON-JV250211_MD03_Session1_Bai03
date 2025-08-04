<%@ page import="com.example.bai03.Entity.Customer" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Bai 03</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border: 1px solid #ddd;
            border-collapse: collapse;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: lightblue;
        }
        img {
            border-radius: 50%;
            border: 2px solid #ddd;
            background-repeat: no-repeat;
            background-size: cover;
        }
    </style>
</head>
<body>
    <table>
        <tr>
            <th>STT</th>
            <th>NAME</th>
            <th>DATE OF BIRTH</th>
            <th>ADDRESS</th>
            <th>IMAGE</th>
        </tr>
        <%
            List<Customer> customers = (List<Customer>) request.getAttribute("customers");
            if(customers != null){
                int index = 1;
                for(Customer c : customers){
        %>
        <tr>
            <td><%= index++%></td>
            <td><%= c.getName()%></td>
            <td><%= c.getDateOfBirth()%></td>
            <td><%= c.getAddress()%></td>
            <td><img width="100" height="100" src="<%=c.getImage()%>" alt=""></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr> <td colspan="5" style="text-align: center;">No customers found.</td></tr>
        <%
            }
        %>
    </table>
</body>
</html>