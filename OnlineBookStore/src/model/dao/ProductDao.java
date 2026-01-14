package model.dao;

import model.bean.Product;
import org.apache.commons.dbutils.QueryRunner;
import org.apache.commons.dbutils.handlers.BeanListHandler;
import utils.DataSourceUtils;

import java.sql.SQLException;
import java.util.List;

/**
 * 产品数据访问层，用于对product的查询
 */
public class ProductDao {
    
    /**
     * 查询所有产品
     * @return 产品列表
     */
    public List<Product> ListProduct() {
        List<Product> list = null;
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "select id, name, price, isbn, description, img_url as imageUrl from product";
            list = (List<Product>) r.query(sql, new BeanListHandler<Product>(Product.class));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    /**
     * 根据ID查询产品
     * @param id 产品ID
     * @return 产品对象
     */
    public Product getProduct(int id) {
        Product result = null;
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "select id, name, price, isbn, description, img_url as imageUrl from product where id=?";
            result = (Product) r.query(sql, new org.apache.commons.dbutils.handlers.BeanHandler<Product>(Product.class), id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    /**
     * 添加产品
     * @param product 产品对象
     */
    public void addProduct(Product product) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "insert into product(name, price, isbn, description, img_url) values(?, ?, ?, ?, ?)";
            r.update(sql, product.getName(), product.getPrice(), product.getIsbn(), product.getDescription(), product.getImageUrl());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * 更新产品信息
     * @param product 产品对象
     */
    public void updateProduct(Product product) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "update product set name=?, price=?, isbn=?, description=?, img_url=? where id=?";
            r.update(sql, product.getName(), product.getPrice(), product.getIsbn(), product.getDescription(), product.getImageUrl(), product.getId());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * 删除产品
     * @param id 产品ID
     */
    public void deleteProduct(int id) {
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "delete from product where id=?";
            r.update(sql, id);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * 关键字搜索产品（按书名、ISBN、简介进行模糊匹配）
     * @param keyword 关键字
     * @return 匹配的产品列表
     */
    public List<Product> searchProducts(String keyword) {
        List<Product> list = null;
        if (keyword == null || keyword.trim().isEmpty()) {
            return ListProduct();
        }
        try {
            QueryRunner r = new QueryRunner(DataSourceUtils.getDataSource());
            String sql = "select id, name, price, isbn, description, img_url as imageUrl " +
                         "from product " +
                         "where name like ? or isbn like ? or description like ?";
            String like = "%" + keyword.trim() + "%";
            list = (List<Product>) r.query(sql, new BeanListHandler<Product>(Product.class),
                    like, like, like);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
