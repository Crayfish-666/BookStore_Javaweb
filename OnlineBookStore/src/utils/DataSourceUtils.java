package utils;

import com.mchange.v2.c3p0.ComboPooledDataSource;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.SQLException;

public class DataSourceUtils {
    private static DataSource ds=new
            ComboPooledDataSource("bookstore");
    public static DataSource getDataSource(){
        return ds;
    }
    public static Connection getConnection() throws SQLException
    {
// TODO Auto-generated method stub
        return ds.getConnection();
    }
    public static void main(String[] args) throws SQLException {
        DatabaseMetaData
                metadata=ds.getConnection().getMetaData();
        System.out.println(metadata.getURL());
    }
}