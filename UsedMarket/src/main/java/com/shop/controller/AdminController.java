package com.shop.controller;

import java.lang.reflect.Member;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.shop.mapper.AdminMapper;
import com.shop.model.AdminpostVO;
import com.shop.model.Criteria;
import com.shop.model.MemberUpdateForm;
import com.shop.model.MemberVO;
import com.shop.model.PageDTO;
import com.shop.service.AdminService;
import com.shop.service.NotionService;

@Controller
@RequestMapping("/admin")
public class AdminController {
	@Autowired
	private AdminService adminservice;
	
	@Autowired
	private NotionService notionservice;
	
	private static final Logger log = LoggerFactory.getLogger(AdminController.class);
	
	@GetMapping("/main")
	public void mainGET(Criteria cri,Model model) {
		log.info("admin페이지");
		
		List<AdminpostVO> list = notionservice.notionlistSelect(cri);
		
		model.addAttribute("adminpostlist",list);
		
		int total = notionservice.notiontotalSelect(cri);
		
		PageDTO pagemaker = new PageDTO(cri, total);
		
		model.addAttribute("pageMaker",pagemaker);
	}
	
	@GetMapping("/post")
	public void postGET() {
		log.info("post페이지");
	}
	
	@PostMapping("/post")
	public String postPOST(AdminpostVO admin) {
		log.info("admin 공지사항 작성");
		adminservice.adminpostInsert(admin);
		
		return "redirect:/main";
	}
	
	@GetMapping("/modify")
	public void modifyGET(int postId, Model model) {
		AdminpostVO adminpost = notionservice.notiondetailSelect(postId);
		model.addAttribute("adminpost",adminpost);
	}
	
	@PostMapping("/modify")
	public String modifyPOST(AdminpostVO adminpost) {
		adminservice.notionUpdate(adminpost);
		
		return "redirect:/notion/detail?postId="+adminpost.getPostId();
	}
	
	@GetMapping("/adminstration")
	public void adminstrationGET(Criteria cri, Model model) {
		List<MemberVO> list = adminservice.memberlistSelect();
		model.addAttribute("memberlist",list);
		int total = adminservice.membertotalSelect();
		PageDTO pagemaker = new PageDTO(cri, total);
		model.addAttribute("pageMaker",pagemaker);
	}
	
	@PostMapping("/adminstration")
	public String adminstrationPOST(MemberUpdateForm form) {
	    for(MemberVO member : form.getUpdateList()) {
	        adminservice.adminstrationUpdate(member);
	    }
	    return "redirect:/admin/adminstration";
	}
}
