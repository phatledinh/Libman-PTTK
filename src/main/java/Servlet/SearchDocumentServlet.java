package Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

import Dao.DAO;
import Dao.DocumentDAO;
import Model.Document;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search-document")
public class SearchDocumentServlet extends HttpServlet {
	private DocumentDAO documentDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		documentDAO = new DocumentDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String keyword = request.getParameter("keyword");

		if (keyword == null) {
			keyword = "";
		}

		List<Document> documents;

		try {

			documents = documentDAO.searchDocuments(keyword);

			request.setAttribute("searchResults", documents);
			request.setAttribute("searchKeyword", keyword);

			request.getRequestDispatcher("/views/Librarian/ImportDocument.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			System.err.println("Error in servlet: " + e.getMessage());
			request.setAttribute("error", "Lỗi tìm kiếm: " + e.getMessage());
			request.getRequestDispatcher("/views/Librarian/ImportDocument.jsp").forward(request, response);
		}
	}
}