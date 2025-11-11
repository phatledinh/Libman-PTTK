package Model;

public class ImportDetail {
    private int id;   
    private Document document;
    private int quantity;
    private double price;
    private String note;

    public ImportDetail() {}

	public ImportDetail(int id, Document document, int quantity, double price, String note) {
		super();
		this.id = id;
		this.document = document;
		this.quantity = quantity;
		this.price = price;
		this.note = note;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Document getDocument() {
		return document;
	}

	public void setDocument(Document document) {
		this.document = document;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getNote() {
		return note;
	}

	public void setNote(String note) {
		this.note = note;
	}


}

