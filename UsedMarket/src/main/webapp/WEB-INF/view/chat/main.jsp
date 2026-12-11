<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>채팅</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/chat/main.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		
		
		<div class="wrap">
			<h2>내 채팅방 목록</h2>
			<c:if test="${empty chatMap}">
				채팅이 없습니다.

			</c:if>
			<c:forEach var="entry" items="${chatMap}">
			    <div style="border:1px solid #ccc; padding:10px; margin-bottom:15px;">
			        <h3>상품번호 ${entry.key} 채팅방</h3>
			
			        <!-- 채팅 내역 출력 -->
			        <c:forEach var="chat" items="${entry.value}" begin="0" end="0">
			            <p>
			                <strong>${chat.sender}</strong> :
			                ${chat.message}
			                <span style="color:gray; font-size:0.9em;">
			                    (${chat.created_At.toString().replace('T', ' ').substring(0, 16)})
			                </span>
			            </p>
			        </c:forEach>
			
			        <!-- 해당 채팅방으로 이동 -->
			        <a href="/chat/tradechat/${entry.key}">채팅방 들어가기</a>
			    </div>
			</c:forEach>	
					

		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
</html>