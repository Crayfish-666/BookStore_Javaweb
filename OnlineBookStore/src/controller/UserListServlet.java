package controller;

import model.bean.User;
import model.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class UserListServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String method = request.getParameter("method");
        UserDao dao = new UserDao();

        if ("delete".equals(method)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr);
                    dao.deleteUser(id);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/UserListServlet");
            return;
        }

        List<User> list = null;
        try {
            list = dao.ListUser();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        request.setAttribute("users", list);
        request.getRequestDispatcher("/client/admin/listUser.jsp").forward(request, response);
    }
}
