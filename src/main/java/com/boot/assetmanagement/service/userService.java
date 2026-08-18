package com.boot.assetmanagement.service;

import java.util.List;

import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.entity.Employee;

public interface userService {


	Employee findByEmail(String email);

	List<Employee> fetchAll();

	Employee findById(long id);

	Employee updateCompanyAdmin(long id, RegisterRequest request);

	String deleteEmployee(long id);

}
