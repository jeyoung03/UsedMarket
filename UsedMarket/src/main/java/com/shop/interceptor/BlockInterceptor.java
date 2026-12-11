package com.shop.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.servlet.HandlerInterceptor;

import com.shop.model.MemberVO;

public class BlockInterceptor implements HandlerInterceptor{
	 @Override
	    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
	            throws Exception {
		 if(request.getRequestURI().equals("/block") || request.getRequestURI().equals("/member/logout")) {
			 return true;
		 }
		 
	     MemberVO member = (MemberVO) request.getSession().getAttribute("member");
		 if(member != null && member.getStatus() == 0) {
			 response.sendRedirect("/block");
			 return false;
		 }
	        return true;
	    }  
}
