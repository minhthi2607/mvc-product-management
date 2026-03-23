package org.example.mvcproductmanagement.service;

import org.example.mvcproductmanagement.model.Product;

import java.util.List;

public interface ProductService {
    List<Product> findAll();

    void save(Product product);

    Product findById(int id);

    void update(int id, Product product);

    void delete(int id);


}
