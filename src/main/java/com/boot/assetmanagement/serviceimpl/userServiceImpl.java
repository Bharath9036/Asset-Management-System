package com.boot.assetmanagement.serviceimpl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.Role;
import com.boot.assetmanagement.repository.companyRepo;
import com.boot.assetmanagement.repository.employeeRepo;
import com.boot.assetmanagement.service.userService;

@Service
public class userServiceImpl implements userService {
	
	@Autowired
	private employeeRepo repo;
	@Autowired
	private companyRepo companyRepo;

	@Override
	public Employee findByEmail(String email) {
		return  repo.findByEmail(email);
	}

	@Override
	public List<Employee> fetchAll() {
		List<Employee> employees=repo.findByRoleEquals(Role.COMPANY_ADMIN);
		return employees;
	}

	@Override
	public Employee findById(long id) {
		Optional<Employee> emp= repo.findById((int) id);
		if(emp.isEmpty())return null;
		return emp.get();
	}

	@Override
	public Employee updateCompanyAdmin(long id, RegisterRequest request) {
		Optional<Employee> emp= repo.findById((int) id);
		if(emp.isEmpty())return null;
		Employee employee=emp.get();
		Company company=companyRepo.findByName(request.getCompanyName());
		if(company==null)return null;
		
		employee.setFullName(request.getFullName());
		employee.setEmail(request.getEmail());
		employee.setDepartment(request.getDepartment());
		employee.setPhoneNumber(request.getPhoneNumber());
		employee.setCompany(company);	
		return repo.save(employee);
	}

	@Override
	public String deleteEmployee(long id) {
		Optional<Employee> emp= repo.findById((int) id);
		if(emp.isEmpty())return "fail";
		Employee employee=emp.get();
		repo.delete(employee);
		return "success";
	}

}
