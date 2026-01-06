package com.spa.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.spa.dto.Customer;

@Component
public class CustomerDao {

	@Autowired
	private EntityManagerFactory entityManagerFactory;
	
	@Autowired
	private EntityManager entityManager;
	
	@Autowired
	private EntityTransaction entityTransaction;
	
	public Customer saveCustomer(Customer customer) {
		entityTransaction.begin();
		entityManager.persist(customer);
		entityTransaction.commit();
		return customer;
		
	}
	
	public Customer updateCustomer(Customer customer) {
		entityTransaction.begin();
		entityManager.merge(customer);
		entityTransaction.commit();
		return customer;
	}
	
	public Customer fetchCustomerByEmailPassword(String email,String password) {
		Query query = entityManager.createQuery("select c from Customer c where c.customerEmail = ?1 and c.customerPassword = ?2");
		query.setParameter(1, email);
		query.setParameter(2, password);
		
		List<Customer>list=query.getResultList();
		if(list.size()>=1) {
			return list.get(0);
		}
		return null;
	}
	
	public Customer fetchCustomerByEmail(String email) {
		Query query = entityManager.createQuery("select c from Customer c where c.customerEmail = ?1");
		query.setParameter(1, email);
		List<Customer>list=query.getResultList();
		if(list.size()>=1) {
			return list.get(0);
		}
		return null;
	}

}
