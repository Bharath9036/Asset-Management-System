package com.boot.assetmanagement.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.dto.companyRegister;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.service.companyService;
import com.boot.assetmanagement.service.userService;

@RestController
public class adminController {
	@Autowired
	private companyService service;
	
	
	@Autowired
	private userService empService;
	

	
	@PostMapping("/admin/addcompany")
    public String  addCompany(@RequestBody companyRegister c) {
		Company company= service.addCompany(c);
		if(company==null) {
			return "failed to add the company";
		}
		return "Company added successfully";
		
        
    }

	@PostMapping("/admin/addcompanyadmin")
    public String  addcompanyadmin(@RequestBody RegisterRequest request) {
		Employee emp= service.addcompanyadmin(request);
		if(emp==null) {
			return "failed to add the company admin";
		}
		return "Company admin added successfully";
		
        
    }
	@GetMapping("/admin/companies")
	public List<Company> allCompany(){
		List<Company> c= service.allCompany();
		if(c.isEmpty()) {
			System.out.println("no data");
		}
		return c;
	}
	@GetMapping("/admin/company/{id}")
	public Company getCompany(@PathVariable long id) {
		return service.getCompany(id);
		
	}
	@PutMapping("/admin/company/update/{id}")
	public Company updateCompany(@PathVariable long id,@RequestBody companyRegister request) {
		System.out.println(request.getAddress()+" "+request.getName());
		return service.updateCompany( id,request);
		
	}
	
	@DeleteMapping("/admin/company/delete/{id}")
	 public ResponseEntity<String> deleteCompany(@PathVariable long id){
		String result=service.deleteCompany(id);
		if(result.equals("success")) {
			return ResponseEntity.ok(result);
		}
		return ResponseEntity.badRequest().body(result);
		
	}
	@GetMapping("/admin/companyAdmins/all")
	public List<Employee> findAllAdmins(){
		return empService.fetchAll();
	}
	
	@GetMapping("/admin/companyAdmin/{id}")
	public Employee getEmployee(@PathVariable long id) {
		return empService.findById(id);
	}
	
	@PutMapping("/admin/companyAdmin/update/{id}")
	public Employee updateCompanyAdmin(@PathVariable long id, @RequestBody RegisterRequest request) {
		return empService.updateCompanyAdmin(id,request);
		
	}
	@DeleteMapping("/admin/companyAdmin/delete/{id}")
	public ResponseEntity<String> deleteCompanyAdmin(@PathVariable long id){
		String result=empService.deleteEmployee(id);
		if(result.equals("success")) {
			return ResponseEntity.ok(result);
		}
		return ResponseEntity.badRequest().body(result);
		
	}
	

}
