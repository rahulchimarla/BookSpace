package com.bookstore.service;

import java.security.SecureRandom;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class PasswordUtil {

	private static final int ITERATIONS = 310000;
	private static final int KEY_LENGTH = 256;
	private static final int SALT_LENGTH = 16;

	private static final SecureRandom RANDOM = new SecureRandom();

	// Hash Password
	public static String hashPassword(String password) {

		if (password == null || password.isEmpty()) {
			throw new IllegalArgumentException("Password cannot be empty");
		}

		byte[] salt = new byte[SALT_LENGTH];
		RANDOM.nextBytes(salt);

		PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, ITERATIONS, KEY_LENGTH);

		try {
			SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

			byte[] hash = factory.generateSecret(spec).getEncoded();

			return "pbkdf2$" + ITERATIONS + "$" + Base64.getEncoder().encodeToString(salt) + "$"
					+ Base64.getEncoder().encodeToString(hash);

		} catch (Exception e) {
			throw new IllegalStateException("Password hashing failed", e);
		} finally {
			spec.clearPassword();
		}
	}

	// Verify Password
	public static boolean verifyPassword(String password, String storedHash) {

		if (password == null || storedHash == null) {
			return false;
		}

		String[] parts = storedHash.split("\\$");

		if (parts.length != 4 || !"pbkdf2".equals(parts[0])) {
			return false;
		}

		try {
			int iterations = Integer.parseInt(parts[1]);

			if (iterations < 100000 || iterations > 2000000) {
				return false;
			}

			byte[] salt = Base64.getDecoder().decode(parts[2]);
			byte[] expectedHash = Base64.getDecoder().decode(parts[3]);

			if (salt.length < 16 || expectedHash.length != KEY_LENGTH / 8) {
				return false;
			}

			PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, KEY_LENGTH);

			try {
				SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

				byte[] actualHash = factory.generateSecret(spec).getEncoded();

				return java.security.MessageDigest.isEqual(expectedHash, actualHash);

			} finally {
				spec.clearPassword();
			}

		} catch (Exception e) {
			return false;
		}
	}
}