<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>Phiếu nhập tài liệu</title>
    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3a0ca3;
            --success: #4cc9f0;
            --light: #f8f9fa;
            --dark: #2b2d42;
            --gray: #6c757d;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            color: #333;
        }
        
        .invoice-container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }
        
        .invoice-header {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            padding: 30px;
            text-align: center;
            position: relative;
        }
        
        .invoice-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #4cc9f0, #f72585);
        }
        
        .invoice-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
            letter-spacing: 0.5px;
        }
        
        .invoice-subtitle {
            font-size: 16px;
            opacity: 0.9;
            font-weight: 300;
        }
        
        .invoice-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            padding: 30px;
            background: #f8fafc;
        }
        
        .info-section {
            background: white;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #e9ecef;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        .info-section h4 {
            color: var(--primary);
            margin-bottom: 15px;
            font-size: 16px;
            font-weight: 600;
            border-bottom: 2px solid #4cc9f0;
            padding-bottom: 8px;
        }
        
        .info-row {
            display: flex;
            margin-bottom: 8px;
            padding: 5px 0;
        }
        
        .info-label {
            font-weight: 600;
            width: 120px;
            color: var(--gray);
            font-size: 14px;
        }
        
        .info-value {
            flex: 1;
            color: var(--dark);
            font-weight: 500;
        }
        
        .invoice-table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }
        
        .invoice-table th {
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            padding: 16px 20px;
            text-align: left;
            font-weight: 600;
            color: var(--dark);
            border-bottom: 2px solid #dee2e6;
            font-size: 14px;
        }
        
        .invoice-table td {
            padding: 16px 20px;
            border-bottom: 1px solid #e9ecef;
            font-size: 14px;
        }
        
        .invoice-table tr:hover {
            background: #f8f9fa;
        }
        
        .text-right {
            text-align: right;
        }
        
        .text-center {
            text-align: center;
        }
        
        .total-section {
            padding: 25px 30px;
            background: #f8fafc;
            border-top: 2px solid #e9ecef;
        }
        
        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            font-size: 15px;
            color: var(--dark);
        }
        
        .grand-total {
            font-size: 18px;
            font-weight: 700;
            color: var(--primary);
            border-top: 2px solid #dee2e6;
            padding-top: 15px;
            margin-top: 15px;
        }
        
        .action-buttons {
            padding: 25px 30px;
            text-align: center;
            background: white;
            border-top: 1px solid #e9ecef;
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 12px 24px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        .btn-print {
            background: #2ecc71;
        }
        
        .btn-print:hover {
            background: #27ae60;
        }
        
        .btn-secondary {
            background: var(--gray);
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .document-title {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 4px;
        }
        
        .document-note {
            font-size: 12px;
            color: var(--gray);
            font-style: italic;
        }
        
        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            background: #d4edda;
            color: #155724;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }
            
            .invoice-info {
                grid-template-columns: 1fr;
                gap: 20px;
                padding: 20px;
            }
            
            .invoice-header {
                padding: 25px 20px;
            }
            
            .invoice-title {
                font-size: 24px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 250px;
                justify-content: center;
            }
            
            .invoice-table {
                font-size: 12px;
            }
            
            .invoice-table th,
            .invoice-table td {
                padding: 12px 8px;
            }
        }
        
        @media print {
            body {
                background: white !important;
                padding: 0;
            }
            
            .invoice-container {
                box-shadow: none;
                margin: 0;
            }
            
            .action-buttons {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="invoice-container">
        <!-- Header -->
        <div class="invoice-header">
            <div class="invoice-title">PHIẾU NHẬP TÀI LIỆU</div>
            <div class="invoice-subtitle">Hệ thống Quản lý Thư viện</div>
        </div>

        <!-- Info Sections -->
        <div class="invoice-info">
            <div class="info-section">
                <h4>📦 Thông tin nhà cung cấp</h4>
                <div class="info-row">
                    <span class="info-label">Mã NCC:</span>
                    <span class="info-value">${importSlip.supplier.id}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Tên NCC:</span>
                    <span class="info-value">${importSlip.supplier.name}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Địa chỉ:</span>
                    <span class="info-value">${importSlip.supplier.address}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Điện thoại:</span>
                    <span class="info-value">${importSlip.supplier.phone}</span>
                </div>
            </div>
            
            <div class="info-section">
                <h4>📋 Thông tin phiếu nhập</h4>
                <div class="info-row">
                    <span class="info-label">Mã phiếu:</span>
                    <span class="info-value">#${importSlip.id}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Ngày nhập:</span>
                    <span class="info-value"><fmt:formatDate value="${importSlip.importDate}" pattern="dd/MM/yyyy HH:mm" /></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Nhân viên:</span>
                    <span class="info-value">${importSlip.librarian.name}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Trạng thái:</span>
                    <span class="info-value"><span class="status-badge">✅ Đã hoàn thành</span></span>
                </div>
                <c:if test="${not empty importSlip.note}">
                <div class="info-row">
                    <span class="info-label">Ghi chú:</span>
                    <span class="info-value">${importSlip.note}</span>
                </div>
                </c:if>
            </div>
        </div>

        <!-- Items Table -->
        <table class="invoice-table">
            <thead>
                <tr>
                    <th width="50">STT</th>
                    <th>Tên tài liệu</th>
                    <th width="100" class="text-center">Số lượng</th>
                    <th width="120" class="text-right">Đơn giá</th>
                    <th width="140" class="text-right">Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="detail" items="${importSlip.importDetails}" varStatus="status">
                    <tr>
                        <td class="text-center">${status.index + 1}</td>
                        <td>
                            <div class="document-title">${detail.document.title}</div>
                            <c:if test="${not empty detail.note}">
                                <div class="document-note">📝 ${detail.note}</div>
                            </c:if>
                        </td>
                        <td class="text-center">${detail.quantity}</td>
                        <td class="text-right"><fmt:formatNumber value="${detail.price}" type="currency" currencySymbol="₫" /></td>
                        <td class="text-right"><fmt:formatNumber value="${detail.quantity * detail.price}" type="currency" currencySymbol="₫" /></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <!-- Total Section -->
        <div class="total-section">
            <div class="total-row">
                <span>Tổng số loại tài liệu:</span>
                <span><strong>${importSlip.importDetails.size()}</strong></span>
            </div>
            <div class="total-row">
                <span>Tổng số lượng nhập:</span>
                <span>
                    <strong>
                    <c:set var="totalQty" value="0" />
                    <c:forEach var="detail" items="${importSlip.importDetails}">
                        <c:set var="totalQty" value="${totalQty + detail.quantity}" />
                    </c:forEach>
                    ${totalQty}
                    </strong>
                </span>
            </div>
            <div class="total-row grand-total">
                <span>TỔNG THÀNH TIỀN:</span>
                <span>
                    <c:set var="totalAmt" value="0" />
                    <c:forEach var="detail" items="${importSlip.importDetails}">
                        <c:set var="totalAmt" value="${totalAmt + (detail.quantity * detail.price)}" />
                    </c:forEach>
                    <fmt:formatNumber value="${totalAmt}" type="currency" currencySymbol="₫" />
                </span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <button class="btn btn-print" ">
                In phiếu
            </button>
            
            <a href="${pageContext.request.contextPath}/views/Librarian/LibrarianHome.jsp" class="btn btn-secondary">
                Về trang chủ
            </a>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            document.body.style.opacity = '0';
            document.body.style.transition = 'opacity 0.5s ease';
            
            setTimeout(() => {
                document.body.style.opacity = '1';
            }, 100);
        });
    </script>
</body>
</html>