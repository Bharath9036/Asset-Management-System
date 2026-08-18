package com.boot.assetmanagement.serviceimpl;

import java.net.Authenticator.RequestorType;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.dto.AssetRequest;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;
import com.boot.assetmanagement.entity.Company;
import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.enums.AssetStatus;
import com.boot.assetmanagement.exception.AssetNotFoundException;
import com.boot.assetmanagement.repository.AssetAssignmentRepo;
import com.boot.assetmanagement.repository.assetRepo;
import com.boot.assetmanagement.repository.companyRepo;
import com.boot.assetmanagement.repository.employeeRepo;
import com.boot.assetmanagement.service.assetService;

@Service

public class assetServiceImpl implements assetService{
	@Autowired
	private companyRepo companyRepo;
	@Autowired
	private assetRepo repo;
	@Autowired
	private employeeRepo emprepo;
	@Autowired
	private AssetAssignmentRepo assetAssignmentRepo;

	@Override
	public Asset addasset(AssetRequest request,String email) {
		Employee e=emprepo.findByEmail(email);
		Asset asset=new Asset();
		asset.setAssetCode(request.getAssetCode());
		asset.setBrand(request.getBrand());
		asset.setCategory(request.getCategory());
		asset.setModel(request.getModel());
		asset.setPurchaseDate(request.getPurchaseDate());
		asset.setStatus(request.getStatus());
		asset.setName(request.getName());
		asset.setCompany(e.getCompany());
		
		return repo.save(asset);
	}

	@Override
	public List<Asset> allAsset(String email) {
		Employee e=emprepo.findByEmail(email);
		Company c=e.getCompany();
		return repo.findByCompany(c);
	}

	@Override
	public Asset getAsset(long id) {
		Optional<Asset> asset=repo.findById((int)id);
		Asset a=asset.get();
		if(a==null) { 
			throw new AssetNotFoundException("no asset found");
		}
		return a;
	}

	@Override
	public Asset updateAsset(long id, AssetRequest request) {

	    Optional<Asset> asset = repo.findById((int) id);

	    if (asset.isEmpty()) {
	        return null;
	    }

	    Asset a = asset.get();

	    // Assigned asset cannot be updated
	    if (AssetStatus.ASSIGNED.equals(a.getStatus())) {
	        return null;
	    }


	    a.setAssetCode(request.getAssetCode());
	    a.setName(request.getName());
	    a.setCategory(request.getCategory());
	    a.setBrand(request.getBrand());
	    a.setModel(request.getModel());
	    a.setPurchaseDate(request.getPurchaseDate());
	    a.setStatus(request.getStatus());


	    return repo.save(a);
	}

	@Override
	public String delete(long id) {
		Optional<Asset> asset=repo.findById((int)id);
		Asset a= asset.get();
		List<AssetAssignment> assignments =
				assetAssignmentRepo.findByAsset(asset);
		 if (assignments != null && !assignments.isEmpty()) {

		        return "Asset cannot be deleted because assignment history exists";

		    }
		if(a.getStatus().equals(AssetStatus.ASSIGNED)) {
			return "fail";
		}
		repo.delete(a);
		return "success";
	}

	@Override
	public List<Asset> allRequestedAsset(String email) {
		Employee e=emprepo.findByEmail(email);
		return repo.findByStatusEqualsAndCompanyEquals(AssetStatus.AVAILABLE,e.getCompany());

	}


}
