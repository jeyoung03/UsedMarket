package com.shop.controller;

import java.util.List;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.shop.model.Criteria;
import com.shop.model.GoodsVO;
import com.shop.model.MemberVO;
import com.shop.model.PageDTO;
import com.shop.service.MemberService;
import com.shop.service.MypageService;

@Controller
@RequestMapping("/mypage")
public class MypageController {
	
	@Autowired
	private MypageService mypageservice;
	
	private static final Logger log = LoggerFactory.getLogger(MypageController.class);
	
	@GetMapping("/main")
	public void mainGET(Criteria cri, HttpSession session, Model model ) {
		log.info("mypage main페이지");
		cri.setAmount(16);
		MemberVO member = (MemberVO)session.getAttribute("member");
		cri.setMemberId(member.getMemberId());
		List<GoodsVO> goodsInfo = mypageservice.mainlistSelect(cri);
		model.addAttribute("goodsInfo",goodsInfo);
		int total = mypageservice.maintotalSelect(cri);
		PageDTO pageMaker = new PageDTO(cri, total);
		model.addAttribute("pageMaker",pageMaker);
		
	}
	
	
	
	//개인정보수정 페이지
	@GetMapping("/update")
	public void updateGET() {
		log.info("mypage update페이지");
	}
	
	@PostMapping("/update")
	public String updatePOST(Model model, MemberVO member, HttpSession session,@RequestParam(required=false) String autoLogin,HttpServletResponse response) {
		
		int result = mypageservice.setmypageUpdate(member);
		
		model.addAttribute("result_row",result);

		//닉네임 변경
		if(result > 0) {
			MemberVO updateMember = mypageservice.getmemberUpdate(member);
			session.setAttribute("member", updateMember);
		}
		
		
		
		return "redirect:/mypage/main";
	}
	
	//구매정보
	@GetMapping("/buyinfo")
	public void buyinfoGET(HttpSession session,Criteria cri, Model model) {
		cri.setAmount(16);
		MemberVO member = (MemberVO)session.getAttribute("member");
		cri.setMemberId(member.getMemberId());
		List<GoodsVO> goodsInfo = mypageservice.buyinglistSelect(cri);
		model.addAttribute("goodsInfo",goodsInfo);
		int total = mypageservice.buyingtotalSelect(cri);
		PageDTO pageMaker = new PageDTO(cri, total);
		model.addAttribute("pageMaker",pageMaker);
	}
	
	//판매정보
	@GetMapping("/sellinfo")
	public void sellinfoGET(HttpSession session,Criteria cri, Model model) {
		cri.setAmount(16);
		MemberVO member = (MemberVO)session.getAttribute("member");
		cri.setMemberId(member.getMemberId());
		List<GoodsVO> goodsInfo = mypageservice.sellinglistSelect(cri);
		model.addAttribute("goodsInfo",goodsInfo);
		int total = mypageservice.sellingtotalSelect(cri);
		PageDTO pageMaker = new PageDTO(cri, total);
		model.addAttribute("pageMaker",pageMaker);
		
	}
	
	
}
