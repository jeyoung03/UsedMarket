package com.shop.controller;


import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.shop.model.AdminpostVO;
import com.shop.model.AttachImageVO;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;
import com.shop.model.PageDTO;
import com.shop.service.AdminService;
import com.shop.service.TradeService;

@Controller
public class MainController {
	
	@Autowired
	private AdminService adminservice;
	
	@Autowired
	private TradeService tradeservice;
	
	private static final Logger log = LoggerFactory.getLogger(MainController.class);
	
	@GetMapping("/main")
	public void mainGET(Model model) {
		log.info("main페이지");
		
		List<AdminpostVO> adminpost = adminservice.adminpostSelect();
		List<GoodsVO> goods = tradeservice.trademainSelect();
		
		model.addAttribute("adminpostlist",adminpost);
		model.addAttribute("goodsInfo",goods);
	}
	
	@GetMapping("/display")
	public ResponseEntity<byte[]> getImage(@RequestParam("fileName") String fileName){
		File file = new File("c:\\C2CSupload\\"+fileName);
		
		ResponseEntity<byte[]> result = null;
		
		try {
			
			HttpHeaders header = new HttpHeaders();
			
			header.add("Content-type", Files.probeContentType(file.toPath()));
			
			result = new ResponseEntity<>(FileCopyUtils.copyToByteArray(file), header, HttpStatus.OK);
			
		}catch (IOException e) {
			e.printStackTrace();
		}
		
		return result;
	}
	
	@GetMapping(value= "/getAttachList", produces=MediaType.APPLICATION_JSON_VALUE)
	public ResponseEntity<List<AttachImageVO>> attachlistSelect(int goodsId){
		return new ResponseEntity(tradeservice.attachlistSelect(goodsId), HttpStatus.OK);
	}
	
	@GetMapping("/block")
	public void blockGET() {

	}
	
	/* 상품 검색 */
	@GetMapping("search")
	public String searchGoodsGET(Criteria cri, Model model) {
		
		
		List<GoodsVO> list = tradeservice.getGoodsList(cri);
		if(!list.isEmpty()) {
			model.addAttribute("goodsInfo", list);
		} else {
			model.addAttribute("listcheck", "empty");
			
			return "search";
		}
		
		model.addAttribute("pageMaker", new PageDTO(cri, tradeservice.goodsGetTotal(cri)));
		
		
		return "search";
		
	}
}
