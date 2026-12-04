package com.nekonihongo.backend.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class BCryptGenerator {

    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        // System.out.println(encoder.encode("admin123"));
        System.out.println(encoder.encode("AdminTest@123"));
        // System.out.println(encoder.encode("truc123"));
        // System.out.println(encoder.encode("huynh123"));
        // System.out.println(encoder.encode("anh123"));
    }
}
