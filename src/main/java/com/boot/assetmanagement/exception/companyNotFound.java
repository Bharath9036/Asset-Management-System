package com.boot.assetmanagement.exception;

public class companyNotFound extends RuntimeException {
	private String msg;

	public companyNotFound(String msg) {
		super();
		this.msg = msg;
	}
	@Override
	public String getMessage() {
		return this.msg;
	}

}
