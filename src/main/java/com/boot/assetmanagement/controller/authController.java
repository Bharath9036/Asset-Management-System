package com.boot.assetmanagement.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.boot.assetmanagement.dto.LoginRequest;
import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.service.authService;
import com.boot.assetmanagement.service.userAuthService;
import com.boot.assetmanagement.service.userService;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;


@RestController
public class authController {
	@Autowired
	private authService authService;
	
	@Autowired
	private userAuthService userAuthService;
	
@Autowired
private userService userService;
	
	@PostMapping("/register")
	public Employee register(@RequestBody RegisterRequest e) {
		return authService.register(e);
		
		
	}

	@PostMapping("/login")
	@ResponseBody
	public Map<String, String> login(
	        @RequestBody LoginRequest l,
	        HttpServletResponse response) {

	    String token = authService.login(l);

	    Cookie cookie = new Cookie("jwt", token);
	    cookie.setHttpOnly(true);
	    cookie.setPath("/");
	    cookie.setMaxAge(60 * 60);

	    response.addCookie(cookie);

	    String role = userAuthService.extractRole(token);

	    

	    Map<String, String> result = new HashMap<>();
	    result.put("role", role);

	    return result;
	}
	@GetMapping("/me")
	@ResponseBody
	public Map<String, String> getCurrentUser(Authentication authentication) {

	    String email = authentication.getName();

	    Employee employee = userService.findByEmail(email);

	    Map<String, String> result = new HashMap<>();

	    result.put("name", employee.getFullName());
	    result.put("email", employee.getEmail());
	    result.put("role", employee.getRole().name());

	    return result;
	}
	@PostMapping("/logout")
	public String logout(HttpServletResponse response) {

	    Cookie cookie = new Cookie("jwt", null);
	    cookie.setHttpOnly(true);
	    cookie.setPath("/");
	    cookie.setMaxAge(0);

	    response.addCookie(cookie);

	    return "redirect:/";
	}



}
