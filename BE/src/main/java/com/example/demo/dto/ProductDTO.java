package com.example.demo.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.math.BigDecimal;

@Data
@AllArgsConstructor
public class ProductDTO {
    private Integer id;
    private String name;
    private String image;
    private BigDecimal price;
    private String categoryId;

    // nếu muốn hiện tên category cho đẹp thì mở dòng này + map ở controller
    private String categoryName;
}