import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
    private static List<Product> products = new ArrayList<>();

    static {
        for (int i = 1; i <= 6000; i++) {
            Product p = new Product();
            p.setId(i);
            p.setName("Product " + i);
            p.setDescription("Description for product " + i);
            p.setPrice(10.0 + i);
            products.add(p);
        }
    }

    public List<Product> getAllProducts() {
        return products;
    }

    public Product getProductById(int id) {
        for (Product p : products) {
            if (p.getId() == id) return p;
        }
        return null;
    }
}