package Servlet;

import java.io.IOException;
import java.sql.Connection;

import Dao.DAO;
import Dao.UserDAO;
import Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private UserDAO userDAO;

	@Override
	public void init() throws ServletException {
		Connection connection = DAO.getConnection();
		userDAO = new UserDAO(connection);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");

		User user = userDAO.login(username, password);

		if (user != null) {
			HttpSession session = request.getSession();
			session.setAttribute("user", user);

			if ("Librarian".equals(user.getRole())) {
				response.sendRedirect(request.getContextPath() + "/views/Librarian/LibrarianHome.jsp");
			} else if ("Reader".equals(user.getRole())) {
				response.sendRedirect(request.getContextPath() + "/views/Reader/ReaderHome.jsp");
			} else {

				response.sendRedirect(request.getContextPath() + "/views/home.jsp");
			}
		} else {
			request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng");
			request.getRequestDispatcher("/views/login.jsp").forward(request, response);
		}
	}
}