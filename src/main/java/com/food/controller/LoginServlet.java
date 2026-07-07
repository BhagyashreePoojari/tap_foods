package com.food.controller;


import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.food.DAO.UserDAO;
import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request,
	        HttpServletResponse response)
	        throws IOException, ServletException {

	    String email = request.getParameter("email");
	    String password = request.getParameter("password");

	    System.out.println("Email : " + email);
	    System.out.println("Password : " + password);

	    UserDAO userDAO = new UserDAOImpl();
	    User user = userDAO.validateUser(email, password);

	    if(user != null){

	        System.out.println("LOGIN SUCCESS");
	        System.out.println("User Name : " + user.getName());

	        HttpSession session = request.getSession();

	        session.setAttribute("user", user);
	        System.out.println("===== LOGIN SUCCESS =====");
	        System.out.println("Session ID = " + session.getId());
	        System.out.println("User = " + session.getAttribute("user"));

	        System.out.println("Session User : " + session.getAttribute("user"));

	        response.sendRedirect(request.getContextPath()+"/restaurant");

	    }else{

	        System.out.println("LOGIN FAILED");

	        response.sendRedirect("login.jsp");
	    }
	}
}
