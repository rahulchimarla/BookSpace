package com.bookstore.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.bookstore")
public class WebConfig implements WebMvcConfigurer {

	private final AdminInterceptor adminInterceptor;

	@Autowired
	public WebConfig(AdminInterceptor adminInterceptor) {
		this.adminInterceptor = adminInterceptor;
	}

	// View Resolver
	@Bean
	public InternalResourceViewResolver viewResolver() {

		InternalResourceViewResolver resolver = new InternalResourceViewResolver();

		resolver.setPrefix("/WEB-INF/views/");
		resolver.setSuffix(".jsp");

		return resolver;
	}

	// Register Admin Interceptor
	@Override
	public void addInterceptors(InterceptorRegistry registry) {

		registry.addInterceptor(adminInterceptor).addPathPatterns(
				
				"/admin/**",
				// Book Management
				"/books/add", "/books/edit/**", "/books/update", "/books/delete/**",

				// Author Management
				"/authors/**",

				// Category Management
				"/categories/**",

				// User Management
				"/users/list", "/users/details/**", "/users/edit/**", "/users/update", "/users/delete/**");
	}
}