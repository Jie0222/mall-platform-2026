package com.example.crmeb;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = {"com.example.crmeb"})
@MapperScan(basePackages = {"com.example.crmeb.service.mapper"})
public class CrmebAdminApplication {
    public static void main(String[] args) {
        SpringApplication.run(CrmebAdminApplication.class, args);
    }
}
