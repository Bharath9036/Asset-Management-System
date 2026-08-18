package com.boot.assetmanagement.exception;

public class AssetNotFoundException extends RuntimeException {
	private String message;
	public AssetNotFoundException(String msg){
		this.message=msg;
	}
	@Override
	public String getMessage() {
		
		return this.message;
	}

}
