package com.spa.util;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages="com.spa")
public class MyConfig {
	
	@Bean
	public EntityManagerFactory getEMF() {
		return Persistence.createEntityManagerFactory("vikas");
	}
	
	@Bean
	public EntityManager getEM() {
		return getEMF().createEntityManager();
	}
	@Bean
	public EntityTransaction getT() {
		return getEM().getTransaction();
	}
}
