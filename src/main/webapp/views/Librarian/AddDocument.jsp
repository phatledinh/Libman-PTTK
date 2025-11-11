<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Thêm tài liệu</title>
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
        
        .quick-actions {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .quick-action-btn {
            padding: 8px 15px;
            background: #f8f9fa;
            border: 1px solid #e9ecef;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
        }
        
        .quick-action-btn:hover {
            background: #e9ecef;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📚 Thêm tài liệu mới</h1>
            <p>Thêm thông tin tài liệu mới vào hệ thống thư viện</p>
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

            <form action="${pageContext.request.contextPath}/add-document" method="POST">
                <div class="form-group">
                    <label for="title">Tên tài liệu *</label>
                    <input type="text" id="title" name="title" class="form-control" 
                           value="${param.title}" required placeholder="Nhập tên tài liệu">
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="author">Tác giả</label>
                        <input type="text" id="author" name="author" class="form-control" 
                               value="${param.author}" placeholder="Nhập tên tác giả">
                    </div>
                    
                    <div class="form-group">
                        <label for="category">Thể loại</label>
                        <input type="text" id="category" name="category" class="form-control" 
                               value="${param.category}" placeholder="Nhập thể loại">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="publisher">Nhà xuất bản</label>
                        <input type="text" id="publisher" name="publisher" class="form-control" 
                               value="${param.publisher}" placeholder="Nhập tên NXB">
                    </div>
                    
                    <div class="form-group">
                        <label>Ngày xuất bản:</label>
						<input type="date" name="publishDate" required>

                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="stock">Số lượng tồn *</label>
                        <input type="number" id="stock" name="stock" class="form-control" 
                               value="${empty param.stock ? 0 : param.stock}" required min="0">
                    </div>
                </div>

                <div class="form-group">
                    <label for="description">Mô tả</label>
                    <textarea id="description" name="description" class="form-control" 
                              rows="4" placeholder="Mô tả về tài liệu">${param.description}</textarea>
                </div>

                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/import-document" class="btn btn-danger">
                        ↩️ Quay lại
                    </a>
                    <button type="submit" class="btn btn-success">
                        💾 Lưu tài liệu
                    </button>
                </div>
            </form>
        </div>
    </div>


</body>
</html>