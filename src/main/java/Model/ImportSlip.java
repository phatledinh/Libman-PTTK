package Model;

import java.util.Date;
import java.util.List;
import java.util.ArrayList;

public class ImportSlip {
    private int id;
    private Supplier supplier;
    private Librarian librarian;
    private Date importDate;
    private String note;
    private List<ImportDetail> importDetails;

    public ImportSlip() {
        this.importDetails = new ArrayList<>();
    }

	public ImportSlip(int id, Supplier supplier, Librarian librarian, Date importDate, String note,
			List<ImportDetail> importDetails) {
		super();
		this.id = id;
		this.supplier = supplier;
		this.librarian = librarian;
		this.importDate = importDate;
		this.note = note;
		this.importDetails = importDetails;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Supplier getSupplier() {
		return supplier;
	}

	public void setSupplier(Supplier supplier) {
		this.supplier = supplier;
	}

	public Librarian getLibrarian() {
		return librarian;
	}

	public void setLibrarian(Librarian librarian) {
		this.librarian = librarian;
	}

	public Date getImportDate() {
		return importDate;
	}

	public void setImportDate(Date importDate) {
		this.importDate = importDate;
	}

	public String getNote() {
		return note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public List<ImportDetail> getImportDetails() {
		return importDetails;
	}

	public void setImportDetails(List<ImportDetail> importDetails) {
		this.importDetails = importDetails;
	}
}

