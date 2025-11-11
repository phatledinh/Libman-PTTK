package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.Supplier;

public class SupplierDAO {
	public List<Supplier> searchSuppliers(String keyword) {
		List<Supplier> suppliers = new ArrayList<>();
		String sql = "SELECT * FROM supplier WHERE name LIKE ?";

		try (Connection connection = DAO.getConnection(); PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, "%" + keyword + "%");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Supplier supplier = new Supplier();
				supplier.setId(rs.getInt("id"));
				supplier.setName(rs.getString("name"));
				supplier.setAddress(rs.getString("address"));
				supplier.setEmail(rs.getString("email"));
				supplier.setPhone(rs.getString("phone"));
				supplier.setNote(rs.getString("note"));
				suppliers.add(supplier);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return suppliers;
	}

	public Supplier getSupplierById(int id) {
		Supplier supplier = null;
		String sql = "SELECT * FROM supplier WHERE id = ?";

		try (Connection connection = DAO.getConnection(); PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				supplier = new Supplier();
				supplier.setId(rs.getInt("id"));
				supplier.setName(rs.getString("name"));
				supplier.setAddress(rs.getString("address"));
				supplier.setEmail(rs.getString("email"));
				supplier.setPhone(rs.getString("phone"));
				supplier.setNote(rs.getString("note"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return supplier;
	}
}