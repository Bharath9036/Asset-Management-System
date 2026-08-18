package com.boot.assetmanagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.entity.Employee;
import com.boot.assetmanagement.model.userPrincipal;
import com.boot.assetmanagement.repository.employeeRepo;

@Service
public class userDetailService implements UserDetailsService{

	@Autowired
	private employeeRepo repo;
	@Override
	public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
		Employee employee=repo.findByEmail(email);
		if(employee==null) {
			throw new UsernameNotFoundException("employee not found");
		}
		return new userPrincipal(employee);
	}

}
