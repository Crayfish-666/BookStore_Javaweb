package controller;

import model.bean.Product;
import model.dao.ProductDao;
import org.apache.commons.beanutils.BeanUtils;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class AdminProductServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String method = request.getParameter("method");
        ProductDao dao = new ProductDao();
        
        if (method == null || method.equals("list")) {
            List<Product> list = dao.ListProduct();
            request.setAttribute("products", list);
            request.getRequestDispatcher("/client/admin/productList.jsp").forward(request, response);
        } else if (method.equals("add")) {
            request.getRequestDispatcher("/client/admin/productForm.jsp").forward(request, response);
        } else if (method.equals("edit")) {
            String id = request.getParameter("id");
            Product p = dao.getProduct(Integer.parseInt(id));
            request.setAttribute("product", p);
            request.getRequestDispatcher("/client/admin/productForm.jsp").forward(request, response);
        } else if (method.equals("delete")) {
            String id = request.getParameter("id");
            dao.deleteProduct(Integer.parseInt(id));
            response.sendRedirect(request.getContextPath() + "/AdminProductServlet?method=list");
        } else if (method.equals("save")) {
            Product p = new Product();
            try {
                BeanUtils.populate(p, request.getParameterMap());
                // Handle logic for update vs add
                // If id is 0 or null (though BeanUtils sets int to 0), it's add
                // But wait, if it's an update, the ID will be populated from hidden field.
                // If it's add, ID might be 0.
                // We need to check if we are updating or adding.
                // Usually check if id param exists and is not empty/0.
                
                String idStr = request.getParameter("id");
                if (idStr != null && !idStr.isEmpty() && !idStr.equals("0")) {
                    dao.updateProduct(p);
                } else {
                    dao.addProduct(p);
                }
                response.sendRedirect(request.getContextPath() + "/AdminProductServlet?method=list");
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().write("Error: " + e.getMessage());
            }
        }
    }
}
