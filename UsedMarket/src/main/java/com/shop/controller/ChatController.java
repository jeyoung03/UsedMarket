package com.shop.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.shop.model.ChatVO;
import com.shop.model.MemberVO;
import com.shop.service.ChatService;

@Controller
@RequestMapping("/chat")
public class ChatController {
	private static final Logger log = LoggerFactory.getLogger(ChatController.class);
	
	@Autowired
	private ChatService chatservice;
	
	@GetMapping("/main")
	public String mainGET(HttpSession seesion, Model model) {
		log.info("chatmain페이지");
		MemberVO member = (MemberVO) seesion.getAttribute("member");
		String memberId = member.getMemberId();
		
		List<Integer> goodsIds = chatservice.goodsidsbymemberSelect(memberId);
		
		Map<Integer, List<ChatVO>> chatMap = new HashMap<>();
		for(Integer goodsId : goodsIds) {
			chatMap.put(goodsId, chatservice.chatlistSelect2(goodsId));
		}
		model.addAttribute("chatMap",chatMap);
		return "chat/main";
		
	}
	
	
	@GetMapping("/tradechat/{goodsId}")
	public String tradechatGET(@PathVariable("goodsId") int goodsId, Model model) {
		
		List<ChatVO> chatHistory =chatservice.chatlistSelect(goodsId);
		model.addAttribute("chatHistory",chatHistory);
		model.addAttribute("goodsId",goodsId);
		
		return "chat/tradechat";
	}
	
	@GetMapping("/chat/history")
	public String chatHistory(@RequestParam("goodsId") int goodsId, Model model) {
	    List<ChatVO> chatHistory = chatservice.chatlistSelect(goodsId);
	    model.addAttribute("chatHistory", chatHistory);
	    return "chat/chatHistory";
	}
	
	@PostMapping("/send")
	public String sendPOST(ChatVO chat) {
		chatservice.chatInsert(chat);
		return "redirect:/chat/tradechat/"+ chat.getGoodsId();
	}
	
}
