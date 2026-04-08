package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class ProductDAO {

    private static final String VIEW = "SELECT id, name, price, image, description, stock FROM Products";
    private static final String DELETE = "DELETE FROM Products WHERE id=?";
    private static final String INSERT = "INSERT INTO Products(name, price, image, description, stock) VALUES(?,?,?,?,?)";
    private static final String UPDATE = "UPDATE Products SET name=?, price=?, image=?, description=?, stock=? WHERE id=?";
    private static final String VIEW_PRODUCT_DT = "SELECT id, name, price, image, description, stock FROM Products WHERE id=?";
    private static final String UPDATE_STOCK = "UPDATE Products SET stock = stock - ? WHERE id = ? AND stock >= ?";

    // Hàm lấy tất cả sản phẩm
    public List<ProductDTO> getAllProducts() throws SQLException, ClassNotFoundException {
        List<ProductDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(VIEW);
                rs = ptm.executeQuery();
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    double price = rs.getDouble("price");
                    
                    // LẤY LINK GỐC VÀ CONVERT NGAY TẠI ĐÂY
                    String rawImage = rs.getString("image");
                    String displayImage = convertDriveLink(rawImage);
                    
                    String description = rs.getString("description");
                    int stock = rs.getInt("stock");
                    list.add(new ProductDTO(id, name, price, displayImage, description, stock));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return list;
    }

    // Hàm lấy sản phẩm theo ID (Dùng cho trang Detail)
    public ProductDTO getProductByID(int id) throws SQLException {
        ProductDTO product = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(VIEW_PRODUCT_DT);
                ptm.setInt(1, id);
                rs = ptm.executeQuery();
                if (rs.next()) {
                    String name = rs.getString("name");
                    double price = rs.getDouble("price");
                    
                    // CONVERT LINK DRIVE CHO TRANG DETAIL
                    String rawImage = rs.getString("image");
                    String displayImage = convertDriveLink(rawImage);
                    
                    String description = rs.getString("description");
                    int stock = rs.getInt("stock");
                    product = new ProductDTO(id, name, price, displayImage, description, stock);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return product;
    }

    public boolean insertProduct(ProductDTO product) throws SQLException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(INSERT);
                ptm.setString(1, product.getName());
                ptm.setDouble(2, product.getPrice());
                ptm.setString(3, product.getImage());
                ptm.setString(4, product.getDescription());
                ptm.setInt(5, product.getStock());
                check = ptm.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    public boolean updateProduct(ProductDTO product) throws SQLException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(UPDATE);
                ptm.setString(1, product.getName());
                ptm.setDouble(2, product.getPrice());
                ptm.setString(3, product.getImage());
                ptm.setString(4, product.getDescription());
                ptm.setInt(5, product.getStock());
                ptm.setInt(6, product.getId());
                check = ptm.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    public boolean deleteProduct(int id) throws SQLException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(DELETE);
                ptm.setInt(1, id);
                check = ptm.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    public boolean updateProductStock(int productID, int quantity) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(UPDATE_STOCK);
                ptm.setInt(1, quantity);
                ptm.setInt(2, productID);
                ptm.setInt(3, quantity);
                check = ptm.executeUpdate() > 0;
            }
        } finally {
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return check;
    }

    // HÀM CHUYỂN ĐỔI LINK DRIVE (BẢN ỔN ĐỊNH NHẤT)
    public String convertDriveLink(String driveLink) {
        if (driveLink != null && driveLink.contains("drive.google.com")) {
            try {
                String fileId = "";
                if (driveLink.contains("/d/")) {
                    fileId = driveLink.split("/d/")[1].split("/")[0];
                } else if (driveLink.contains("id=")) {
                    fileId = driveLink.split("id=")[1].split("&")[0];
                }
                // Định dạng link Google User Content giúp hiển thị trực tiếp 100%
                return "https://lh3.googleusercontent.com/d/" + fileId;
            } catch (Exception e) {
                return driveLink;
            }
        }
        return driveLink;
    }
}