package com.spa.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.spa.dto.Product;

@Component
public class ProductDao {

	@Autowired
	private EntityManager entityManager;
	@Autowired
	private EntityTransaction entityTransaction;
	
	public Product saveProduct(Product product) {
		entityTransaction.begin();
		entityManager.persist(product);
		entityTransaction.commit();
		return product;
	}
	
	public List<Product> fetchAllProducts() {
	    return entityManager.createQuery("SELECT p FROM Product p", Product.class).getResultList();
	}

	
	public Product getProductById(int pid) {
		
		return entityManager.find(Product.class, pid);
	}

}
