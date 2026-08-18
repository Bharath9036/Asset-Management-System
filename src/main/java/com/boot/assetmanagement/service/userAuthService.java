package com.boot.assetmanagement.service;

import java.security.NoSuchAlgorithmException;
import java.util.Base64;
import java.util.Date;
import java.util.HashMap;
import java.util.function.Function;

import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Service;

import com.boot.assetmanagement.entity.Employee;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;


@Service
public class userAuthService {
	private String key;
public userAuthService() {
		
		try {
			KeyGenerator keygen=KeyGenerator.getInstance("HmacSHA256");
			SecretKey sk=keygen.generateKey();
			key=Base64.getEncoder().encodeToString(sk.getEncoded());
		} catch (NoSuchAlgorithmException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	
public String generate(Employee employee) {

    HashMap<String, Object> hm = new HashMap<>();

    hm.put("role", employee.getRole().name());

    return Jwts.builder()
            .claims()
            .add(hm)
            .subject(employee.getEmail())
            .issuedAt(new Date(System.currentTimeMillis()))
            .expiration(new Date(System.currentTimeMillis() + 60 * 60 * 60 * 10))
            .and()
            .signWith(getKey())
            .compact();
}


private SecretKey getKey() {
	byte[] b=Decoders.BASE64.decode(key);
	return Keys.hmacShaKeyFor(b);
}


public String extractName(String token) {
    // extract the username from jwt token
    return extractClaim(token, Claims::getSubject);
}

private <T> T extractClaim(String token, Function<Claims, T> claimResolver) {
    final Claims claims = extractAllClaims(token);
    return claimResolver.apply(claims);
}

private Claims extractAllClaims(String token) {
    return Jwts.parser()
            .verifyWith(getKey())
            .build()
            .parseSignedClaims(token)
            .getPayload();
}


public boolean validateToken(String token, UserDetails userDetails) {
    final String userName = extractName(token);
    return (userName.equals(userDetails.getUsername()) && !isTokenExpired(token));
}

private boolean isTokenExpired(String token) {
    return extractExpiration(token).before(new Date());
}

private Date extractExpiration(String token) {
    return extractClaim(token, Claims::getExpiration);
}
public String extractRole(String token) {
    return extractAllClaims(token).get("role", String.class);
}
}