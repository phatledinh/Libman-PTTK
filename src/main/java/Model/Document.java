package Model;

import java.sql.Date;

public class Document {
	private int id;
	private String title;
	private String category;
	private String publisher;
	private Date publishYear;
	private String author;
	private int stock;
	private String description;

	public Document() {
	}

	public Document(int id, String title, String category, String publisher, Date publishYear, String author, int stock,
			String description) {
		this.id = id;
		this.title = title;
		this.category = category;
		this.publisher = publisher;
		this.publishYear = publishYear;
		this.author = author;
		this.stock = stock;
		this.description = description;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getPublisher() {
		return publisher;
	}

	public void setPublisher(String publisher) {
		this.publisher = publisher;
	}

	public Date getPublishYear() {
		return publishYear;
	}

	public void setPublishYear(Date publishYear) {
		this.publishYear = publishYear;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

}
