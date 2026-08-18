package com.boot.assetmanagement.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.boot.assetmanagement.dto.AssetRequest;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;
import com.boot.assetmanagement.service.AssetAssignmentService;
import com.boot.assetmanagement.service.assetService;
import com.boot.assetmanagement.service.userAuthService;

@RestController
public class companyAdminController {
	@Autowired
	private assetService assetservice;
	@Autowired
	private AssetAssignmentService assignmentService;
	
	
	@PostMapping("/companyAdmin/addasset")
    public String  addasset(@RequestBody AssetRequest request) {
		Authentication authentication =
	            SecurityContextHolder.getContext().getAuthentication();

	    String email = authentication.getName();
		
		Asset asset= assetservice.addasset(request,email);
		if(asset==null) {
			return "failed to add the company admin";
		}
		return "Company admin added successfully";
		  
}
	
	@GetMapping("/companyAdmin/assets")
	public List<Asset> allAssets(){
		 Authentication authentication =
		            SecurityContextHolder.getContext().getAuthentication();

		    String email = authentication.getName();
		return assetservice.allAsset(email);
	}

	@GetMapping("/companyAdmin/asset/{id}")
	public Asset getAsset(@PathVariable long id) {
		return assetservice.getAsset(id);
		
	}
	
	@PutMapping("/companyAdmin/asset/update/{id}")
	public ResponseEntity<String> updateAsset(@PathVariable long id,@RequestBody AssetRequest request) {
		System.out.println(request.getAssetCode()+" "+request.getName());
		Asset a= assetservice.updateAsset(id,request);
		if(a==null) {
			return ResponseEntity.badRequest().body("cant update");
		}
		return ResponseEntity.ok("updated");
		
	}
	@DeleteMapping("/companyAdmin/asset/delete/{id}")
	public ResponseEntity<String> deleteAsset(@PathVariable long id){
		String s=assetservice.delete(id);
		if(s.equals("success")) {
			return ResponseEntity.ok("deleted");
		}
		return ResponseEntity.badRequest().body("cant delete");
		
	}
	@GetMapping("/companyAdmin/asset/requests")
	public List<AssetAssignment> allRequets(){
		 Authentication authentication =
		            SecurityContextHolder.getContext().getAuthentication();

		    String email = authentication.getName();
		    List<AssetAssignment> as= assignmentService.viewAllRequests(email);
		    return as;
	}
	@PutMapping("/companyAdmin/asset/request/approve/{id}")
	public ResponseEntity<String> aproveRequest(@PathVariable long id){
		String result=assignmentService.aproveRequest(id);
		if(result.equals("success")) {
			return ResponseEntity.ok("approved");
		}
		return ResponseEntity.badRequest().body("error");
		
		
	}
	@PutMapping("/companyAdmin/asset/request/reject/{id}")
	public ResponseEntity<String> rejectRequest(@PathVariable long id){
		String result=assignmentService.rejectRequest(id);
		if(result.equals("success")) {
			return ResponseEntity.ok("approved");
		}
		return ResponseEntity.badRequest().body("error");
	}
}
