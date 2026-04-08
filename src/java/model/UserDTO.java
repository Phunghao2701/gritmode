package model;

import java.io.Serializable;

public class UserDTO implements Serializable {
    private String username;
    private String password;
    private String fullName;
    private String roleID;

    public UserDTO() {
    }

    public UserDTO(String username, String password, String fullName, String roleID) {
        this.username = username;
        this.password = password;
        this.fullName = fullName;
        this.roleID = roleID;
    }

    // Getter và Setter (Hào nhớ tạo đủ nhé)
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getRoleID() { return roleID; }
    public void setRoleID(String roleID) { this.roleID = roleID; }
}