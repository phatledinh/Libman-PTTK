<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Librian Home</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #333;
            line-height: 1.6;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 500px;
            padding: 40px 30px;
            text-align: center;
        }
        
        .header {
            margin-bottom: 30px;
        }
        
        .header h1 {
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 15px;
        }
        
        .user-info {
            color: #4b6cb7;
            font-size: 16px;
            font-weight: 500;
            background: #f0f4ff;
            padding: 8px 15px;
            border-radius: 20px;
            display: inline-block;
        }
        
        .search-section {
            margin-bottom: 40px;
        }
        
        .search-btn {
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            color: white;
            border: none;
            border-radius: 5px;
            padding: 15px 30px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            display: inline-block;
            text-decoration: none;
        }
        
        .search-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(75, 108, 183, 0.4);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Trang chủ nhân viên thư viện</h1>
            <div class="user-info">Xin chào: <c:out value="${sessionScope.user.name}" default="Nhân viên thư viện" /></div>
        </div>
        
        <section class="search-section">
            <a href="${pageContext.request.contextPath}/views/Librarian/SearchSupplier.jsp" class="search-btn">Nhập tài liệu</a>
        </section>
    </div>
</body>
</html>