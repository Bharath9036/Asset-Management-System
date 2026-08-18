package com.boot.assetmanagement.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.boot.assetmanagement.entity.Company;

public interface companyRepo extends JpaRepository<Company, Integer> {

	Company findByName(String companyName);

}
