package com.spa.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spa.dao.EmployeeDao;
import com.spa.dto.Employee;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeDao employeeDao;

    @Autowired
    private HttpSession session;

    @Autowired
    private HttpServletRequest request;

    @RequestMapping("/registerEmployee")
    public String registerEmployee(@ModelAttribute Employee employee) {
        employeeDao.saveEmployee(employee);
        return "login.jsp";
    }
    @RequestMapping("/Login")
	public String loginEmployee(@RequestParam("employee-phoneNumber")long phoneNumber,@RequestParam("employee-password")String password) {
		Employee employeeFromDatabase=employeeDao.fetchEmployeeByPhoneNumberAndPassword(phoneNumber, password);
		if(employeeFromDatabase!=null) {
			request.setAttribute("message", "Login Success");
			return "employeeHomePage.jsp";
		}
		else {
			request.setAttribute("errormessage", "Invalid username or password ");
			return "register.jsp";
		}
	}
    
    @RequestMapping("/checkPhoneNumber")
    public String checkPhoneNumber(@RequestParam("employee-phoneNumber") long phoneNumber) {
        Employee employeeFromDb = employeeDao.fetchEmployeeByPhoneNumber(phoneNumber);
        session.setAttribute("emp", employeeFromDb);
        if (employeeFromDb != null) {
            return "confirmPhoneNumber.jsp";
        } else {
            request.setAttribute("error", "Phone number not found");
            return "takePhoneNumber.jsp";
        }
    }

    
    @RequestMapping("/updateEmpPassword")
    public String updateEmployeePassword(@RequestParam("employee-password")String password) {
        Employee employeeFromDb  = (Employee) session.getAttribute("emp");
        employeeFromDb.setEmployeePassword(password);
        request.setAttribute("updatedPassword","Password Updated Successfully");
        employeeDao.updateEmployee(employeeFromDb);
		return "login.jsp";
    }
}
