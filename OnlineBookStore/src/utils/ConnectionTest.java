package utils;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * 数据库连接测试类
 */
public class ConnectionTest {
    public static void main(String[] args) {
        System.out.println("开始测试数据库连接...");
        try {
            Connection conn = DataSourceUtils.getConnection();
            if (conn != null) {
                System.out.println("✓ 数据库连接成功！");
                System.out.println("数据库URL: " + conn.getMetaData().getURL());
                System.out.println("数据库用户名: " + conn.getMetaData().getUserName());
                
                // 测试查询
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM user");
                if (rs.next()) {
                    System.out.println("✓ 查询成功！user表中有 " + rs.getInt("count") + " 条记录");
                }
                rs.close();
                stmt.close();
                conn.close();
                System.out.println("✓ 所有测试通过！");
            } else {
                System.out.println("✗ 数据库连接失败：连接对象为null");
            }
        } catch (SQLException e) {
            System.out.println("✗ 数据库连接失败：");
            System.out.println("错误代码: " + e.getErrorCode());
            System.out.println("SQL状态: " + e.getSQLState());
            System.out.println("错误信息: " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("✗ 发生异常：");
            e.printStackTrace();
        }
    }
}

