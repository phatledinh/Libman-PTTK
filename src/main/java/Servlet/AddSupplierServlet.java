package Servlet;

import java.io.IOException;
import java.sql.Connection;

import Dao.DAO;
import Dao.SupplierDAO;
import Model.Supplier;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add-supplier")
public class AddSupplierServlet extends HttpServlet {
	private SupplierDAO supplierDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		supplierDAO = new SupplierDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.getRequestDispatcher("/views/Librarian/AddSupplier.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String name = request.getParameter("name");
		String address = request.getParameter("address");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String note = request.getParameter("note");

		if (name == null || name.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {
			request.setAttribute("error", "Tên nhà cung cấp và số điện thoại là bắt buộc");
			request.getRequestDispatcher("/views/Librarian/AddSupplier.jsp").forward(request, response);
			return;
		}

		Supplier supplier = new Supplier();
		supplier.setName(name.trim());
		supplier.setAddress(address != null ? address.trim() : "");
		supplier.setEmail(email != null ? email.trim() : "");
		supplier.setPhone(phone.trim());
		supplier.setNote(note != null ? note.trim() : "");

		boolean success = supplierDAO.addSupplier(supplier);

		if (success) {
			request.setAttribute("success", "Thêm nhà cung cấp thành công! Mã NCC: " + supplier.getId());

			request.removeAttribute("name");
			request.removeAttribute("address");
			request.removeAttribute("email");
			request.removeAttribute("phone");
			request.removeAttribute("note");
		} else {
			request.setAttribute("error", "Có lỗi xảy ra khi thêm nhà cung cấp");
			request.setAttribute("name", name);
			request.setAttribute("address", address);
			request.setAttribute("email", email);
			request.setAttribute("phone", phone);
			request.setAttribute("note", note);
		}

		request.getRequestDispatcher("/views/Librarian/AddSupplier.jsp").forward(request, response);
	}
}