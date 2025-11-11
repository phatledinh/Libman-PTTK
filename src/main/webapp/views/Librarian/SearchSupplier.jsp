<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Tìm kiếm nhà cung cấp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        :root {
            --primary-color: #2563eb;
            --secondary-color: #64748b;
            --success-color: #10b981;
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --background-color: #f8fafc;
            --card-color: #ffffff;
            --text-primary: #1e293b;
            --text-secondary: #475569;
            --border-color: #e2e8f0;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: var(--text-primary);
            padding: 20px;
        }

        .container { max-width: 1200px; margin: 0 auto; }

        .header {
            text-align: center;
            margin-bottom: 30px;
            color: white;
        }

        .header h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .search-container {
	        display: flex;
	        justify-content: space-between;
            background: var(--card-color);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            margin-bottom: 25px;
        }

        .search-form {
            display: flex;
            gap: 12px;
            max-width: 600px;
            margin: 0 auto;
        }

        .search-input {
            flex: 1;
            padding: 12px 18px;
            border: 2px solid var(--border-color);
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .search-btn {
            padding: 12px 24px;
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .search-btn:hover { background: #1d4ed8; }

        .results-section {
            background: var(--card-color);
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .results-header {
            padding: 20px 25px;
            background: var(--primary-color);
            color: white;
        }

        .results-title {
            font-size: 1.2rem;
            font-weight: 600;
        }

        .table-container { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-color);
        }

        th {
            background: var(--background-color);
            padding: 15px 20px;
            text-align: left;
            font-weight: 600;
            color: var(--text-primary);
            border-bottom: 2px solid var(--border-color);
        }

        td {
            padding: 15px 20px;
            border-bottom: 1px solid var(--border-color);
        }

        tr:hover { background: #f8fafc; }

        .action-btn {
            padding: 6px 12px;
            background: var(--success-color);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85rem;
        }

        .action-btn:hover { opacity: 0.85; }

        .no-results {
            text-align: center;
            padding: 50px 20px;
            color: var(--text-secondary);
        }

        .no-results-icon {
            font-size: 3rem;
            margin-bottom: 15px;
            opacity: 0.5;
        }
    </style>
</head>

<body>
<div class="container">

    <div class="header">
        <h1>🏢 Tìm Kiếm Nhà Cung Cấp</h1>
    </div>

   
    <div class="search-container">
	    <form action="${pageContext.request.contextPath}/search-supplier" method="get" class="search-form">
	        <input type="text" name="keyword" class="search-input"
	               placeholder="Nhập tên nhà cung cấp..."
	               value="${param.keyword}">
	        <button type="submit" class="search-btn">Tìm kiếm</button>
	    </form>
	    
	    
	    <div>
	        <a href="${pageContext.request.contextPath}/add-supplier" 
	           class="action-btn" 
	           style="background: #2ecc71; text-decoration: none; padding: 10px 20px;">
	            ➕ Thêm nhà cung cấp mới
	        </a>
	    </div>
	</div>

    
    <c:if test="${not empty suppliers}">
        <div class="results-section">
            <div class="results-header">
                <h2 class="results-title">Kết quả tìm kiếm cho "${param.keyword}"</h2>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th width="10%">Mã NCC</th>
                        <th width="25%">Tên nhà cung cấp</th>
                        <th width="25%">Địa chỉ</th>
                        <th width="20%">Email</th>
                        <th width="10%">Điện thoại</th>
                        <th width="10%">Thao tác</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="supplier" items="${suppliers}">
                        <tr>
                            <td>${supplier.id}</td>
                            <td>${supplier.name}</td>
                            <td>${supplier.address}</td>
                            <td>${supplier.email}</td>
                            <td>${supplier.phone}</td>
                            <td>
                                <form action="${pageContext.request.contextPath}/start-import" method="post">
                                    <input type="hidden" name="supplierId" value="${supplier.id}">
                                    <button type="submit" class="action-btn">📥 Chọn nhập</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>

    
    <c:if test="${empty suppliers && not empty param.keyword}">
        <div class="results-section">
            <div class="no-results">
                <span class="no-results-icon">🔍</span>
                <h2 style="margin-bottom: 10px;">Không tìm thấy nhà cung cấp</h2>
                <p>
                    Không có nhà cung cấp nào phù hợp với từ khóa
                    "<strong>${param.keyword}</strong>"
                </p>
            </div>
        </div>
    </c:if>

</div>
</body>
</html>
