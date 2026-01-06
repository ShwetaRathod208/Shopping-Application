package com.spa.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.spa.dto.Employee;

@Component
public class EmployeeDao {

    @Autowired
    private EntityManagerFactory emf;

    @Autowired
    private EntityManager em;

    @Autowired
    private EntityTransaction et;

    public Employee saveEmployee(Employee employee) {
        et.begin();
        em.persist(employee);
        et.commit();
        return employee;
    }

    public Employee updateEmployee(Employee employee) {
        et.begin();
        em.merge(employee);
        et.commit();
        return employee;
    }

    public Employee fetchEmployeeByPhoneNumber(long phoneNumber) {
        Query query = em.createQuery("select e from Employee e where e.employeePhoneNumber = ?1");
        query.setParameter(1, phoneNumber);
        List<Employee>list=query.getResultList();
		if(list.size()>=1) {
			return list.get(0);
		}
		return null;
    }

    public Employee fetchEmployeeByPhoneNumberAndPassword(long phoneNumber, String password) {
        Query query = em.createQuery("select e from Employee e where e.employeePhoneNumber = ?1 and e.employeePassword = ?2");
        query.setParameter(1, phoneNumber);
        query.setParameter(2, password);
        List<Employee>list=query.getResultList();
		if(list.size()>=1) {
			return list.get(0);
		}
		return null;
    }
}
