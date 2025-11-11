package Model;

public class Librarian extends User {
    public Librarian() {
        super();
    }

    public Librarian(User user) {
        super(user.getId(), user.getUsername(), user.getPassword(), user.getName(),
              user.getDob(), user.getGender(), user.getEmail(),
              user.getPhone(), user.getAddress(), user.getNote(), user.getRole());
    }
}
