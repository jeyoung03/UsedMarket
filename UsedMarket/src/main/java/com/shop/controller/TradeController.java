package com.shop.controller;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.file.Files;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import javax.imageio.ImageIO;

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
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.shop.model.AttachImageVO;
import com.shop.model.Criteria;
import com.shop.model.GoodsVO;
import com.shop.model.PageDTO;
import com.shop.service.TradeService;

import net.coobird.thumbnailator.Thumbnails;

@Controller
@RequestMapping("/trade")
public class TradeController {
	
	@Autowired
	private TradeService tradeservice;
	
	private static final Logger log = LoggerFactory.getLogger(TradeController.class);
	
	@GetMapping("/sells")
	public void tradesellsGET() {
		log.info("tradesell페이지");
	}
	
	@PostMapping("/sells")
	public String tradesellsPOST(GoodsVO goods) {
		tradeservice.goodssellsInsert(goods);
		log.info("상품 등록 성공");
		return "redirect:/trade/detail?goodsId=" + goods.getGoodsId();
	}
	
	@GetMapping("/detail")
	public String tradedetailGET(@RequestParam("goodsId") int goodsId, Model model) {
	    GoodsVO goods = tradeservice.goodsdetailSelect(goodsId);
	    model.addAttribute("goodsInfo", goods);
	    log.info("detail: " + goods);
	    return "trade/detail";
	}
	
	@GetMapping("/list")
	public void tradelistGET(Criteria cri,Model model) {
		cri.setAmount(16);
		List<GoodsVO> goodsInfo = tradeservice.tradelistSelect(cri);
		model.addAttribute("goodsInfo",goodsInfo);
		
		int total = tradeservice.tradetotalSelect(cri);
		PageDTO pageMaker = new PageDTO(cri, total);
		model.addAttribute("pageMaker",pageMaker);
	}
	
	@GetMapping(value= "/getAttachList", produces=MediaType.APPLICATION_JSON_VALUE)
	public ResponseEntity<List<AttachImageVO>> attachlistSelect(int goodsId){
		return new ResponseEntity(tradeservice.attachlistSelect(goodsId), HttpStatus.OK);
	}
	
	@PostMapping(value="/uploadAjaxAction", produces = MediaType.APPLICATION_JSON_VALUE)
	public ResponseEntity<List<AttachImageVO>> uploadAjaxActionPOST(MultipartFile[] uploadFile) {
		log.info("이미지 업로드");
		
		//이미지가 마임 타입인지 ->image로 시작하지않는다면 bad
		for(MultipartFile multipartFile: uploadFile) {
			File checkfile = new File(multipartFile.getOriginalFilename());
			String type = null;
			
			try {
				type = Files.probeContentType(checkfile.toPath());
				log.info("MIME TYPE : " + type);
			} catch (IOException e) {
				e.printStackTrace();
			}
			if(!type.startsWith("image")) {
				List<AttachImageVO> list = null;
				return new ResponseEntity<>(list, HttpStatus.BAD_REQUEST);
			}
		}
		
		String uploadFolder = "C:\\C2CSupload";
		
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
		Date date = new Date();
		String str = sdf.format(date);
		String datePath = str.replace("-", File.separator);
		
		File uploadPath = new File(uploadFolder, datePath);
		if(uploadPath.exists() == false) { //파일이 없으면 생성
			uploadPath.mkdirs();
		}
		
		//이미지 정보를 담는 객체
		List<AttachImageVO> list = new ArrayList<>();
		
		for(MultipartFile multipartFile: uploadFile) {
			
			AttachImageVO vo = new AttachImageVO();
			
			String uuid = UUID.randomUUID().toString();
			String uploadFileName = multipartFile.getOriginalFilename();
			vo.setFileName(uploadFileName);
			vo.setUploadPath(datePath);
			uploadFileName = uuid + "_" + uploadFileName;
			vo.setUuid(uuid);
			File saveFile = new File(uploadPath,uploadFileName);
			try {
				multipartFile.transferTo(saveFile);
				/*
				File thumnailFile = new File(uploadPath, "s_" + uploadFileName);
				BufferedImage bo_image = ImageIO.read(saveFile);
				
				double ratio = 3;
				int width = (int)(bo_image.getWidth() / ratio);
				int height = (int)(bo_image.getHeight() / ratio);
				
				BufferedImage bt_image = new BufferedImage(width, height, BufferedImage.TYPE_3BYTE_BGR); //새로운 크기의 캔버스 만들기
				
				Graphics2D graphic = bt_image.createGraphics();
				graphic.drawImage(bo_image, 0, 0, width, height, null);	
				ImageIO.write(bt_image, "jpg", thumnailFile);
				*/
				
				BufferedImage bo_image = ImageIO.read(saveFile);
				double ratio = 3;
				int width = (int)(bo_image.getWidth() / ratio);
				int height = (int)(bo_image.getHeight() / ratio);
				File thumnailFile = new File(uploadPath, "s_" + uploadFileName);
				Thumbnails.of(saveFile).size(200,200).toFile(thumnailFile);
				
			} catch (IllegalStateException e) {
				e.printStackTrace();
			} catch (IOException e) {
				e.printStackTrace();
			}
			list.add(vo);
		}
		
		ResponseEntity<List<AttachImageVO>> result = new ResponseEntity<List<AttachImageVO>>(list, HttpStatus.OK);
		return result;
		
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
	
	@PostMapping("/deleteFile")
	public ResponseEntity<String> deleteFile(String fileName){
		File file = null;
		
		try {
			file = new File("c:\\C2CSupload\\" + URLDecoder.decode(fileName, "UTF-8"));
			file.delete();
			String originFileName = file.getAbsolutePath().replace("s_", "");
			file = new File(originFileName);
			file.delete();
		}catch(Exception e){
			e.printStackTrace();
			return new ResponseEntity<String>("fail", HttpStatus.NOT_IMPLEMENTED);
		}
		
		return new ResponseEntity<String>("success", HttpStatus.OK);
	}
	
	@PostMapping("/deleteGoods")
	public String goodsDELETE(int goodsId) {
		tradeservice.goodsDelete(goodsId);
		return "redirect:/main";
	}
}
