package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.Document;

public class DocumentDAO {

	public List<Document> searchDocuments(String keyword) {
		List<Document> documents = new ArrayList<>();

		String sql = "SELECT * FROM document WHERE title LIKE ? OR author LIKE ? OR category LIKE ?";

		System.out.println("Searching documents - Keyword: " + keyword);

		try (Connection connection = DAO.getConnection(); PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, "%" + keyword + "%");
			ps.setString(2, "%" + keyword + "%");
			ps.setString(3, "%" + keyword + "%");

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Document doc = new Document();
				doc.setId(rs.getInt("id"));
				doc.setTitle(rs.getString("title"));
				doc.setAuthor(rs.getString("author"));
				doc.setCategory(rs.getString("category"));
				doc.setPublisher(rs.getString("publisher"));
				doc.setPublishYear(rs.getDate("publishYear"));
				doc.setStock(rs.getInt("stock"));
				doc.setDescription(rs.getString("description"));
				documents.add(doc);
			}

			System.out.println("Found " + documents.size() + " documents");

		} catch (SQLException e) {
			e.printStackTrace();
			System.err.println("SQL Error: " + e.getMessage());
		}
		return documents;
	}

	public Document getDocumentById(int id) {
		Document document = null;
		String sql = "SELECT * FROM document WHERE id = ?";

		try (Connection connection = DAO.getConnection(); PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				document = new Document();
				document.setId(rs.getInt("id"));
				document.setTitle(rs.getString("title"));
				document.setAuthor(rs.getString("author"));
				document.setCategory(rs.getString("category"));
				document.setPublisher(rs.getString("publisher"));
				document.setPublishYear(rs.getDate("publishYear"));
				document.setStock(rs.getInt("stock"));
				document.setDescription(rs.getString("description"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return document;
	}

	public void updateStock(int documentId, int additionalStock) {
		String sql = "UPDATE document SET stock = stock + ? WHERE id = ?";

		try (Connection connection = DAO.getConnection(); PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setInt(1, additionalStock);
			ps.setInt(2, documentId);
			ps.executeUpdate();

			System.out.println("Updated stock for document " + documentId + " by +" + additionalStock);
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Lỗi khi cập nhật tồn kho", e);
		}
	}

	public boolean updateStock(int documentId, int quantity, Connection connection) throws SQLException {
		String sql = "UPDATE document SET stock = stock + ? WHERE id = ?";

		try (PreparedStatement ps = connection.prepareStatement(sql)) {
			ps.setInt(1, quantity);
			ps.setInt(2, documentId);
			int affectedRows = ps.executeUpdate();
			return affectedRows > 0;
		}
	}
}