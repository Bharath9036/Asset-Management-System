package com.boot.assetmanagement.controller;

import org.springframework.web.bind.annotation.RestController;

import com.boot.assetmanagement.dto.AssetAssignmentRequest;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;
import com.boot.assetmanagement.service.AssetAssignmentService;
import com.boot.assetmanagement.service.assetService;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;


@RestController
public class employeeController {
	
	@Autowired
	private assetService service;
	
	@Autowired
	private AssetAssignmentService assignmentService;
	
	   @GetMapping("/employee/assets/available")
	   public List<Asset> allAssets(){
		   Authentication authentication =
		            SecurityContextHolder.getContext().getAuthentication();

		    String email = authentication.getName();
		   return service.allRequestedAsset(email);
		   
	   }
	   
	   @GetMapping("/employee/asset/request/details/{id}")
	   public Asset getAsset(@PathVariable long id) {
		  return service.getAsset(id);
	   }
	   
	   @PostMapping("/employee/asset/request/{id}")
	   public ResponseEntity<String> requestAsset(@RequestBody AssetAssignmentRequest request,@PathVariable long id){
		   Authentication authentication =
		            SecurityContextHolder.getContext().getAuthentication();

		    String email = authentication.getName();
		   String result=assignmentService.requestAsset(request,id,email);
		   if(result.equals("success")) {
			   return ResponseEntity.ok("success"); 
		   }
		   return ResponseEntity.badRequest().body("fail");
		   
	   }
	   @GetMapping("/employee/asset/requests")
	   public List<AssetAssignment> assetsRequested(){
		   Authentication authentication =
		            SecurityContextHolder.getContext().getAuthentication();

		    String email = authentication.getName();
		    return assignmentService.allRequests(email);	   
	   }
	   @GetMapping("/employee/assets/my")
	   public List<AssetAssignment> viewMyAssets(){Authentication authentication =
       SecurityContextHolder.getContext().getAuthentication();

	   	String email = authentication.getName();
		   return assignmentService.viewMyAssets(email);
	   }
	   @PutMapping("/employee/asset/returnAsset/{id}")
	   public ResponseEntity<String> returnAsset(@PathVariable long id,@RequestBody AssetAssignmentRequest request){
		   String result= assignmentService.returnAsset(id,request);
		   if(result.equals("success")) {
			   return ResponseEntity.ok("success"); 
		   }
		   return ResponseEntity.badRequest().body("fail");
	   }
	

}
