package com.boot.assetmanagement.exception;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;

@ControllerAdvice
@ResponseBody
public class globalException {
	@ExceptionHandler
	public ResponseEntity<String> handleAsset(AssetNotFoundException ex) {
		return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(ex.getMessage());
		
	}
	@ExceptionHandler
	public ResponseEntity<String> duplicateEmail(duplicateData ex) {
		return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(ex.getMessage());
	}
	@ExceptionHandler
	public ResponseEntity<String> companyNotFound(companyNotFound ex) {
		return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(ex.getMessage());
	}
	

}
