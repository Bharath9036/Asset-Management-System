package com.boot.assetmanagement.service;

import java.util.List;

import com.boot.assetmanagement.dto.RegisterRequest;
import com.boot.assetmanagement.dto.companyRegister;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;

public interface companyService {

	Company addCompany(companyRegister c);

	Employee addcompanyadmin(RegisterRequest request);

	List<Company> allCompany();

	Company getCompany(long id);

	Company updateCompany(long id, companyRegister request);

	String deleteCompany(long id);

}
