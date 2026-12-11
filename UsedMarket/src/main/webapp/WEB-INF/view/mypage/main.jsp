<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>마이페이지</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/mypage/main.css">
<link rel="stylesheet" href="/resources/css/mypage/commons/header.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		<div class="wrap">
			<%@include file="/WEB-INF/view/mypage/commons/header.jsp" %>
			
			<div class="main_wrapper">
				<div class="main_wrap">
				  <div class="member_info_wrap">
				  
				  	<div class="member_info_name">
				  		<img src="/resources/img/basicmember.png" class="member_info_img"> ${member.memberName}<span>(${member.memberNickname})</span>
				  	</div>
				  	<div class="member_info_level_wrap">
				  		<div class="member_info_level">
				  			<c:choose>
							    <c:when test="${member.memberLevel == 'VIP'}">
							        <img src="/resources/img/level/VIP.png" class="member_info_level_img" />
							    </c:when>
							    <c:when test="${member.memberLevel == 'Gold'}">
							        <img src="/resources/img/level/Gold.png" class="member_info_level_img" />
							    </c:when>
							    <c:when test="${member.memberLevel == 'Silver'}">
							        <img src="/resources/img/level/Silver.png" class="member_info_level_img" />
							    </c:when>
							    <c:when test="${member.memberLevel == 'Bronze'}">
							        <img src="/resources/img/level/Bronze.png" class="member_info_level_img" />
							    </c:when>
							    <c:otherwise>
							        <img src="/resources/img/level/Default.png" class="member_info_level_img" />
							    </c:otherwise>
							</c:choose>
				  			등급: ${member.memberLevel}
				  		</div>
				  	</div>
				  	
				  	<div class="member_level_bar_wrap">
				  		
				  	</div>
				  </div> 
				  <br><h3>실시간 거래정보</h3>
				  <div class="content_wrap">
				<div class="goods-list">
				 <c:if test="${empty goodsInfo}">거래 정보가 없습니다.</c:if>
				    <c:forEach var="item" items="${goodsInfo}">
				   
				        <div class="goods-card" onclick="moveForm.find('input[name=goodsId]').remove(); moveForm.append('<input type=hidden name=goodsId value=${item.goodsId}>'); moveForm.attr('action','/trade/detail'); moveForm.submit();" style="cursor:pointer;">
				        <div id="uploadResult_${item.goodsId}">
				
						</div>
				        	No. ${item.goodsId}
				            <h3>제목: ${item.title}</h3>
				            <p>가격: <fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/>원</p>
				            <p>판매자: ${item.memberNickname}</p>
				            <c:choose>
				            	<c:when test="${item.status == 0}">
				            		<p class="status_selling">상태: 판매중</p>
				            	</c:when>
				            	<c:when test="${item.status==1}">
				            		<p class="status_trading">상태: 거래진행중</p>
				            	</c:when>
				            	<c:when test="${item.status==2}">
				            		<p class="status_deliverling">상태: 배송중</p>
				            	</c:when>
				            	<c:when test="${item.status==3}">
				            		<p class="status_finish">상태: 배송완료 </p>
				            	</c:when>
				            	<c:when test="${item.status==4}">
				            		<p class="status_trade_end">상태: 구매자 거래 완료 </p>
				            	</c:when>
				            	<c:when test="${item.status==5}">
				            		<p class="status_trade_end">상태: 거래 완료 </p>
				            	</c:when>
				            </c:choose>
				        </div>
				    </c:forEach>
				</div>
				  
				</div>
			</div>
			
			</div>
		
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
	
</body>
</html>