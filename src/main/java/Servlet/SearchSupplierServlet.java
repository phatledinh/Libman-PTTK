package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import Dao.DAO;
import Dao.SupplierDAO;
import Model.Supplier;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search-supplier")
public class SearchSupplierServlet extends HttpServlet {
	private SupplierDAO supplierDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		supplierDAO = new SupplierDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String keyword = request.getParameter("keyword");
		List<Supplier> suppliers;

		if (keyword != null && !keyword.trim().isEmpty()) {
			suppliers = supplierDAO.searchSuppliers(keyword);
		} else {
			suppliers = supplierDAO.searchSuppliers("");
		}

		request.setAttribute("suppliers", suppliers);
		request.getRequestDispatcher("/views/Librarian/SearchSupplier.jsp").forward(request, response);
	}
}