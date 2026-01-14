package test;

import model.bean.Product;
import model.dao.ProductDao;
import java.util.List;

public class VerifyProductImage {
    public static void main(String[] args) {
        System.out.println("Verifying Product Images...");
        ProductDao dao = new ProductDao();
        try {
            List<Product> list = dao.ListProduct();
            if (list == null) {
                System.out.println("Error: Product list is null.");
                return;
            }
            if (list.isEmpty()) {
                System.out.println("Warning: Product list is empty.");
                return;
            }
            
            boolean foundImage = false;
            for (Product p : list) {
                System.out.println("Product: " + p.getName() + ", ImageUrl: " + p.getImageUrl());
                if (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) {
                    foundImage = true;
                }
            }
            
            if (foundImage) {
                System.out.println("SUCCESS: Found products with image URLs.");
            } else {
                System.out.println("FAILURE: No image URLs found.");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
