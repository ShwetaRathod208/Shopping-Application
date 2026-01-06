package com.spa.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.spa.dto.Cart;

@Component
public class CartDao {

    @Autowired
    private EntityManager em;

    public void saveCart(Cart cart) {
        EntityTransaction et = em.getTransaction();
        et.begin();
        em.persist(cart);
        et.commit();
    }
}
