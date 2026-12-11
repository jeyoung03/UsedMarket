<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 
    
	<div class="top_gnb_wrap">
		<div class="logo_wrap">
			<a href="/main"><img src="/resources/img/C2CSlogo.png"></a>
		</div>
		<form id="searchForm" action="/search" method="get">
		<div class="search_wrap">
		
			<div class="search_input_wrap">
				<input type="text" class="search_input_text" placeholder="상품 검색" name="keyword">
			</div>
			
			<div class="search_input_btn_wrap">
				<input type="submit" class="search_input_btn" value="검색">
			</div>	
	
		</div>
		</form>
		<ul class="menu_wrap">
			<c:if test="${member.memberRole == 'ADMIN'}"><li><a href="/admin/main" class="admin">관리자</a></li></c:if>
			<li><a href="/chat/main">채팅</a></li>
			<li><a href="/trade/sells">판매</a></li>
			<li><a href="/mypage/main">마이
			<c:if test="${member != null}">
				<span>(${member.memberNickname} 님)</span>
			</c:if>
				</a></li>
		</ul>	
				
		<div class="search_filter_wrap">
		
		</div>			
		
	</div>
