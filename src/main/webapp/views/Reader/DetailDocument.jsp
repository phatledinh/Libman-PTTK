<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Chi tiết tài liệu</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        :root {
            --primary-color: #2563eb;
            --secondary-color: #64748b;
            --success-color: #10b981;
            --background-color: #f8fafc;
            --card-color: #ffffff;
            --text-primary: #1e293b;
            --text-secondary: #475569;
            --border-color: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            color: var(--text-primary);
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: white;
            font-size: 2.5rem;
            font-weight: 700;
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
        }

        .document-card {
            background: var(--card-color);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
        }

        .document-header {
            border-bottom: 2px solid var(--border-color);
            padding-bottom: 20px;
            margin-bottom: 30px;
        }

        .document-title {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-primary);
            line-height: 1.3;
            margin-bottom: 10px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .info-item {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .info-label {
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-value {
            font-size: 1rem;
            color: var(--text-primary);
            font-weight: 500;
        }

        .stock-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.875rem;
        }

        .stock-available {
            background: #dcfce7;
            color: #166534;
        }

        .stock-low {
            background: #fef3c7;
            color: #92400e;
        }

        .description-section {
            margin-top: 30px;
        }

        .description-label {
            font-size: 1rem;
            font-weight: 600;
            color: var(--text-secondary);
            margin-bottom: 10px;
        }

        .description-content {
            background: var(--background-color);
            padding: 20px;
            border-radius: 12px;
            border-left: 4px solid var(--primary-color);
            line-height: 1.6;
            color: var(--text-primary);
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 40px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-primary {
            background: var(--primary-color);
            color: white;
        }

        .btn-secondary {
            background: var(--background-color);
            color: var(--text-secondary);
            border: 1px solid var(--border-color);
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .btn:active {
            transform: translateY(0);
        }

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }
            
            .document-card {
                padding: 25px;
            }
            
            .document-title {
                font-size: 1.5rem;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Chi tiết tài liệu</h1>
        </div>

        <c:if test="${not empty document}">
            <div class="document-card">
                <div class="document-header">
                    <h1 class="document-title">${document.title}</h1>
                </div>

                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">✍️ Tác giả</span>
                        <span class="info-value">${document.author}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">📚 Thể loại</span>
                        <span class="info-value">${document.category}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">🏢 Nhà xuất bản</span>
                        <span class="info-value">${document.publisher}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">📅 Năm xuất bản</span>
                        <span class="info-value">${document.publishYear}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">📊 Số lượng còn</span>
                        <span class="info-value">
                            <span class="stock-badge ${document.stock > 5 ? 'stock-available' : 'stock-low'}">
                                ${document.stock} cuốn
                            </span>
                        </span>
                    </div>
                </div>

                <div class="description-section">
                    <div class="description-label">📖 Mô tả</div>
                    <div class="description-content">
                        ${not empty document.description ? document.description : 'Chưa có mô tả cho tài liệu này.'}
                    </div>
                </div>

                <div class="action-buttons">
                    <button class="btn btn-primary" onclick="goBack()">
                        ← Quay lại
                    </button>
                </div>
            </div>
        </c:if>

        <c:if test="${empty document}">
            <div class="document-card">
                <div style="text-align: center; padding: 40px;">
                    <div style="font-size: 4rem; margin-bottom: 20px;">📕</div>
                    <h2 style="color: var(--text-secondary); margin-bottom: 10px;">Không tìm thấy tài liệu</h2>
                    <p style="color: var(--text-secondary);">Tài liệu bạn đang tìm kiếm không tồn tại hoặc đã bị xóa.</p>
                    <button class="btn btn-primary" onclick="goBack()" style="margin-top: 20px;">
                        ← Quay lại
                    </button>
                </div>
            </div>
        </c:if>
    </div>

    <script>
        function goBack() {
            window.history.back();
        }

        
        document.addEventListener('DOMContentLoaded', function() {
            document.body.style.opacity = '0';
            document.body.style.transition = 'opacity 0.3s ease';
            
            setTimeout(() => {
                document.body.style.opacity = '1';
            }, 100);
        });
    </script>
</body>
</html>