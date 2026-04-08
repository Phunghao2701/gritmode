package model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
    private Map<Integer, ProductDTO> cart;

    public Cart() {
    }

    public Cart(Map<Integer, ProductDTO> cart) {
        this.cart = cart;
    }

    public Map<Integer, ProductDTO> getCart() {
        return cart;
    }

    public void add(ProductDTO product, int quantity) {
        if (this.cart == null) {
            this.cart = new HashMap<>();
        }
        if (this.cart.containsKey(product.getId())) {
            int currentQuantity = this.cart.get(product.getId()).getQuantity();
            product.setQuantity(currentQuantity + quantity);
        } else {
            product.setQuantity(quantity);
        }
        this.cart.put(product.getId(), product);
    }

    public void delete(int id) {
        if (this.cart == null) return;
        if (this.cart.containsKey(id)) {
            this.cart.remove(id);
        }
    }
    
    // Tính tổng tiền cho Gritmode
    public double getTotalMoney() {
        double total = 0;
        for (ProductDTO p : cart.values()) {
            total += p.getPrice() * p.getQuantity();
        }
        return total;
    }


}