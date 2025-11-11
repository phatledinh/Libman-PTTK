<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Thêm nhà cung cấp</title>
    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3f37c9;
            --success: #4cc9f0;
            --light: #f8f9fa;
            --dark: #212529;
            --danger: #e63946;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: #f5f6fa;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .header {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        
        .header h1 {
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--dark);
            font-weight: 500;
        }
        
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e9ecef;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.1);
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .btn {
            padding: 12px 25px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn:hover {
            background: var(--secondary);
        }
        
        .btn-success {
            background: var(--success);
        }
        
        .btn-success:hover {
            background: #3aafd9;
        }
        
        .btn-danger {
            background: var(--danger);
        }
        
        .btn-danger:hover {
            background: #c1121f;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
        }
        
        .error-message {
            background: #fee;
            color: var(--danger);
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            border: 1px solid #fcc;
        }
        
        .success-message {
            background: #efe;
            color: #2ecc71;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            border: 1px solid #cfc;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>➕ Thêm nhà cung cấp mới</h1>
            <p>Thêm thông tin nhà cung cấp mới vào hệ thống</p>
        </div>

        <div class="form-container">
            <c:if test="${not empty error}">
                <div class="error-message">
                    ❌ ${error}
                </div>
            </c:if>
            
            <c:if test="${not empty success}">
                <div class="success-message">
                    ✅ ${success}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/add-supplier" method="POST">
                <div class="form-row">
                    <div class="form-group">
                        <label for="name">Tên nhà cung cấp *</label>
                        <input type="text" id="name" name="name" class="form-control" 
                               value="${param.name}" required placeholder="Nhập tên nhà cung cấp">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Số điện thoại *</label>
                        <input type="tel" id="phone" name="phone" class="form-control" 
                               value="${param.phone}" required placeholder="Nhập số điện thoại">
                    </div>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" class="form-control" 
                           value="${param.email}" placeholder="Nhập email">
                </div>

                <div class="form-group">
                    <label for="address">Địa chỉ</label>
                    <textarea id="address" name="address" class="form-control" 
                              rows="3" placeholder="Nhập địa chỉ">${param.address}</textarea>
                </div>

                <div class="form-group">
                    <label for="note">Ghi chú</label>
                    <textarea id="note" name="note" class="form-control" 
                              rows="3" placeholder="Ghi chú về nhà cung cấp">${param.note}</textarea>
                </div>

                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/search-supplier" class="btn btn-danger">
                        ↩️ Quay lại
                    </a>
                    <button type="submit" class="btn btn-success">
                        💾 Lưu nhà cung cấp
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>