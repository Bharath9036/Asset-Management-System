package com.boot.assetmanagement.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.AssignmentStatus;

public interface AssetAssignmentRepo extends JpaRepository<AssetAssignment, Integer> {

	List<AssetAssignment> findByEmployee(Employee emp);

	List<AssetAssignment> findByCompanyAndStatus(Company company, AssignmentStatus requested);

	List<AssetAssignment> findByAsset(Optional<Asset> asset);
	

}
