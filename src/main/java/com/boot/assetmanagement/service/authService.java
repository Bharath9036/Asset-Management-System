package com.boot.assetmanagement.service;

import java.util.List;

import com.boot.assetmanagement.dto.LoginRequest;
import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;

public interface authService {

	Employee register(RegisterRequest e);

	List<Company> fetchall();

	String login(LoginRequest l);




}
