package org.example.mvcproductmanagement.service;

import org.example.mvcproductmanagement.model.Product;

import java.util.*;

public class ProductServiceImpl implements ProductService {
    private static Map<Integer, Product> products;

    static {
        products = new HashMap<>();
        products.put(1, new Product(1, "San pham 1", "mo ta 1", 100000));
        products.put(2, new Product(2, "San pham 2", "mo ta 2", 100000));
        products.put(3, new Product(3, "San pham 3", "mo ta 3", 100000));
        products.put(4, new Product(4, "San pham 4", "mo ta 4", 110000));
        products.put(5, new Product(5, "San pham 5", "mo ta 5", 120000));
        products.put(6, new Product(6, "San pham 6 ", "mo ta 6", 130000));
    }

    @Override
    public List<Product> findAll() {
        return new ArrayList<>(products.values());
    }

    @Override
    public void save(Product product) {
        products.put(product.getId(), product);
    }

    @Override
    public Product findById(int id) {
        return products.get(id);
    }

    @Override
    public void update(int id, Product product) {
        products.put(id, product);
    }

    @Override
    public void delete(int id) {
        products.remove(id);
    }
}
