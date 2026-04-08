package model;

import java.io.Serializable;

public class ProductDTO implements Serializable {

    private int id;
    private String name;
    private double price;
    private String image;
    private String description;
    private int stock;     // Số lượng trong kho (Database)
    private int quantity;  // Số lượng khách mua (Cart)

    public ProductDTO() {
    }

    // Constructor dùng để lấy dữ liệu từ Database (trang Shop/Admin)
    public ProductDTO(int id, String name, double price, String image, String description, int stock) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.image = image;
        this.description = description;
        this.stock = stock;
    }

    // Constructor đầy đủ (dùng khi xử lý Giỏ hàng)
    public ProductDTO(int id, String name, double price, String image, String description, int stock, int quantity) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.image = image;
        this.description = description;
        this.stock = stock;
        this.quantity = quantity;
    }

    // --- GETTER & SETTER ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}