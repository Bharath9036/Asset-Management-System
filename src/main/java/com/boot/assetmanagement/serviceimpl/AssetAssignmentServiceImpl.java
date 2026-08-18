package com.boot.assetmanagement.serviceimpl;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.dto.AssetAssignmentRequest;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.AssetStatus;
import com.boot.assetmanagement.enums.AssignmentStatus;
import com.boot.assetmanagement.repository.AssetAssignmentRepo;
import com.boot.assetmanagement.repository.assetRepo;
import com.boot.assetmanagement.repository.employeeRepo;
import com.boot.assetmanagement.service.AssetAssignmentService;

@Service
public class AssetAssignmentServiceImpl implements AssetAssignmentService {
	
	@Autowired
	private employeeRepo empRepo;
	@Autowired
	private assetRepo assetRepo;
	@Autowired
	private AssetAssignmentRepo repo;
	@Override
	public String requestAsset(AssetAssignmentRequest request, long id, String email) {
		AssetAssignment assetRequest=new AssetAssignment();
		Employee emp=empRepo.findByEmail(email);
		Optional<Asset> assets=assetRepo.findById((int)id);
		Asset asset=assets.get();
		assetRequest.setAsset(asset);
		assetRequest.setEmployee(emp);
		assetRequest.setCompany(emp.getCompany());
		assetRequest.setReason(request.getReason());
		assetRequest.setStatus(AssignmentStatus.REQUESTED);
		assetRequest.setRequestedAt(LocalDateTime.now());
		
		AssetAssignment requested=repo.save(assetRequest);
		if(requested==null)return "fail";
		
		return "success";
	}
	@Override
	public List<AssetAssignment> allRequests(String email) {
		Employee emp=empRepo.findByEmail(email);
		return repo.findByEmployee(emp);
	}
	@Override
	public List<AssetAssignment> viewMyAssets(String email) {
		Employee emp=empRepo.findByEmail(email);
		List<AssetAssignment> all=repo.findByEmployee(emp);
		List<AssetAssignment> ans=new ArrayList<AssetAssignment>();
		for(AssetAssignment s:all) {
			if(s.getStatus().equals(AssignmentStatus.ACTIVE)) {
				ans.add(s);
			}
		}
		return ans;
	}
	@Override
	public List<AssetAssignment> viewAllRequests(String email) {
		Employee emp=empRepo.findByEmail(email);
		List<AssetAssignment> assetsRequests=repo.findByCompanyAndStatus(emp.getCompany(),AssignmentStatus.REQUESTED);
		return assetsRequests;
	}
	@Override
	public String aproveRequest(long id) {
		Optional<AssetAssignment> object=repo.findById((int)id);
		AssetAssignment asset=object.get();
		asset.setStatus(AssignmentStatus.ACTIVE);
		asset.setAssignedAt(LocalDateTime.now());
		Asset a=asset.getAsset();
		a.setStatus(AssetStatus.ASSIGNED);
		AssetAssignment obj=repo.save(asset);
		assetRepo.save(a);
		if(obj!=null)return "success";
		return "error";
	}
	@Override
	public String rejectRequest(long id) {
		Optional<AssetAssignment> object=repo.findById((int)id);
		AssetAssignment asset=object.get();
		asset.setStatus(AssignmentStatus.REJECTED);
		AssetAssignment obj=repo.save(asset);
		if(obj!=null)return "success";
		return "error";
	}
	@Override
	public String returnAsset(long id,AssetAssignmentRequest request) {
		Optional<AssetAssignment> object=repo.findById((int)id);
		AssetAssignment asset=object.get();
		asset.setStatus(AssignmentStatus.RETURNED);
		asset.setReason(request.getReason());
		Asset a=asset.getAsset();
		a.setStatus(AssetStatus.AVAILABLE);
		asset.setReturnedAt(LocalDateTime.now());
		AssetAssignment obj=repo.save(asset);
		assetRepo.save(a);
		if(obj!=null)return "success";
		return "error";
	}

}
