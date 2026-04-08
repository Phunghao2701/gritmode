package model;

import java.io.Serializable;

public class OrderDTO implements Serializable {
    private int id;
    private String name;
    private String address;
    private String phone;
    private double total;
    private String date;
    private int status; // 1: Chờ xử lý, 2: Đã giao, 0: Hủy

    public OrderDTO() {
    }

    // Constructor đầy đủ để dùng trong OrderDAO.getAllOrders()
    public OrderDTO(int id, String name, String address, String phone, double total, String date, int status) {
        this.id = id;
        this.name = name;
        this.address = address;
        this.phone = phone;
        this.total = total;
        this.date = date;
        this.status = status;
    }

    // --- GETTER & SETTER ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
}