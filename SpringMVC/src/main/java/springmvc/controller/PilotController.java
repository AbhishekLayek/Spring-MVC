package springmvc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import springmvc.dao.PilotDao;
import springmvc.dto.PilotDto;

@Controller
public class PilotController {
	
	@Autowired
	ModelAndView mav;
	
	@Autowired
	PilotDao pdao;
	
	@RequestMapping("/login")
	public ModelAndView loginValidation(@ModelAttribute PilotDto pdto) {
		PilotDto p = pdao.findById(pdto.getEmail());
		if(p != null) {
			if(p.getPassword().equals(pdto.getPassword())) {
				mav.setViewName("index.jsp");
			}
			else {
				mav.addObject("msg", "Please Enter Valid Password");
				mav.setViewName("login.jsp");
			}
		}
		else {
			mav.addObject("msg", "Account Does'nt Exist");
			mav.setViewName("login.jsp");
		}
		return mav;
	}
	
	@RequestMapping("/insert")
	public ModelAndView insertRecord(@ModelAttribute PilotDto pdto) {
		String msg = pdao.insert(pdto);
		mav.addObject("msg", msg);
		mav.setViewName("display.jsp");
		return mav;
	}
	
	@RequestMapping("/fid")
	public ModelAndView findRecordById(@ModelAttribute PilotDto pdto) {
		PilotDto p = pdao.findById(pdto.getEmail());
		if(p != null) {
			mav.addObject("msg", p);
			mav.setViewName("displaydata.jsp");
		}
		else {
			mav.addObject("msg", "Record Not found");
			mav.setViewName("display.jsp");
		}
		return mav;
	}
	
	@RequestMapping("/did")
	public ModelAndView deleteRecordById(@ModelAttribute PilotDto pdto) {
		String msg = pdao.deleteById(pdto.getEmail());
		mav.addObject("msg", msg);
		mav.setViewName("display.jsp");
		return mav;
	}
	
	@RequestMapping("/fall")
	public ModelAndView findAllRecord() {
		List<PilotDto> list = pdao.findAll();
		if(!list.isEmpty() && list != null) {
			mav.addObject("msg", list);
			mav.setViewName("displayalldata.jsp");
		}
		else {
			mav.addObject("msg", "No Record Found");
			mav.setViewName("display.jsp");
		}
		return mav;
	}
	
	@RequestMapping("/dall")
	public ModelAndView deleteAllRecord() {
		String msg = pdao.deleteAll();
		mav.addObject("msg", msg);
		mav.setViewName("display.jsp");
		return mav;
	}
}
