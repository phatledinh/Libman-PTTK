package Servlet;

import java.io.IOException;
import java.sql.Connection;

import Dao.DAO;
import Dao.DocumentDAO;
import Model.Document;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add-document")
public class AddDocumentServlet extends HttpServlet {
	private DocumentDAO documentDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		documentDAO = new DocumentDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.getRequestDispatcher("/views/Librarian/AddDocument.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String title = request.getParameter("title");
		String category = request.getParameter("category");
		String publisher = request.getParameter("publisher");
		String publishDateStr = request.getParameter("publishDate");
		String author = request.getParameter("author");
		String stockStr = request.getParameter("stock");
		String description = request.getParameter("description");

		if (title == null || title.trim().isEmpty()) {
			request.setAttribute("error", "Tên tài liệu là bắt buộc");

			return;
		}

		int stock = 0;
		try {
			stock = Integer.parseInt(stockStr);
			if (stock < 0) {
				request.setAttribute("error", "Số lượng tồn không được âm");

				return;
			}
		} catch (NumberFormatException e) {
			request.setAttribute("error", "Số lượng tồn phải là số hợp lệ");

			return;
		}

		java.sql.Date publishDate = null;

		if (publishDateStr != null && !publishDateStr.isEmpty()) {
			publishDate = java.sql.Date.valueOf(publishDateStr);
		}

		Document document = new Document();
		document.setTitle(title.trim());
		document.setCategory(category != null ? category.trim() : "");
		document.setPublisher(publisher != null ? publisher.trim() : "");
		document.setPublishYear(publishDate);
		document.setAuthor(author != null ? author.trim() : "");
		document.setStock(stock);
		document.setDescription(description != null ? description.trim() : "");

		boolean success = documentDAO.addDocument(document);

		if (success) {
			request.setAttribute("success", "Thêm tài liệu thành công! Mã tài liệu: " + document.getId());

			request.removeAttribute("title");
			request.removeAttribute("category");
			request.removeAttribute("publisher");
			request.removeAttribute("publishYear");
			request.removeAttribute("author");
			request.removeAttribute("stock");
			request.removeAttribute("description");
		} else {
			request.setAttribute("error", "Có lỗi xảy ra khi thêm tài liệu");

		}

		request.getRequestDispatcher("/views/Librarian/AddDocument.jsp").forward(request, response);
	}

}