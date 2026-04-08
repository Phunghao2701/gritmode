package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * @author LENOVO
 * Updated for Docker Ubuntu Server
 */
public class DBUtils {
    // Tên Database bạn đã tạo trên Server
//    private static final String DB_NAME = "GritmodeDB";
//    // User mặc định của SQL Server Docker
//    private static final String DB_USER_NAME = "sa";
//    // Mật khẩu bạn đã đặt trong lệnh docker run
//    private static final String DB_PASSWORD = "Gritmode@123";
//
//    public static Connection getConnection() throws ClassNotFoundException, SQLException {
//        Connection conn = null;
//        // Load Driver SQL Server
//        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
//        
//        /**
//         * Giải thích URL:
//         * 1. 192.168.1.17: IP của con PC cũ (Server).
//         * 2. encrypt=true: Bắt buộc mã hóa kết nối cho các bản SQL mới.
//         * 3. trustServerCertificate=true: Tin tưởng chứng chỉ tự tạo của Docker.
//         */
//        String url = "jdbc:sqlserver://sqlserver:1433;"
//                + "databaseName=" + DB_NAME + ";"
//                + "encrypt=true;"
//                + "trustServerCertificate=true;";
//        
//        conn = DriverManager.getConnection(url, DB_USER_NAME, DB_PASSWORD);
//        return conn;
//    }
    private static final String DB_NAME = "GritmodeDB";
    private static final String DB_USER_NAME = "sa";
    private static final String DB_PASSWORD = "12345";

    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Connection conn = null;
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String url = "jdbc:sqlserver://localhost:1433;databaseName=" + DB_NAME;
        conn = DriverManager.getConnection(url, DB_USER_NAME, DB_PASSWORD);
        return conn;
    }
}