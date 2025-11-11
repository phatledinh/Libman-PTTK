package Servlet;

import java.io.IOException;
import java.util.List;

import Dao.DocumentDAO;
import Model.Document;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/document-search")
public class DocumentServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String keyword = request.getParameter("keyword");
		DocumentDAO documentDAO = new DocumentDAO();
		List<Document> documents;

		if (keyword != null && !keyword.trim().isEmpty()) {

			documents = documentDAO.searchDocuments(keyword);
		} else {

			documents = documentDAO.searchDocuments("");
		}

		request.setAttribute("documents", documents);
		request.setAttribute("keyword", keyword);
		request.getRequestDispatcher("/views/Reader/SearchDocument.jsp").forward(request, response);
	}
}