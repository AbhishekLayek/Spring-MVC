package springmvc.controller;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ModelAndView;

@Configuration
@ComponentScan(basePackages = {"springmvc.controller" , "springmvc.dao" , "springmvc.dto"})
public class MyConfig {
	
	@Bean
	ModelAndView getModelAndView() {
		return new ModelAndView();
	}
}
