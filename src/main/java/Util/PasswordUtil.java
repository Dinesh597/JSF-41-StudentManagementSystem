package Util;

import java.security.SecureRandom;
import java.security.spec.KeySpec;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class PasswordUtil {

	private static final int ITERATIONS = 210000;
	private static final int KEY_LENGTH = 256;
	private static final int SALT_LENGTH = 16;

	// Generate secure password hash
	public static String hashPassword(String password) {

		try {
			byte[] salt = new byte[SALT_LENGTH];
			SecureRandom random = new SecureRandom();
			random.nextBytes(salt);

			PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, ITERATIONS, KEY_LENGTH);

			SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

			byte[] hash = factory.generateSecret(spec).getEncoded();
			spec.clearPassword();

			return ITERATIONS + ":" + Base64.getEncoder().encodeToString(salt) + ":"
					+ Base64.getEncoder().encodeToString(hash);

		} catch (Exception e) {
			throw new IllegalStateException("Password hashing failed", e);
		}
	}

	// Verify entered password
	public static boolean verifyPassword(String password, String storedHash) {

		try {
			String[] parts = storedHash.split(":");

			if (parts.length != 3) {
				return false;
			}

			int iterations = Integer.parseInt(parts[0]);

			if (iterations < 1 || iterations > 1000000) {
				return false;
			}

			byte[] salt = Base64.getDecoder().decode(parts[1]);
			byte[] expectedHash = Base64.getDecoder().decode(parts[2]);

			PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, expectedHash.length * 8);

			SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

			byte[] actualHash = factory.generateSecret(spec).getEncoded();
			spec.clearPassword();

			return java.security.MessageDigest.isEqual(expectedHash, actualHash);

		} catch (Exception e) {
			return false;
		}
	}
}
