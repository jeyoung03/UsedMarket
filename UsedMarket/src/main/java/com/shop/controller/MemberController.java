package com.shop.controller;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.shop.controller.MemberController;
import com.shop.model.MemberVO;
import com.shop.service.MemberService;

@Controller
@RequestMapping("/member")
public class MemberController {
	@Autowired
	private MemberService memberservice;
	
	private static final Logger log = LoggerFactory.getLogger(MemberController.class);
	
	@GetMapping("/login")
	public void loginGET() {
		log.info("login페이지");
	}
	
	@GetMapping("/join")
	public void joinGET() {
		log.info("join페이지");
	}
	
	//로그인 버튼
	@PostMapping("/login")
	public String loginPOST(MemberVO member, HttpSession session,RedirectAttributes rttr) {
		log.info("login 확인");
		
		MemberVO lvo = memberservice.memberLogin(member);
		if(lvo != null) {
			log.info("로그인 성공");
			session.setAttribute("member", lvo);
			return "redirect:/main";
		} else {
			rttr.addFlashAttribute("result",0);
			return "redirect:/member/login";
		}
		
	}
	
	@PostMapping("memberIdChk")
	@ResponseBody
	public String idchkPOST(String memberId) {
		int result = memberservice.idCheck(memberId);
		
		if(result!=0) {
			return "fail";
		} else {
			return "success";
		}
	}
	
	@PostMapping("memberNicknameChk")
	@ResponseBody
	public String memberNicknamechkPOST(String memberNickname) {
		int result = memberservice.membernicknameCheck(memberNickname);
		
		if(result!=0) {
			return "fail";
		} else {
			return "success";
		}
	}
	
	@PostMapping("memberMailChk")
	@ResponseBody
	public String mailchkPOST(String memberEmail) {
		int result = memberservice.mailCheck(memberEmail);
				
		if(result !=0) {
			return "fail";
		} else {
			return "success";
		}
	}
	
	//로그아웃
	@GetMapping("logout")
	public String logoutGET(HttpServletRequest request) {
		request.getSession().invalidate();
		return "redirect:/main";
	}
	
	@PostMapping("/join")
	public String joinPOST(MemberVO member) throws Exception{
		log.info("join페이지");
		
		memberservice.memberJoin(member);
		
		return "redirect:/main";
	}
	
	
	
}
