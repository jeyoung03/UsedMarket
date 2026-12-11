package com.shop.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.servlet.HandlerInterceptor;

public class Logininterceptor implements HandlerInterceptor{
	 @Override
	    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
	            throws Exception {
	      Object member = request.getSession().getAttribute("member");
		 if(member == null) {
			 response.sendRedirect("/member/login");
			 return false;
		 }
		 
	        return true;
	  
	    }  
}
