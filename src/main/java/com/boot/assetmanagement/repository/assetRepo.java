package com.boot.assetmanagement.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.enums.AssetStatus;

public interface assetRepo extends JpaRepository<Asset, Integer>{

	List<Asset> findByCompany(Company c);

	List<Asset> findByStatusEqualsAndCompanyEquals(AssetStatus available, Company company);

}
