package Servlet;

import java.io.IOException;

import Dao.DocumentDAO;
import Model.Document;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/detail-document")
public class DetailDocumentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                int documentId = Integer.parseInt(idParam);
                DocumentDAO documentDAO = new DocumentDAO();
                Document document = documentDAO.getDocumentById(documentId);

                if (document != null) {
                    request.setAttribute("document", document);
                    request.getRequestDispatcher("/views/Reader/DetailDocument.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Tài liệu không tồn tại");
                }
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID không hợp lệ");
            }
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu tham số ID");
        }
    }
}