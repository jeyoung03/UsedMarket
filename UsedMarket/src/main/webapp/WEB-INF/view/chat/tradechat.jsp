<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>거래 채팅</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/chat/tradechat.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		<div class="wrap">
			<h2>상품번호 ${goodsId} 채팅방</h2>
		<div id="chatArea">
		   <%@include file="/WEB-INF/view/chat/chatHistory.jsp"%>
		</div>
			
		<!-- 메시지 입력 폼 -->
    <form action="/chat/send" method="post">
        <input type="hidden" name="goodsId" value="${goodsId}" />
        <input type="text" name="message" placeholder="메시지를 입력하세요" size="40" />
        <input type="hidden" name="sender" value="${member.memberNickname}">
        <button type="submit">전송</button>
    </form>
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
<script>
	setInterval(function(){
		$.ajax({
			url: "/chat/history",
			type: "GET",
			data: {goodsId: "${goodsId}"},
			success: function(data) {
				${"#chatArea"}.html(data)
			}
			
		});
	},2000);
	
	 $("#chatForm").submit(function(e){
	        e.preventDefault(); // 기본 submit 막기
	        $.ajax({
	            url: "/chat/send",
	            type: "POST",
	            data: $(this).serialize(),
	            success: function() {
	                $("input[name='message']").val(""); // 입력창 비우기
	            }
	        });
	    });
</script>
</html>