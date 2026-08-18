package com.boot.assetmanagement.exception;

public class duplicateData extends RuntimeException {
private String msg;

public duplicateData(String msg) {
	super();
	this.msg = msg;
}
@Override
	public String getMessage() {
		return this.msg;
	}
}
