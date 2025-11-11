package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Model.Supplier;

public class SupplierDAO {
	private Connection connection;

	public SupplierDAO(Connection connection) {
		this.connection = connection;
	}

	public List<Supplier> searchSuppliers(String keyword) {
		List<Supplier> suppliers = new ArrayList<>();
		String sql = "SELECT * FROM supplier WHERE name LIKE ?";

		try (PreparedStatement ps = connection.prepareStatement(sql)) {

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

		try (PreparedStatement ps = connection.prepareStatement(sql)) {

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

	public boolean addSupplier(Supplier supplier) {
		String sql = "INSERT INTO supplier (name, address, email, phone, note) VALUES (?, ?, ?, ?, ?)";

		try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			stmt.setString(1, supplier.getName());
			stmt.setString(2, supplier.getAddress());
			stmt.setString(3, supplier.getEmail());
			stmt.setString(4, supplier.getPhone());
			stmt.setString(5, supplier.getNote());

			int affectedRows = stmt.executeUpdate();

			if (affectedRows > 0) {
				try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
					if (generatedKeys.next()) {
						supplier.setId(generatedKeys.getInt(1));
					}
				}
				return true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}
}