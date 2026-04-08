package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    private static final String ID_INSERT = "INSERT INTO Orders(customerName, address, phone, totalPrice) VALUES(?,?,?,?)";
    private static final String DETAIL_INSERT = "INSERT INTO OrderDetails(orderID, productID, quantity, price) VALUES(?,?,?,?)";
    private static final String GET_ALL_ORDER = "SELECT orderID, customerName, address, phone, totalPrice, orderDate, status FROM Orders ORDER BY orderDate DESC";
    private static final String UPDATE_STATUS = "UPDATE Orders SET status = ? WHERE orderID = ?";
    private static final String DETAIL_BY_ORDER_ID = "SELECT productID, quantity FROM OrderDetails WHERE orderID = ?";
    private static final String ORDER_DETAIL_LIST = "SELECT p.name, p.image, d.price, d.quantity "
            + "FROM OrderDetails d JOIN Products p ON d.productID = p.id "
            + "WHERE d.orderID = ?";

    public int createOrder(String name, String address, String phone, double total) throws SQLException, ClassNotFoundException {
        int orderID = -1;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = utils.DBUtils.getConnection();
            ptm = conn.prepareStatement(ID_INSERT, Statement.RETURN_GENERATED_KEYS);
            ptm.setString(1, name);
            ptm.setString(2, address);
            ptm.setString(3, phone);
            ptm.setDouble(4, total);
            ptm.executeUpdate();

            rs = ptm.getGeneratedKeys();
            if (rs.next()) {
                orderID = rs.getInt(1);
            }
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return orderID;
    }

    public boolean createOrderDetail(int orderID, ProductDTO product) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = utils.DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(DETAIL_INSERT);
                ptm.setInt(1, orderID);
                ptm.setInt(2, product.getId());
                ptm.setInt(3, product.getQuantity());
                ptm.setDouble(4, product.getPrice());
                check = ptm.executeUpdate() > 0;
            }
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    public List<OrderDTO> getAllOrders() throws SQLException, ClassNotFoundException {
        List<OrderDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = utils.DBUtils.getConnection();
            ptm = conn.prepareStatement(GET_ALL_ORDER);
            rs = ptm.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("orderID");
                String name = rs.getString("customerName");
                String addr = rs.getString("address");
                String phone = rs.getString("phone");
                double total = rs.getDouble("totalPrice");
                String date = rs.getString("orderDate");
                int status = rs.getInt("status");
                list.add(new OrderDTO(id, name, addr, phone, total, date, status));
            }
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return list;
    }

    public boolean updateStatus(int orderID, int status) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = utils.DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(UPDATE_STATUS);
                ptm.setInt(1, status);
                ptm.setInt(2, orderID);
                check = ptm.executeUpdate() > 0;
            }
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    public List<ProductDTO> getDetailByOrderID(int orderID) throws SQLException, ClassNotFoundException {
        List<ProductDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = utils.DBUtils.getConnection();
            ptm = conn.prepareStatement(DETAIL_BY_ORDER_ID);
            ptm.setInt(1, orderID);
            rs = ptm.executeQuery();
            while (rs.next()) {
                list.add(new ProductDTO(rs.getInt("productID"), "", 0, "", "", 0, rs.getInt("quantity")));
            }
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return list;
    }

    public List<ProductDTO> getOrderDetailList(int orderID) throws SQLException, ClassNotFoundException {
        List<ProductDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        ProductDAO pDao = new ProductDAO(); // Cần cái này để dùng hàm convert
        try {
            conn = utils.DBUtils.getConnection();
            ptm = conn.prepareStatement(ORDER_DETAIL_LIST);
            ptm.setInt(1, orderID);
            rs = ptm.executeQuery();
            while (rs.next()) {
                String name = rs.getString("name");
                
                // LẤY LINK DRIVE GỐC TỪ DB VÀ BIẾN NÓ THÀNH LINK ẢNH HIỂN THỊ ĐƯỢC
                String rawImage = rs.getString("image");
                String displayImage = pDao.convertDriveLink(rawImage);
                
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                
                list.add(new ProductDTO(0, name, price, displayImage, "", 0, quantity));
            }
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return list;
    }
}