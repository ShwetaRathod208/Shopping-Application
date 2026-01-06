package com.spa.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spa.dao.CartDao;
import com.spa.dao.CustomerDao;
import com.spa.dao.ProductDao;
import com.spa.dto.Cart;
import com.spa.dto.Customer;
import com.spa.dto.Product;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

	 
	
		@Autowired
        private CustomerDao customerDao;
		
		@Autowired
        private ProductDao productDao;
		
		@Autowired
        private CartDao cartDao;
		
		@Autowired
		private HttpSession session;
		
		@Autowired
		private HttpServletRequest request;
		
		@RequestMapping("/signup")
		public String signupCustomer(@ModelAttribute Customer customer) {
			customerDao.saveCustomer(customer);
			return "sample.jsp";
		}
		
		@RequestMapping("/signin")
		public String signinCustomer(@RequestParam("customer-email") String email,
		                             @RequestParam("customer-password") String password) {
		    Customer customerFromDatabase = customerDao.fetchCustomerByEmailPassword(email, password);
		    if (customerFromDatabase != null) {
		        request.setAttribute("message", "Login Success");

	
		        List<Product> products = productDao.fetchAllProducts();
		        request.setAttribute("products", products);

		        return "homePage.jsp";  
		    } else {
		        request.setAttribute("errormessage", "Login Failure");
		        return "signin.jsp";
		    }
		}

		
		@RequestMapping("/checkEmail")
		public String checkCustomerEmail(@RequestParam("customer-email")String email) {
			Customer customerFromDb=customerDao.fetchCustomerByEmail(email);
			session.setAttribute("object",customerFromDb);
			if(customerFromDb!=null) {
				return "takeNewPassword.jsp";
			}
			return "checkEmail.jsp";
		}
		
		@RequestMapping("/updatePassword")
		public String UpdateCustomerPassword(@RequestParam("customer-password")String password) {
			Customer customerFromDb=(Customer)session.getAttribute("object");
			customerFromDb.setCustomerPassword(password);
			customerDao.updateCustomer(customerFromDb);
			return "signin.jsp";
		}
		
		 @RequestMapping("/customerHome")
		    public String showHome(HttpServletRequest req) {
		        List<Product> products = productDao.fetchAllProducts();
		        req.setAttribute("products", products);
		        return "homePage.jsp";
		    }

		 @RequestMapping("/addToCart")
		    public String addToCart(@RequestParam("pid") int pid, HttpServletRequest req) {
		        Product product = productDao.getProductById(pid);

		        Cart cart = new Cart();
		        cart.setProductId(product.getPid());
		        cart.setProductName(product.getPname());
		        cart.setProductPrice(product.getPprice());
		        cart.setProductBrand(product.getPbrand());
		        cartDao.saveCart(cart);

		        List<Product> products = productDao.fetchAllProducts();
		        req.setAttribute("products", products);
		        req.setAttribute("message", "Product added to cart!");
		        return "homePage.jsp";
		    }
	}



