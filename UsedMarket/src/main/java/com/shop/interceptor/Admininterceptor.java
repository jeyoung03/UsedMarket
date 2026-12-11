package com.shop.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.servlet.HandlerInterceptor;

import com.shop.model.MemberVO;

public class Admininterceptor implements HandlerInterceptor{
	 @Override
	    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
	            throws Exception {
	      MemberVO member = (MemberVO)request.getSession().getAttribute("member");
	      if(member != null && member.getMemberRole().equals("ADMIN")) {
	    	  return true;
	      } else {
	    	  response.sendRedirect("/main");
	    	  return false;
	      }
	 }
}

