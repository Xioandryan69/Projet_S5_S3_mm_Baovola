<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Airline Management</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; }
        .container { display: flex; }
        .sidebar {
            width: 220px;
            background: #1f2937;
            color: white;
            min-height: 100vh;
            padding: 15px;
        }
        .sidebar a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 8px 0;
        }
        .content {
            flex: 1;
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border-bottom: 1px solid #ddd;
            padding: 8px;
        }
        th {
            background: #f3f4f6;
        }
        .btn {
            padding: 6px 10px;
            background: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-danger {
            background: #dc2626;
        }
        .search-bar {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
<div class="container">
