<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Nhập tài liệu</title>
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
        
        .import-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .search-section, .import-list-section {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .section-title {
            color: var(--dark);
            margin-bottom: 20px;
            font-size: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .search-form {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .search-input {
            flex: 1;
            padding: 12px 15px;
            border: 2px solid #e9ecef;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .search-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.1);
        }
        
        .btn {
            padding: 12px 20px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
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
        
        .btn-sm {
            padding: 8px 15px;
            font-size: 12px;
        }
        
        .btn-add {
            background: #2ecc71;
            padding: 8px 12px;
            font-size: 12px;
        }
        
        .btn-add:hover {
            background: #27ae60;
        }
        
        /* Table Styles */
        .table-container {
            max-height: 400px;
            overflow-y: auto;
            margin-top: 15px;
            border: 1px solid #e9ecef;
            border-radius: 8px;
        }
        
        .data-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .data-table th {
            background: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            color: var(--dark);
            border-bottom: 2px solid #e9ecef;
            position: sticky;
            top: 0;
        }
        
        .data-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .data-table tr:last-child td {
            border-bottom: none;
        }
        
        .data-table tr:hover {
            background: #f8f9fa;
        }
        
        .text-center {
            text-align: center;
        }
        
        .text-right {
            text-align: right;
        }
        
        .action-cell {
            white-space: nowrap;
        }
        
        /* Đã di chuyển vào import-list-section */
        .total-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            border: 1px solid #e9ecef;
        }
        
        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .total-amount {
            font-size: 24px;
            font-weight: bold;
            color: var(--primary);
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        
        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
        }
        
        .modal-content {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 30px;
            border-radius: 10px;
            width: 90%;
            max-width: 500px;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .close-btn {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: #7f8c8d;
            padding: 0;
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .close-btn:hover {
            color: var(--dark);
            background: #f8f9fa;
            border-radius: 50%;
        }
        
        .form-group {
            margin-bottom: 15px;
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
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .header {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .welcome-section h1 {
            color: var(--dark);
            margin-bottom: 5px;
        }
        
        .welcome-section p {
            color: #7f8c8d;
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #7f8c8d;
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 15px;
            opacity: 0.5;
        }
        
        .loading {
            text-align: center;
            padding: 20px;
            color: #7f8c8d;
        }
        
        .error-message {
            background: #fee;
            color: var(--danger);
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
            border: 1px solid #fcc;
        }
        
        .document-title {
            font-weight: 600;
            color: var(--dark);
        }
        
        .document-info {
            font-size: 12px;
            color: #7f8c8d;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="welcome-section">
            <h1>Nhập tài liệu</h1>
            <c:if test="${not empty selectedSupplier}">
                <p>Nhà cung cấp: <strong>${selectedSupplier.name}</strong> | Mã NCC: ${selectedSupplier.id}</p>
            </c:if>
        </div>
        <div class="action-buttons">
            
            <button class="btn btn-success" onclick="submitImport()">
                ✅ Hoàn tất nhập
            </button>
        </div>
    </div>

    <div class="import-container">
        <!-- Search Section -->
        <div class="search-section">
            <h3 class="section-title">
                🔍 Tìm kiếm tài liệu
            </h3>
            
            <form action="${pageContext.request.contextPath}/search-document" method="GET" class="search-form">
                <input type="text" name="keyword" class="search-input" 
                       placeholder="Nhập tên tài liệu, tác giả, thể loại..."
                       value="${param.keyword}">
                <button type="submit" class="btn">
                    🔍 Tìm kiếm
                </button>
            </form>
            
            <div class="table-container" id="searchResults">
                <c:choose>
                    <c:when test="${not empty searchResults}">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Tên tài liệu</th>
                                    <th>Tác giả</th>
                                    <th>Thể loại</th>
                                    <th>Tồn kho</th>
                                    <th class="text-center">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="doc" items="${searchResults}">
                                    <tr>
                                        <td>
                                            <div class="document-title">${doc.title}</div>
                                            <c:if test="${not empty doc.publisher}">
                                                <div class="document-info">NXB: ${doc.publisher}</div>
                                            </c:if>
                                        </td>
                                        <td>${doc.author != null ? doc.author : '-'}</td>
                                        <td>${doc.category != null ? doc.category : '-'}</td>
                                        <td>${doc.stock}</td>
                                        <td class="text-center action-cell">
                                            <button class="btn btn-add btn-sm" 
                                                    onclick="openImportModal({
                                                        id: ${doc.id},
                                                        title: '${doc.title}',
                                                        author: '${doc.author}',
                                                        category: '${doc.category}',
                                                        publisher: '${doc.publisher}',
                                                        stock: ${doc.stock}
                                                    })">
                                                ➕ Thêm
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    <c:when test="${not empty param.keyword}">
                        <div class="empty-state">
                            <div>🔍</div>
                            <h3>Không tìm thấy tài liệu nào</h3>
                            <p>Hãy thử tìm kiếm với từ khóa khác</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div>🔍</div>
                            <h3>Nhập từ khóa để tìm kiếm</h3>
                            <p>Tìm kiếm tất cả tài liệu trong thư viện</p>
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <c:if test="${not empty error}">
                    <div class="error-message">
                        ❌ ${error}
                    </div>
                </c:if>
            </div>
        </div>

        
        <div class="import-list-section">
            <h3 class="section-title">
                📋 Danh sách nhập
            </h3>
            <div class="table-container" id="importList">
                <div class="empty-state">
                    <div>📋</div>
                    <h3>Chưa có tài liệu nào</h3>
                    <p>Chọn tài liệu từ kết quả tìm kiếm để thêm vào danh sách</p>
                </div>
            </div>
            
            <!-- Phần tổng kết đã được di chuyển vào đây -->
            <div class="total-section">
                <div class="total-row">
                    <div>
                        <div style="font-size: 14px; color: #7f8c8d;">Tổng số loại tài liệu</div>
                        <div style="font-size: 18px; font-weight: bold;" id="totalItems">0</div>
                    </div>
                    <div>
                        <div style="font-size: 14px; color: #7f8c8d;">Tổng số lượng</div>
                        <div style="font-size: 18px; font-weight: bold;" id="totalQuantity">0</div>
                    </div>
                    <div>
                        <div style="font-size: 14px; color: #7f8c8d;">Tổng thành tiền</div>
                        <div class="total-amount" id="totalAmount">0 ₫</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal -->
    <div id="importModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Nhập thông tin tài liệu</h3>
                <button class="close-btn" onclick="closeModal()">&times;</button>
            </div>
            <form id="importForm">
                <input type="hidden" id="documentId">
                <div class="form-group">
                    <label>Tài liệu</label>
                    <div id="documentInfo" style="padding: 12px; background: #f8f9fa; border-radius: 8px; margin-bottom: 15px; border: 1px solid #e9ecef;"></div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="quantity">Số lượng *</label>
                        <input type="number" id="quantity" name="quantity" class="form-control" min="1" required value="1">
                    </div>
                    <div class="form-group">
                        <label for="price">Đơn giá (₫) *</label>
                        <input type="number" id="price" name="price" class="form-control" min="0" step="1000" required placeholder="Nhập đơn giá">
                    </div>
                </div>
                <div class="form-group">
                    <label for="note">Ghi chú</label>
                    <textarea id="note" name="note" class="form-control" rows="3" placeholder="Ghi chú cho tài liệu này..."></textarea>
                </div>
                <div class="action-buttons">
                    <button type="button" class="btn btn-danger" onclick="closeModal()">Hủy</button>
                    <button type="submit" class="btn btn-success">Thêm vào danh sách</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Biến lưu trữ thông tin phiếu nhập hiện tại
        let currentImport = {
            details: []
        };

        // Nếu có nhà cung cấp được chọn
        <c:if test="${not empty selectedSupplier}">
        currentImport.supplier = { 
            id: ${selectedSupplier.id}, 
            name: "${selectedSupplier.name}" 
        };
        </c:if>

        const contextPath = '${pageContext.request.contextPath}';

        // =============================
        // SESSION STORAGE FUNCTIONS
        // =============================
        
        // Lưu dữ liệu phiếu nhập vào sessionStorage
        function saveImportToStorage() {
            try {
                sessionStorage.setItem('currentImport', JSON.stringify(currentImport));
                console.log('✅ Đã lưu phiếu nhập vào sessionStorage');
            } catch (error) {
                console.error('❌ Lỗi khi lưu vào sessionStorage:', error);
            }
        }

        // Khôi phục dữ liệu phiếu nhập từ sessionStorage
        function loadImportFromStorage() {
            try {
                const saved = sessionStorage.getItem('currentImport');
                if (saved) {
                    const parsed = JSON.parse(saved);
                    
                    // Kiểm tra xem có cùng nhà cung cấp không
                    if (currentImport.supplier && parsed.supplier) {
                        if (currentImport.supplier.id === parsed.supplier.id) {
                            currentImport = parsed;
                            console.log('✅ Đã khôi phục phiếu nhập từ sessionStorage');
                        } else {
                            console.log('🔄 Nhà cung cấp khác, tạo phiếu nhập mới');
                            sessionStorage.removeItem('currentImport');
                        }
                    } else if (!currentImport.supplier && !parsed.supplier) {
                        currentImport = parsed;
                        console.log('✅ Đã khôi phục phiếu nhập từ sessionStorage');
                    } else {
                        console.log('🔄 Thông tin nhà cung cấp không khớp, tạo mới');
                        sessionStorage.removeItem('currentImport');
                    }
                    
                    updateImportList();
                }
            } catch (error) {
                console.error('❌ Lỗi khi khôi phục từ sessionStorage:', error);
                sessionStorage.removeItem('currentImport');
            }
        }

        
        function openImportModal(doc) {
            console.log("Opening modal for document:", doc);
            
            document.getElementById('documentId').value = doc.id;
            
            // Hiển thị thông tin tài liệu
            let docInfoHTML = '<strong>' + escapeHtml(doc.title) + '</strong><br><small>';
            if (doc.author) docInfoHTML += 'Tác giả: ' + escapeHtml(doc.author) + ' | ';
            if (doc.category) docInfoHTML += 'Thể loại: ' + escapeHtml(doc.category);
            if (doc.publisher) docInfoHTML += '<br>Nhà xuất bản: ' + escapeHtml(doc.publisher);
            if (doc.stock) docInfoHTML += '<br>Tồn kho hiện tại: ' + doc.stock;
            docInfoHTML += '</small>';
            
            document.getElementById('documentInfo').innerHTML = docInfoHTML;

            // Reset form
            document.getElementById('quantity').value = "1";
            document.getElementById('price').value = "";
            document.getElementById('note').value = "";

            // Thiết lập sự kiện submit form
            document.getElementById('importForm').onsubmit = function(e) {
                e.preventDefault();
                addNewItem();
            };

            document.getElementById('importModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('importModal').style.display = 'none';
        }

        // Đóng modal khi click bên ngoài
        window.onclick = function(event) {
            const modal = document.getElementById('importModal');
            if (event.target === modal) {
                closeModal();
            }
        }

        // =============================
        // IMPORT LIST MANAGEMENT
        // =============================
        
        // Thêm tài liệu mới vào danh sách nhập
        function addNewItem() {
            const detail = {
                document: {
                    id: parseInt(document.getElementById('documentId').value),
                    title: document.getElementById('documentInfo').querySelector('strong').textContent
                },
                quantity: parseInt(document.getElementById('quantity').value),
                price: parseFloat(document.getElementById('price').value),
                note: document.getElementById('note').value
            };

            // Kiểm tra dữ liệu
            if (detail.quantity <= 0) {
                alert("Số lượng phải lớn hơn 0");
                return;
            }
            if (detail.price < 0) {
                alert("Đơn giá không được âm");
                return;
            }

            // Kiểm tra trùng lặp
            const isDuplicate = currentImport.details.some(item => 
                item.document.id === detail.document.id
            );
            
            if (isDuplicate) {
                if (confirm("Tài liệu này đã có trong danh sách. Bạn có muốn cập nhật số lượng và giá?")) {
                    // Tìm và cập nhật item trùng
                    const index = currentImport.details.findIndex(item => 
                        item.document.id === detail.document.id
                    );
                    currentImport.details[index] = detail;
                } else {
                    return;
                }
            } else {
                currentImport.details.push(detail);
            }

            updateImportList();
            saveImportToStorage(); // LƯU VÀO STORAGE
            closeModal();
            
            alert("✅ Đã thêm tài liệu vào danh sách nhập");
        }

        function editItem(index) {
            const detail = currentImport.details[index];
            const doc = {
                id: detail.document.id,
                title: detail.document.title,
                author: detail.author || '',
                category: detail.category || '',
                publisher: detail.publisher || '',
                stock: detail.stock || 0
            };
            
            openImportModal(doc);
            document.getElementById('quantity').value = detail.quantity;
            document.getElementById('price').value = detail.price;
            document.getElementById('note').value = detail.note || '';
            
            // Cập nhật sự kiện submit để sửa thay vì thêm mới
            document.getElementById('importForm').onsubmit = function(e) {
                e.preventDefault();
                
                const newDetail = {
                    document: detail.document,
                    quantity: parseInt(document.getElementById('quantity').value),
                    price: parseFloat(document.getElementById('price').value),
                    note: document.getElementById('note').value
                };

                currentImport.details[index] = newDetail;
                updateImportList();
                saveImportToStorage(); // LƯU VÀO STORAGE
                closeModal();
                
                alert("✅ Đã cập nhật thông tin tài liệu");
            };
        }

        function removeItem(index) {
            if (confirm("Bạn có chắc muốn xóa tài liệu này khỏi danh sách nhập?")) {
                currentImport.details.splice(index, 1);
                updateImportList();
                saveImportToStorage(); // LƯU VÀO STORAGE
            }
        }

        // Cập nhật danh sách nhập và tổng kết
        function updateImportList() {
            const container = document.getElementById('importList');
            const totalItems = document.getElementById('totalItems');
            const totalQuantity = document.getElementById('totalQuantity');
            const totalAmount = document.getElementById('totalAmount');

            container.innerHTML = '';
            
            let totalQty = 0;
            let totalAmt = 0;

            if (currentImport.details.length === 0) {
                container.innerHTML = '<div class="empty-state"><div>📋</div><h3>Chưa có tài liệu nào</h3><p>Chọn tài liệu từ kết quả tìm kiếm để thêm vào danh sách</p></div>';
            } else {
                // Tạo bảng danh sách nhập
                const table = document.createElement('table');
                table.className = 'data-table';
                
                // Tạo header
                const thead = document.createElement('thead');
                thead.innerHTML = '<tr><th>Tên tài liệu</th><th class="text-center">Số lượng</th><th class="text-right">Đơn giá</th><th class="text-right">Thành tiền</th><th class="text-center">Thao tác</th></tr>';
                table.appendChild(thead);
                
                // Tạo body
                const tbody = document.createElement('tbody');
                
                currentImport.details.forEach((detail, index) => {
                    const itemTotal = detail.quantity * detail.price;
                    totalQty += detail.quantity;
                    totalAmt += itemTotal;

                    const row = document.createElement('tr');
                    
                    let noteHTML = '';
                    if (detail.note) noteHTML = '<div class="document-info">Ghi chú: ' + escapeHtml(detail.note) + '</div>';
                    
                    // Tạo các ô dữ liệu
                    const titleCell = document.createElement('td');
                    titleCell.innerHTML = '<div class="document-title">' + escapeHtml(detail.document.title) + '</div>' + noteHTML;
                    
                    const quantityCell = document.createElement('td');
                    quantityCell.className = 'text-center';
                    quantityCell.textContent = detail.quantity;
                    
                    const priceCell = document.createElement('td');
                    priceCell.className = 'text-right';
                    priceCell.textContent = formatCurrency(detail.price);
                    
                    const totalCell = document.createElement('td');
                    totalCell.className = 'text-right';
                    totalCell.textContent = formatCurrency(itemTotal);
                    
                    const actionCell = document.createElement('td');
                    actionCell.className = 'text-center action-cell';
                    
                    const editButton = document.createElement('button');
                    editButton.className = 'btn btn-sm';
                    editButton.innerHTML = '✏️';
                    editButton.title = 'Sửa';
                    editButton.onclick = function() { editItem(index); };
                    
                    const deleteButton = document.createElement('button');
                    deleteButton.className = 'btn btn-danger btn-sm';
                    deleteButton.innerHTML = '🗑️';
                    deleteButton.title = 'Xóa';
                    deleteButton.onclick = function() { removeItem(index); };
                    
                    actionCell.appendChild(editButton);
                    actionCell.appendChild(deleteButton);
                    
                    // Thêm các ô vào hàng
                    row.appendChild(titleCell);
                    row.appendChild(quantityCell);
                    row.appendChild(priceCell);
                    row.appendChild(totalCell);
                    row.appendChild(actionCell);
                    
                    tbody.appendChild(row);
                });
                
                table.appendChild(tbody);
                container.appendChild(table);
            }

            // Cập nhật tổng kết
            totalItems.textContent = currentImport.details.length;
            totalQuantity.textContent = totalQty;
            totalAmount.textContent = formatCurrency(totalAmt);
        }

        // =============================
        // SUBMIT & CANCEL FUNCTIONS
        // =============================
        
        function submitImport() {
            if (currentImport.details.length === 0) {
                alert("Vui lòng thêm ít nhất một tài liệu vào danh sách nhập!");
                return;
            }

            if (!confirm("Bạn có chắc muốn hoàn tất phiếu nhập này?\nTổng số lượng: " + 
                        document.getElementById('totalQuantity').textContent + 
                        "\nTổng thành tiền: " + document.getElementById('totalAmount').textContent)) {
                return;
            }

            console.log("Submitting import:", currentImport);

            // Gửi dữ liệu đến server
            fetch(contextPath + '/import-document', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(currentImport)
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('HTTP error: ' + response.status);
                }
                return response.json();
            })
            .then(data => {
                console.log("Submit response:", data);
                if (data.success) {
                    clearImportStorage(); // XÓA DỮ LIỆU SAU KHI THÀNH CÔNG
                    alert("✅ Tạo phiếu nhập thành công!");
                    window.location.href = contextPath + '/import-document?slipId=' + data.slipId;
                } else {
                    alert('❌ Lỗi khi tạo phiếu nhập: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('❌ Có lỗi xảy ra khi gửi dữ liệu: ' + error.message);
            });
        }

        
        function formatCurrency(amount) {
            return new Intl.NumberFormat('vi-VN', { 
                style: 'currency', 
                currency: 'VND' 
            }).format(amount);
        }

        // Utility function để escape HTML
        function escapeHtml(text) {
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }

        // =============================
        // INITIALIZATION
        // =============================
        document.addEventListener('DOMContentLoaded', function() {
            // Khôi phục dữ liệu từ sessionStorage khi trang load
            loadImportFromStorage();
            
            // Kiểm tra nếu có thông báo thành công từ server
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('success') === 'true') {
                alert('✅ Phiếu nhập đã được tạo thành công!');
            }
            
            // Thêm cảnh báo về việc lưu tự động
            console.log('🔄 Dữ liệu phiếu nhập được tự động lưu. Bạn có thể tìm kiếm mà không sợ mất dữ liệu.');
        });
    </script>
</body>
</html>