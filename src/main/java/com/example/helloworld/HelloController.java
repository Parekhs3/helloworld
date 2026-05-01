package com.example.helloworld;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/")
    public String hello() {
        return "Hello World! Spring Boot is connected to MySQL and running on Kubernetes!";
    }

    @GetMapping("/health")
    public String health() {
        return "App is healthy!";
    }
}
