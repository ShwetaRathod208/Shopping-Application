package com.spa.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import com.spa.dao.ProductDao;
import com.spa.dto.Product;

@Controller
public class ProductController {

	@Autowired
	private ProductDao productDao;
	
	@RequestMapping("/addProduct")
	public String saveProduct(@ModelAttribute Product product) {
		productDao.saveProduct(product);
		return "sample.jsp";
	}
	
}
