package controller;

import model.bean.User;
import model.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class UserEditServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String method = request.getParameter("method");
        
        if ("save".equals(method)) {
            // Save updated user
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String email = request.getParameter("email");
                String name = request.getParameter("name");
                String password = request.getParameter("password");
                String sex = request.getParameter("sex");
                String telephone = request.getParameter("telephone");
                String introduce = request.getParameter("introduce");

                User user = new User();
                user.setId(id);
                user.setEmail(email);
                user.setName(name);
                user.setPassword(password);
                user.setSex(sex);
                user.setTelephone(telephone);
                user.setIntroduce(introduce);

                UserDao dao = new UserDao();
                dao.updateUser(user);
                
                response.sendRedirect(request.getContextPath() + "/UserListServlet");
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().write("Update failed: " + e.getMessage());
            }
        } else {
            doGet(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                UserDao dao = new UserDao();
                User user = dao.findUserById(id);
                request.setAttribute("u", user);
                request.getRequestDispatcher("/client/admin/user_edit.jsp").forward(request, response);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
