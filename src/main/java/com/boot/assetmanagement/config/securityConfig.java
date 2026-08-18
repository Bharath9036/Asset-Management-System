package com.boot.assetmanagement.config;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.stereotype.Component;

import com.boot.assetmanagement.filter.jwtFilter;
import com.boot.assetmanagement.service.userDetailService;

import jakarta.servlet.DispatcherType;

@Component
public class securityConfig {
	@Autowired
	private userDetailService userDetailService;
	@Autowired
	private jwtFilter jwtFilter;
	
	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

	    http
	        .csrf(csrf -> csrf.disable())
	        .sessionManagement(session ->
	            session.sessionCreationPolicy(SessionCreationPolicy.STATELESS)
	        )
            .authorizeHttpRequests(request -> request

	        .dispatcherTypeMatchers(
	            DispatcherType.FORWARD,
	            DispatcherType.ERROR
	        ).permitAll()

	        .requestMatchers("/", "/login", "/register","/loginpage","/registerpage","/css/**").permitAll()

	        .requestMatchers("/admin/**").hasRole("ADMIN")

	        .requestMatchers("/companyAdmin/**").hasRole("COMPANY_ADMIN")

	        .requestMatchers("/employee/**").hasRole("EMPLOYEE")

	        .anyRequest().authenticated()
	    )
            . logout(logout -> logout
                    .logoutUrl("/logout")
                    .logoutSuccessUrl("/")
                    .deleteCookies("jwt")
                )
	        .addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);

	    return http.build();
	}
	@Bean
	public AuthenticationProvider authentication() {
		DaoAuthenticationProvider provider=new DaoAuthenticationProvider(userDetailService);
		provider.setPasswordEncoder(new BCryptPasswordEncoder(12));
		return provider;
	}
	@Bean
	public AuthenticationManager AuthenticationManager(AuthenticationConfiguration conf) {
		return conf.getAuthenticationManager();
		
	}


}
