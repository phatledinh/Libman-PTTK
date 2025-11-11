<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Tìm kiếm tài liệu</title>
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

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: var(--text-primary);
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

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

        .search-btn:hover {
            background: #1d4ed8;
        }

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

        .table-container {
            overflow-x: auto;
        }

        .documents-table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-color);
        }

        .documents-table th {
            background: var(--background-color);
            padding: 15px 20px;
            text-align: left;
            font-weight: 600;
            color: var(--text-primary);
            border-bottom: 2px solid var(--border-color);
        }

        .documents-table td {
            padding: 15px 20px;
            border-bottom: 1px solid var(--border-color);
        }

        .documents-table tr:hover {
            background: #f8fafc;
        }

        .document-title {
            font-weight: 600;
            color: var(--primary-color);
            cursor: pointer;
            transition: color 0.2s ease;
        }

        .document-title:hover {
            color: #1d4ed8;
            text-decoration: underline;
        }

        .stock-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 6px;
            font-weight: 500;
            font-size: 0.8rem;
        }

        .stock-available {
            background: #dcfce7;
            color: #166534;
        }

        .stock-low {
            background: #fef3c7;
            color: #92400e;
        }

        .stock-out {
            background: #fee2e2;
            color: #991b1b;
        }

        .action-btn {
            padding: 6px 12px;
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            transition: background 0.2s ease;
        }

        .action-btn:hover {
            background: #1d4ed8;
        }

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

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }
            
            .header h1 {
                font-size: 1.8rem;
            }
            
            .search-form {
                flex-direction: column;
            }
            
            .search-container {
                padding: 20px;
            }
            
            .documents-table {
                font-size: 0.9rem;
            }
            
            .documents-table th,
            .documents-table td {
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🔍 Tìm Kiếm Tài Liệu</h1>
        </div>

        <div class="search-container">
            <form action="${pageContext.request.contextPath}/document-search" method="GET" class="search-form">
                <input type="text" name="keyword" class="search-input" 
                       placeholder="Nhập tên tài liệu, tác giả, thể loại..." 
                       value="${param.keyword}">
                <button type="submit" class="search-btn">
                    Tìm kiếm
                </button>
            </form>
        </div>

        <c:if test="${not empty documents}">
            <div class="results-section">
                <div class="results-header">
                    <h2 class="results-title">Kết quả tìm kiếm cho "${keyword}"</h2>
                </div>

                <div class="table-container">
                    <table class="documents-table">
                        <thead>
                            <tr>
                                <th width="30%">Tên tài liệu</th>
                                <th width="15%">Tác giả</th>
                                <th width="15%">Thể loại</th>
                                <th width="15%">Nhà xuất bản</th>
                                <th width="10%">Năm XB</th>
                                <th width="10%">Số lượng</th>
                                <th width="5%"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="doc" items="${documents}">
                                <tr>
                                    <td>
                                        <span class="document-title" onclick="viewDetail(${doc.id})">
                                            ${doc.title}
                                        </span>
                                    </td>
                                    <td>${doc.author}</td>
                                    <td>${doc.category}</td>
                                    <td>${doc.publisher}</td>
                                    <td>${doc.publishYear}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${doc.stock > 5}">
                                                <span class="stock-badge stock-available">
                                                    ${doc.stock}
                                                </span>
                                            </c:when>
                                            <c:when test="${doc.stock > 0}">
                                                <span class="stock-badge stock-low">
                                                    ${doc.stock}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="stock-badge stock-out">
                                                    ${doc.stock}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <button class="action-btn" onclick="viewDetail(${doc.id})">
                                            Chi tiết
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>

        <c:if test="${empty documents && not empty param.keyword}">
            <div class="results-section">
                <div class="no-results">
                    <span class="no-results-icon">🔍</span>
                    <h2 style="margin-bottom: 10px;">Không tìm thấy kết quả nào</h2>
                    <p style="margin-bottom: 20px;">
                        Không có tài liệu nào phù hợp với từ khóa "<strong>${param.keyword}</strong>"
                    </p>
                </div>
            </div>
        </c:if>
    </div>

    <script>
        function viewDetail(documentId) {
            window.location.href = '${pageContext.request.contextPath}/detail-document?id=' + documentId;
        }
    </script>
</body>
</html>