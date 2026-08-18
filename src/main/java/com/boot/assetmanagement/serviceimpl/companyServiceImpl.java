package com.boot.assetmanagement.serviceimpl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.dto.companyRegister;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.Role;
import com.boot.assetmanagement.repository.companyRepo;
import com.boot.assetmanagement.repository.employeeRepo;
import com.boot.assetmanagement.service.companyService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@Service
public class companyServiceImpl implements companyService{
	@Autowired
	private companyRepo repo;

	@Autowired
    private employeeRepo emprepo;
	
	
	private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(12);
	@Override
	public Company addCompany(companyRegister c) {
		Company company=new Company();
		company.setName(c.getName());
		company.setAddress(c.getAddress());
		return repo.save(company);
	}

	@Override
	public Employee addcompanyadmin(RegisterRequest request) {
		Company company = repo.findByName(request.getCompanyName());

        if (company == null) {
            return null;
        }

        String encodedPassword = encoder.encode(request.getPassword());

        Employee employee = new Employee();

        employee.setFullName(request.getFullName());
        employee.setEmail(request.getEmail());
        employee.setPassword(encodedPassword);
        employee.setPhoneNumber(request.getPhoneNumber());
        employee.setDepartment(request.getDepartment());
        employee.setCompany(company);
        employee.setRole(Role.COMPANY_ADMIN);

        return emprepo.save(employee);
	}

	@Override
	public List<Company> allCompany() {
		return repo.findAll();
	}

	@Override
	public Company getCompany(long id) {
		Optional<Company> c= repo.findById((int) id);
		if(c.isEmpty())return null;
		return c.get();
	}

	@Override
	public Company updateCompany(long id, companyRegister request) {
		Optional<Company> c= repo.findById((int) id);
		if(c.isEmpty())return null;
		Company company= c.get();
		company.setAddress(request.getAddress());
		company.setName(request.getName());
		return repo.save(company);
	}

	@Override
	public String deleteCompany(long id) {
		List<Employee> emp=emprepo.findByCompanyId(id);
		
		if(emp.isEmpty()) {
			Optional<Company> c=repo.findById((int)id);
			repo.delete(c.get());
			return "success";
		}
		return "fail";
	}

}
