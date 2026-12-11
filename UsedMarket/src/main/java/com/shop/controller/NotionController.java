package com.shop.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.shop.model.AdminpostVO;
import com.shop.model.Criteria;
import com.shop.model.PageDTO;
import com.shop.service.NotionService;

@Controller
@RequestMapping("/notion")
public class NotionController {
	
	@Autowired
	private NotionService notionservice;
	
	@GetMapping("/detail")
	public String detailGET(@RequestParam("postId") int postId, Model model) {
		AdminpostVO adminpost = notionservice.notiondetailSelect(postId);
		model.addAttribute("adminpost",adminpost);
		return "notion/detail";
	}
	
	@GetMapping("/list")
	public void listGET(Criteria cri,Model model) {
		List<AdminpostVO> list = notionservice.notionlistSelect(cri);
		
		model.addAttribute("adminpostlist",list);
		
		int total = notionservice.notiontotalSelect(cri);
		
		PageDTO pagemaker = new PageDTO(cri, total);
		
		model.addAttribute("pageMaker",pagemaker);
	}
	
	@PostMapping("/notionDelete")
	public String notionDelete(int postId) {
		notionservice.notionDelete(postId);
		
		return "redirect:/main";
	}
	

}
