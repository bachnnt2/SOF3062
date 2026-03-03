package com.example.demo.controller;

import com.example.demo.dao.ProductRepository;
import com.example.demo.dto.ProductDTO;
import com.example.demo.dto.ProductUpdateDTO;
import com.example.demo.entity.Product;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@RestController
@RequestMapping("/api/products")
public class ProductController {

    private final ProductRepository repo;

    public ProductController(ProductRepository repo) {
        this.repo = repo;
    }

    // GET: /api/products
    @GetMapping
    public List<ProductDTO> findAll() {
        return repo.findAllDto();
    }

    @PutMapping("/{id}")
    public ResponseEntity<Product> update(
            @PathVariable Integer id,
            @RequestBody ProductUpdateDTO req
    ) {
        Product product = repo.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Beer not found"));

        if (req.getName() != null) {
            product.setName(req.getName());
        }
        if (req.getPrice() != null) {
            product.setPrice(req.getPrice());
        }
        Product saved = repo.save(product);
        return ResponseEntity.ok(saved);
    }

    @DeleteMapping("/{id}")
    public void delete(@PathVariable Integer id) {
        Product product = repo.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Beer not found"));
        repo.delete(product);
    }
}