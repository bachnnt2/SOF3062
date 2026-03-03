package com.example.demo.dao;

import com.example.demo.dto.ProductDTO;
import com.example.demo.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Integer> {
    @Query("""
               SELECT new com.example.demo.dto.ProductDTO (
                   p.id, p.name, p.image, p.price, p.category.id, p.category.name
               )
               FROM Product p
               ORDER BY p.id DESC
            """)
    List<ProductDTO> findAllDto();
}
