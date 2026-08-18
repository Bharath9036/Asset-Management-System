package com.boot.assetmanagement.service;

import java.util.List;

import com.boot.assetmanagement.dto.AssetAssignmentRequest;
import com.boot.assetmanagement.entity.Asset;
import com.boot.assetmanagement.entity.AssetAssignment;

public interface AssetAssignmentService {

	String requestAsset(AssetAssignmentRequest request, long id, String email);

	List<AssetAssignment> allRequests(String email);

	List<AssetAssignment> viewMyAssets(String email);

	List<AssetAssignment> viewAllRequests(String email);

	String aproveRequest(long id);

	String rejectRequest(long id);

	String returnAsset(long id, AssetAssignmentRequest request);

}
