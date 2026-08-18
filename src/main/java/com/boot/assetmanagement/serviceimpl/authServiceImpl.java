package com.boot.assetmanagement.serviceimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.dto.LoginRequest;
import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.Role;
import com.boot.assetmanagement.exception.companyNotFound;
import com.boot.assetmanagement.exception.duplicateData;
import com.boot.assetmanagement.repository.companyRepo;
import com.boot.assetmanagement.repository.employeeRepo;

import com.boot.assetmanagement.service.authService;
import com.boot.assetmanagement.service.userAuthService;

@Service
public class authServiceImpl implements authService {

    @Autowired
    private employeeRepo repo;

    @Autowired
    private companyRepo companyRepo;
    
    @Autowired
    private AuthenticationManager authManager; 
    
    @Autowired
    private userAuthService userAuth;
    
 
    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(12);

    @Override
    public Employee register(RegisterRequest request) {

        Company company = companyRepo.findByName(request.getCompanyName());
        Employee e=repo.findByEmail(request.getEmail());
        if(e!=null) {
        	throw new duplicateData("user already present");
        }

        if (company == null) {
            throw new companyNotFound("comapany not found");
        }

        String encodedPassword = encoder.encode(request.getPassword());

        Employee employee = new Employee();

        employee.setFullName(request.getFullName());
        employee.setEmail(request.getEmail());
        employee.setPassword(encodedPassword);
        employee.setPhoneNumber(request.getPhoneNumber());
        employee.setDepartment(request.getDepartment());
        employee.setCompany(company);
        employee.setRole(Role.EMPLOYEE);

        return repo.save(employee);
    }

	@Override
	public List<Company> fetchall() {
		return companyRepo.findAll();	
	}

	@Override
	public String login(LoginRequest l) {
		Authentication auth=authManager.authenticate(new UsernamePasswordAuthenticationToken(l.getEmail(), l.getPassword()));
		if(auth.isAuthenticated()) {
			Employee e=repo.findByEmail(l.getEmail());
			return userAuth.generate(e);
		}
		return "fail";
	}




}