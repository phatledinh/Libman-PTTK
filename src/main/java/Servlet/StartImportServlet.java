package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.Date;

import Dao.DAO;
import Dao.SupplierDAO;
import Model.ImportSlip;
import Model.Supplier;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/start-import")
public class StartImportServlet extends HttpServlet {
	private SupplierDAO supplierDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		supplierDAO = new SupplierDAO(connection);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");

		if (user == null || !"Librarian".equals(user.getRole())) {
			response.sendRedirect("login.jsp");
			return;
		}

		int supplierId = Integer.parseInt(request.getParameter("supplierId"));
		Supplier supplier = supplierDAO.getSupplierById(supplierId);

		if (supplier != null) {

			ImportSlip importSlip = new ImportSlip();
			importSlip.setSupplier(supplier);
			importSlip.setLibrarian(new Model.Librarian(user));
			importSlip.setImportDate(new Date());
			importSlip.setImportDetails(new ArrayList<>());

			session.setAttribute("currentImport", importSlip);
			session.setAttribute("selectedSupplier", supplier);

			response.sendRedirect(request.getContextPath() + "/views/Librarian/ImportDocument.jsp");
		} else {
			request.setAttribute("error", "Nhà cung cấp không tồn tại");
			request.getRequestDispatcher("/views/Librarian/SearchSupplier.jsp").forward(request, response);
		}
	}
}