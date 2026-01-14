package controller;

import model.bean.Product;
import model.dao.ProductDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * 产品列表Servlet，虚拟路径是ListServlet
 */
public class ProductListServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置请求和响应编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // 搜索关键字，支持 keyword 或 textfield 参数
        String keyword = request.getParameter("keyword");
        if (keyword == null || keyword.trim().isEmpty()) {
            keyword = request.getParameter("textfield");
        }
        
        // 通过ProductDao查询产品（若有关键字则搜索）
        List<Product> list = null;
        ProductDao pDao = new ProductDao();
        if (keyword != null && !keyword.trim().isEmpty()) {
            list = pDao.searchProducts(keyword.trim());
            request.setAttribute("keyword", keyword.trim());
        } else {
            list = pDao.ListProduct();
        }
        
        // 设置属性并跳转到产品页面
        request.setAttribute("products", list);
        request.getRequestDispatcher("/client/listProduct.jsp").forward(request, response);
    }
}

