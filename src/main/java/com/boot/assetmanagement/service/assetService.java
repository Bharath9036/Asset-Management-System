package com.boot.assetmanagement.service;

import java.util.List;

import com.boot.assetmanagement.dto.AssetRequest;
import com.boot.assetmanagement.entity.Asset;

public interface assetService {

	Asset addasset(AssetRequest request, String email);

	List<Asset> allAsset(String email);

	Asset getAsset(long id);

	Asset updateAsset(long id, AssetRequest request);

	String delete(long id);

	List<Asset> allRequestedAsset(String email);


}
