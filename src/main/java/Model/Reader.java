package Model;

public class Reader extends User {
    private String studentCode;

    public Reader() {
        super();
    }

    public Reader(User user, String studentCode) {
        super(user.getId(), user.getUsername(), user.getPassword(), user.getName(),
              user.getDob(), user.getGender(), user.getEmail(),
              user.getPhone(), user.getAddress(), user.getNote(), user.getRole());
        this.studentCode = studentCode;
    }

    // Getter & Setter
    public String getStudentCode() { return studentCode; }
    public void setStudentCode(String studentCode) { this.studentCode = studentCode; }
}

