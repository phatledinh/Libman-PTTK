package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import Model.Document;
import Model.ImportDetail;
import Model.ImportSlip;
import Model.Librarian;
import Model.Supplier;
import Model.User;

public class ImportSlipDAO {

	/*
	 * ===================================================== PUBLIC 1: CREATE IMPORT
	 * SLIP =====================================================
	 */
	public int createImportSlip(ImportSlip slip) {
		Connection con = null;

		try {
			con = DAO.getConnection();
			con.setAutoCommit(false);

			/*
			 * ------------------------ INSERT IMPORT SLIP ------------------------
			 */
			String sqlSlip = """
					    INSERT INTO importslip (supplier_id, librarian_id, importDate, note)
					    VALUES (?, ?, ?, ?)
					""";

			int slipId = -1;

			try (PreparedStatement ps = con.prepareStatement(sqlSlip, Statement.RETURN_GENERATED_KEYS)) {
				ps.setInt(1, slip.getSupplier().getId());
				ps.setInt(2, slip.getLibrarian().getId());
				ps.setTimestamp(3, new Timestamp(slip.getImportDate().getTime()));
				ps.setString(4, slip.getNote());

				ps.executeUpdate();

				ResultSet rs = ps.getGeneratedKeys();
				if (rs.next()) {
					slipId = rs.getInt(1);
				}
			}

			if (slipId == -1) {
				con.rollback();
				return -1;
			}

			/*
			 * ------------------------ INSERT DETAILS + UPDATE STOCK
			 * ------------------------
			 */
			DocumentDAO docDao = new DocumentDAO();

			String sqlDetail = """
					    INSERT INTO importdetail (importSlip_id, document_id, quantity, price, note)
					    VALUES (?, ?, ?, ?, ?)
					""";

			for (ImportDetail d : slip.getImportDetails()) {

				try (PreparedStatement ps = con.prepareStatement(sqlDetail)) {
					ps.setInt(1, slipId);
					ps.setInt(2, d.getDocument().getId());
					ps.setInt(3, d.getQuantity());
					ps.setDouble(4, d.getPrice());
					ps.setString(5, d.getNote());

					if (ps.executeUpdate() == 0) {
						con.rollback();
						return -1;
					}
				}

				if (!docDao.updateStock(d.getDocument().getId(), d.getQuantity(), con)) {
					con.rollback();
					return -1;
				}
			}

			con.commit();
			return slipId;

		} catch (Exception e) {
			try {
				if (con != null) {
					con.rollback();
				}
			} catch (SQLException ex) {
			}
			e.printStackTrace();
			return -1;

		} finally {
			try {
				if (con != null) {
					con.setAutoCommit(true);
				}
				con.close();
			} catch (SQLException e) {
			}
		}
	}

	/*
	 * ===================================================== PUBLIC 2: GET IMPORT
	 * SLIP BY ID =====================================================
	 */
	public ImportSlip getImportSlipById(int id) {

		ImportSlip slip = null;

		String sql = """
				    SELECT isl.*,
				           s.name AS supplier_name, s.address, s.email, s.phone,
				           u.name AS librarian_name
				    FROM importslip isl
				    JOIN supplier s ON isl.supplier_id = s.id
				    JOIN user u ON isl.librarian_id = u.id
				    WHERE isl.id = ?
				""";

		try (Connection con = DAO.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				slip = new ImportSlip();
				slip.setId(rs.getInt("id"));
				slip.setImportDate(rs.getTimestamp("importDate"));
				slip.setNote(rs.getString("note"));

				Supplier s = new Supplier();
				s.setId(rs.getInt("supplier_id"));
				s.setName(rs.getString("supplier_name"));
				s.setAddress(rs.getString("address"));
				s.setEmail(rs.getString("email"));
				s.setPhone(rs.getString("phone"));
				slip.setSupplier(s);

				User u = new User();
				u.setId(rs.getInt("librarian_id"));
				u.setName(rs.getString("librarian_name"));
				slip.setLibrarian(new Librarian(u));
			}

			if (slip == null) {
				return null;
			}

			/*
			 * ------------------------ LOAD IMPORT DETAILS ------------------------
			 */
			List<ImportDetail> list = new ArrayList<>();

			String sqlDetail = """
					    SELECT id.*, d.title, d.author, d.category
					    FROM importdetail id
					    JOIN document d ON id.document_id = d.id
					    WHERE id.importSlip_id = ?
					""";

			try (PreparedStatement ps2 = con.prepareStatement(sqlDetail)) {
				ps2.setInt(1, id);
				ResultSet rs2 = ps2.executeQuery();

				while (rs2.next()) {
					ImportDetail d = new ImportDetail();
					d.setId(rs2.getInt("id"));
					d.setQuantity(rs2.getInt("quantity"));
					d.setPrice(rs2.getDouble("price"));
					d.setNote(rs2.getString("note"));

					Document doc = new Document();
					doc.setId(rs2.getInt("document_id"));
					doc.setTitle(rs2.getString("title"));
					doc.setAuthor(rs2.getString("author"));
					doc.setCategory(rs2.getString("category"));
					d.setDocument(doc);

					list.add(d);
				}
			}

			slip.setImportDetails(list);
			return slip;

		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
}
