package com.boot.assetmanagement.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.Role;

public interface employeeRepo extends JpaRepository<Employee, Integer>{

	Employee findByEmail(String email);

	List<Employee> findByCompanyId(Long id);

	List<Employee> findByRoleEquals(Role string);

}
