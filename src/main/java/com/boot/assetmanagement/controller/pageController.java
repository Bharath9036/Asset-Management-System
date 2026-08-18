package com.boot.assetmanagement.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.boot.assetmanagement.dto.AssetRequest;
import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.dto.companyRegister;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.service.assetService;
import com.boot.assetmanagement.service.companyService;

@Controller
public class pageController {
	@Autowired
	private companyService service;
	@Autowired
	private assetService assetservice;
	
	@GetMapping("/")
    public String home() {
        return "home";
    }
	@GetMapping("/loginpage")
    public String loginpage() {
        return "login";
    }
	@GetMapping("/registerpage")
    public String registerpage() {
        return "register";
    }
	@GetMapping("/employee")
    public String employee() {
        return "employee";
    }
	@GetMapping("/admin")
    public String admin() {
        return "admin";
    }
	@GetMapping("/companyAdmin")
    public String companyAdmin() {
        return "companyAdmin";
    }
	@GetMapping("/admin/company")
    public String CompanyForm() {
        return "companyForm";
    }

	@GetMapping("/admin/companyAdmin")
    public String CompanyAdminForm() {
        return "companyAdminForm";
    }
	
	@GetMapping("/companyAdmin/asset")
    public String assetForm() {
        return "assetForm";
    }
	
	@GetMapping("/admin/allcompany")
	public String allcompanies() {
		return "viewCompanies";
	}
	@GetMapping("/admin/updatePage/{id}")
	public String updatePage(@PathVariable long id) {
		return "updatePage";
	}
	@GetMapping("/admin/companyadmins")
	public String companyAdmins() {
		return "viewCompanyAdmins";
	}
	
	@GetMapping("/admin/updatecompanyadmin/{id}")
	public String companyAdminsupdatePage() {
		return "CompanyAdminsUpdate";
	}
	
	
	@GetMapping("/companyAdmin/asset/view")
	public String allAssets() {
		return "viewAssets";
	}
	
	@GetMapping("/companyAdmin/updateasset/{id}")
	public String updateAsset(@PathVariable long id) {
		return "updateAsset";
	}
	
	
	@GetMapping("/employee/viewall")
	public String getMethodName() {
		return "requestAsset";
	}
	@GetMapping("/employee/requestasset/{id}")
	public String requestform() {
		return "requestForm";
	}
	@GetMapping("/employee/view/requested")
	public String requested() {
		return "viewRequested";
	}
	
	
	@GetMapping("/employee/view/myAssets")
	public String viewMyAssets() {
		return "ViewMyAssets";
	}
	@GetMapping("/companyAdmin/request/view")
	public String viewRequests() {
		return "viewRequestsPage";
	}
	@GetMapping("/employee/asset/return/{id}")
	public String reason(@PathVariable long id) {
		return "reasonForReturn";
	}
}
