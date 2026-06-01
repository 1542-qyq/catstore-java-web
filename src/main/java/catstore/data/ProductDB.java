package catstore.data;

import java.sql.*;
import java.util.*;

import catstore.business.*;

public class ProductDB {

    // This method returns null if a product isn't found.
    public static Product selectProduct(String productCode) {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products WHERE id = ?";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setString(1, productCode);
            rs = ps.executeQuery();
            if (rs.next()) {
                Product p = new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getDouble("originalPrice"),
                    rs.getString("category"),
                    rs.getString("image"),
                    selectProductDetails(rs.getString("id")), // Get product details
                    rs.getString("discountTag"),
                    rs.getBoolean("isFavorited")
                );
                return p;
            } else {
                return null;
            }
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    // This method returns null if a product isn't found.
    public static Product selectProduct(long productID) {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products WHERE id = ?";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setLong(1, productID);
            rs = ps.executeQuery();
            if (rs.next()) {
                Product p = new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getDouble("originalPrice"),
                    rs.getString("category"),
                    rs.getString("image"),
                    selectProductDetails(rs.getString("id")), // Get product details
                    rs.getString("discountTag"),
                    rs.getBoolean("isFavorited")
                );
                return p;
            } else {
                return null;
            }
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    // This method returns all products.
    public static List<Product> selectProducts() {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            rs = ps.executeQuery();
            ArrayList<Product> products = new ArrayList<>();
            while (rs.next()) {
                Product p = new Product(
                    rs.getString("id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getDouble("originalPrice"),
                    rs.getString("category"),
                    rs.getString("image"),
                    selectProductDetails(rs.getString("id")), // Get product details
                    rs.getString("discountTag"),
                    rs.getBoolean("isFavorited")
                );
                products.add(p);
            }
            return products;
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    // Helper method to retrieve product details.
    private static List<Product.Detail> selectProductDetails(String productId) {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM ProductDetails WHERE product_id = ?";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setString(1, productId);
            rs = ps.executeQuery();
            List<Product.Detail> details = new ArrayList<>();
            while (rs.next()) {
                Product.Detail detail = new Product.Detail(rs.getString("icon"), rs.getString("text"));
                details.add(detail);
            }
            return details;
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }
}
