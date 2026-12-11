package com.shop.controller;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.json.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.shop.model.MemberVO;
import com.shop.service.TradeService;

import oracle.jdbc.proxy.annotation.Post;

@Controller
@RequestMapping("/pay")
public class PayController {

    private static final Logger log = LoggerFactory.getLogger(PayController.class);
    private static final String ADMIN_KEY = "581b4ff49f93e45cff1d1bddbc30d450"; // 어드민 키 

    @Autowired
    private TradeService tradeservice;

    /* 1. 결제 준비 */
    @PostMapping(value = "/ready", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<Map<String, String>> payReady(
            @RequestParam("goodsId")  String goodsId,
            @RequestParam("price")    String price,
            @RequestParam("itemName") String itemName,
            HttpSession session) {

        Map<String, String> resultMap = new HashMap<>();

        try {
            MemberVO member = (MemberVO) session.getAttribute("member");
            String userId = member.getMemberId();

            URL url = new URL("https://kapi.kakao.com/v1/payment/ready");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "KakaoAK " + ADMIN_KEY);
            conn.setRequestProperty("Content-Type",
                    "application/x-www-form-urlencoded;charset=UTF-8");
            conn.setDoOutput(true);

            String params = "cid=TC0ONETIME" //비즈 앱 등록 한 후 변경 할 것
                    + "&partner_order_id=" + goodsId
                    + "&partner_user_id="  + userId	
                    + "&item_name="        + URLEncoder.encode(itemName, "UTF-8")
                    + "&quantity=1"
                    + "&total_amount="     + price
                    + "&tax_free_amount=0"
                    + "&escrow=true"
                    + "&approval_url=http://localhost:8080/pay/success?goodsId=" + goodsId
                    + "&cancel_url=http://localhost:8080/pay/cancel?goodsId="    + goodsId
                    + "&fail_url=http://localhost:8080/pay/fail?goodsId="        + goodsId;

            conn.getOutputStream().write(params.getBytes("UTF-8"));

            conn.getOutputStream().write(params.getBytes("UTF-8"));

	         // ↓ 이걸로 교체
	         int responseCode = conn.getResponseCode();
	         BufferedReader br;
	         if (responseCode == 200) {
	             br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
	         } else {
	             br = new BufferedReader(new InputStreamReader(conn.getErrorStream(), "UTF-8"));
	         }
	         StringBuilder sb = new StringBuilder();
	         String line;
	         while ((line = br.readLine()) != null) sb.append(line);
	         br.close();
	         log.error("카카오 응답: {}", sb.toString()); // 콘솔에서 에러 내용 확인

            JSONObject json = new JSONObject(sb.toString());
            String tid         = json.getString("tid");
            String redirectUrl = json.getString("next_redirect_pc_url");

            session.setAttribute("tid", tid);
            session.setAttribute("payGoodsId", goodsId);

            resultMap.put("next_redirect_pc_url", redirectUrl);
            log.info("결제 준비 완료 tid: {}", tid);

            return new ResponseEntity<>(resultMap, HttpStatus.OK);

        } catch (Exception e) {
            log.error("결제 준비 실패", e);
            resultMap.put("error", e.getMessage());
            return new ResponseEntity<>(resultMap, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /* 2. 결제 승인 */
    @GetMapping("/success")
    public String paySuccess(
            @RequestParam("pg_token") String pgToken,
            @RequestParam("goodsId")  String goodsId,
            HttpSession session) {

        try {
            String tid = (String) session.getAttribute("tid");
            MemberVO member = (MemberVO) session.getAttribute("member");
            String userId = member.getMemberId();

            URL url = new URL("https://kapi.kakao.com/v1/payment/approve");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "KakaoAK " + ADMIN_KEY);

            conn.setRequestProperty("Content-Type",
                    "application/x-www-form-urlencoded;charset=UTF-8");
            conn.setDoOutput(true);

            String params = "cid=TC0ONETIME"
                    + "&tid="              + tid
                    + "&partner_order_id=" + goodsId
                    + "&partner_user_id="  + userId
                    + "&pg_token="         + pgToken;

            conn.getOutputStream().write(params.getBytes("UTF-8"));

            int responseCode = conn.getResponseCode();
            if (responseCode == 200) {
                tradeservice.updateTradeStatus(Integer.parseInt(goodsId), userId, 1);
                log.info("결제 승인 완료 goodsId: {}", goodsId);
                session.removeAttribute("tid");
            }

        } catch (Exception e) {
            log.error("결제 승인 실패", e);
        }

        return "redirect:/trade/detail?goodsId=" + goodsId;
    }

    /* 3. 취소 */
    @GetMapping("/cancel")
    public String payCancel(@RequestParam("goodsId") String goodsId) {
        log.info("결제 취소 goodsId: {}", goodsId);
        return "redirect:/trade/detail?goodsId=" + goodsId;
    }

    /* 4. 실패 */
    @GetMapping("/fail")
    public String payFail(@RequestParam("goodsId") String goodsId) {
        log.info("결제 실패 goodsId: {}", goodsId);
        return "redirect:/trade/detail?goodsId=" + goodsId;
    }
    
    //status = 1 -> 2 (배송 보내기)
    @PostMapping("/ship")
    public String shipPOST(Model model, @RequestParam("goodsId") int goodsId, @RequestParam("status") int status) {
    	
    	tradeservice.shipUpdate(goodsId, status);
    	
    	return "redirect:/trade/detail?goodsId=" + goodsId;
    }
    
    @PostMapping("/shipconfirm")
    public String shipconfirmPOST(Model model, @RequestParam("goodsId") int goodsId, @RequestParam("status") int status) {
    	
    	tradeservice.shipUpdate(goodsId, status);
    	
    	return "redirect:/trade/detail?goodsId=" + goodsId;
    }
    
    @PostMapping("/buyertrade")
    public String buyerPOST(Model model, @RequestParam("goodsId") int goodsId, @RequestParam("status") int status) {
    	
    	tradeservice.shipUpdate(goodsId, status);
    	
    	return "redirect:/trade/detail?goodsId=" + goodsId;
    }
    
    @PostMapping("/sellertrade")
    public String sellerfirmPOST(Model model, @RequestParam("goodsId") int goodsId, @RequestParam("status") int status) {
    	
    	tradeservice.shipUpdate(goodsId, status);
    	
    	return "redirect:/trade/detail?goodsId=" + goodsId;
    }
    
}
