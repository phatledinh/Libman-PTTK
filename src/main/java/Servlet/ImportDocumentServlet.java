package Servlet;

import java.io.BufferedReader;
import java.io.IOException;
import java.sql.Connection;
import java.util.Date;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

import Dao.DAO;
import Dao.ImportSlipDAO;
import Model.Document;
import Model.ImportDetail;
import Model.ImportSlip;
import Model.Librarian;
import Model.Supplier;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/import-document")
public class ImportDocumentServlet extends HttpServlet {
	private ImportSlipDAO importSlipDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		importSlipDAO = new ImportSlipDAO(connection);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("application/json");
		response.setCharacterEncoding("UTF-8");

		try {

			StringBuilder sb = new StringBuilder();
			BufferedReader reader = request.getReader();
			String line;
			while ((line = reader.readLine()) != null) {
				sb.append(line);
			}
			String jsonData = sb.toString();

			JsonObject jsonObject = JsonParser.parseString(jsonData).getAsJsonObject();

			HttpSession session = request.getSession();

			Supplier supplier = (Supplier) session.getAttribute("selectedSupplier");
			if (supplier == null) {
				sendErrorResponse(response, "Không tìm thấy nhà cung cấp. Vui lòng chọn nhà cung cấp trước.");
				return;
			}

			User currentUser = (User) session.getAttribute("user");
			if (currentUser == null) {
				sendErrorResponse(response, "Người dùng chưa đăng nhập");
				return;
			}

			if (!"Librarian".equals(currentUser.getRole())) {
				sendErrorResponse(response, "Bạn không có quyền thực hiện chức năng này");
				return;
			}

			ImportSlip currentImport = new ImportSlip();
			currentImport.setSupplier(supplier);
			currentImport.setLibrarian(new Librarian(currentUser));
			currentImport.setImportDate(new Date());
			currentImport.setNote("Phiếu nhập từ hệ thống");

			if (jsonObject.has("details") && jsonObject.get("details").isJsonArray()) {
				var detailsArray = jsonObject.getAsJsonArray("details");
				for (var detailElement : detailsArray) {
					JsonObject detailObj = detailElement.getAsJsonObject();
					JsonObject docObj = detailObj.getAsJsonObject("document");

					ImportDetail detail = new ImportDetail();

					Document document = new Document();
					document.setId(docObj.get("id").getAsInt());
					document.setTitle(docObj.get("title").getAsString());
					detail.setDocument(document);

					detail.setQuantity(detailObj.get("quantity").getAsInt());
					detail.setPrice(detailObj.get("price").getAsDouble());

					if (detailObj.has("note") && !detailObj.get("note").isJsonNull()) {
						detail.setNote(detailObj.get("note").getAsString());
					}

					currentImport.getImportDetails().add(detail);
				}
			}

			if (currentImport.getImportDetails().isEmpty()) {
				sendErrorResponse(response, "Danh sách tài liệu nhập không được trống");
				return;
			}

			int slipId = importSlipDAO.createImportSlip(currentImport);

			if (slipId > 0) {

				session.removeAttribute("selectedSupplier");

				JsonObject successResponse = new JsonObject();
				successResponse.addProperty("success", true);
				successResponse.addProperty("slipId", slipId);
				successResponse.addProperty("message", "Tạo phiếu nhập thành công");

				response.getWriter().write(new Gson().toJson(successResponse));
				System.out.println("Import slip created successfully with ID: " + slipId);
			} else {
				sendErrorResponse(response, "Lỗi khi tạo phiếu nhập trong database");
			}

		} catch (Exception e) {
			e.printStackTrace();
			sendErrorResponse(response, "Lỗi hệ thống: " + e.getMessage());
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String slipIdParam = request.getParameter("slipId");
		if (slipIdParam != null) {
			try {
				int slipId = Integer.parseInt(slipIdParam);
				ImportSlip importSlip = importSlipDAO.getImportSlipById(slipId);

				if (importSlip != null) {
					request.setAttribute("importSlip", importSlip);
					request.getRequestDispatcher("/views/Librarian/Invoice.jsp").forward(request, response);
				} else {
					response.sendError(HttpServletResponse.SC_NOT_FOUND, "Phiếu nhập không tồn tại");
				}
			} catch (NumberFormatException e) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID phiếu nhập không hợp lệ");
			}
		} else {

			request.getRequestDispatcher("/views/Librarian/ImportDocument.jsp").forward(request, response);
		}
	}

	private void sendErrorResponse(HttpServletResponse response, String message) throws IOException {
		JsonObject errorResponse = new JsonObject();
		errorResponse.addProperty("success", false);
		errorResponse.addProperty("message", message);
		response.getWriter().write(new Gson().toJson(errorResponse));
	}
}