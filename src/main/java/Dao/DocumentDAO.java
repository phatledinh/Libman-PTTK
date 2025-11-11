package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Model.Document;

public class DocumentDAO {
	private Connection connection;

	public DocumentDAO(Connection connection) {
		this.connection = connection;
	}

	public List<Document> searchDocuments(String keyword) {
		List<Document> documents = new ArrayList<>();

		String sql = "SELECT * FROM document WHERE title LIKE ?";

		try (PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, "%" + keyword + "%");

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

		} catch (SQLException e) {
			e.printStackTrace();
			System.err.println("SQL Error: " + e.getMessage());
		}
		return documents;
	}

	public Document getDocumentById(int id) {
		Document document = null;
		String sql = "SELECT * FROM document WHERE id = ?";

		try (PreparedStatement ps = connection.prepareStatement(sql)) {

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

	public boolean addDocument(Document document) {
		String sql = "INSERT INTO document (title, category, publisher, publishYear, author, stock, description) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

		try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			stmt.setString(1, document.getTitle());
			stmt.setString(2, document.getCategory());
			stmt.setString(3, document.getPublisher());
			stmt.setDate(4, document.getPublishYear());
			stmt.setString(5, document.getAuthor());
			stmt.setInt(6, document.getStock());
			stmt.setString(7, document.getDescription());

			int affectedRows = stmt.executeUpdate();

			if (affectedRows > 0) {
				try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
					if (generatedKeys.next()) {
						document.setId(generatedKeys.getInt(1));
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