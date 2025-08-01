package dao;

import models.User;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import org.mindrot.jbcrypt.BCrypt;

public class UserDAO {
	private Connection connection;
	public UserDAO() throws SQLException {
		this.connection=DBConnection.getConnection();
	}
	
	public User getUserById(int id) {
		String sql="SELECT *  FROM users where id=?";
		try(PreparedStatement ps=connection.prepareStatement(sql)){
			ps.setInt(1, id);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				return extractUserFromResultSet(rs);
			}
		}catch(SQLException e) {
				e.printStackTrace();
			}
		
		return null;
		
	}
	
	public User getUserByUsername(String username) {
		String sql="SELECT * FROM users WHERE username=?";
		try(PreparedStatement ps=connection.prepareStatement(sql)){
			ps.setString(1,username);
			ResultSet rs=ps.executeQuery();
		if(rs.next()) {
			return extractUserFromResultSet(rs);
		}
		
		}catch(SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public User getUserByEmail(String email) {
		String sql="SELECT *FROM users WHERE email=?";
		try(PreparedStatement ps=connection.prepareStatement(sql)){
			ps.setString(1, email);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				return extractUserFromResultSet(rs);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

    public boolean registerUser(User user) throws IllegalArgumentException {
        if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        String sql = "INSERT INTO users (username, email, contact, password) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getContact());
            String hashedPassword = DBConnection.hashPassword(user.getPassword());
            ps.setString(4, hashedPassword);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setContact(rs.getString("contact"));
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }



    public void updateUserWithPassword(User user) {
        String sql = "UPDATE users SET username=?, email=?, contact=?, password=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getContact());
            ps.setString(4, DBConnection.hashPassword(user.getPassword()));
            ps.setInt(5, user.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateUserWithoutPassword(User user) {
        String sql = "UPDATE users SET username=?, email=?, contact=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getContact());
            ps.setInt(4, user.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public User validateUser(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        User user = null;
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            rs = ps.executeQuery();
            if (rs.next()) {
                String hashPassword = rs.getString("password");
                if (DBConnection.checkPassword(password, hashPassword)) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setContact(rs.getString("contact"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, ps, rs);
        }
        return user;
    }
    
    
    

    public boolean isUsernameTaken(String username) {
        String sql = "SELECT id FROM users WHERE username = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isEmailTaken(String email) {
        String sql = "SELECT id FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
        
        private User extractUserFromResultSet(ResultSet rs)throws SQLException{
        	User user=new User();
        	user.setId(rs.getInt("id"));
        	user.setUsername(rs.getString("username"));
        	user.setPassword(rs.getString("password"));
        	user.setEmail(rs.getString("email"));
        	user.setContact(rs.getString("contact"));
        	user.setRole(rs.getString("role"));

			return user;
        	
        	
        }
    
} 