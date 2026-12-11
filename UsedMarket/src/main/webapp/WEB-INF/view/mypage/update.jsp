<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>개인정보수정</title>
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/mypage/update.css">
<link rel="stylesheet" href="/resources/css/mypage/commons/header.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<body>
	<div class="wrapper">
	<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		<div class="wrap">
		<%@include file="/WEB-INF/view/mypage/commons/header.jsp" %>
		<div class="content_wrapper">
				<div class="content_wrap">
					<form id="update_form" method="POST">
						<input type="hidden" name="memberId" value="${member.memberId}">
						<div class="memberName_wrap">
						<span>이름:</span><input type="text" name="memberName" value="${member.memberName}" disabled="disabled" class="memberName_input">
						</div>
						<div class="memberNickname_wrap">
						<span>닉네임 :</span><input type="text" name="memberNickname" class="memberNickname_input">
						</div>
						<span class="warn"><br>필수 입력칸을 모두 입력해주세요.</span>
						<div class="btn_wrap">
							<div class="update_btn_wrap">
								<input type="button" value="전송" class="update_btn">
							</div>	
						</div>
						
					</form>
				</div>
			</div>
		
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
<script>
var nicknameCheck = false;
var nicknameckCheck = false;

$(document).ready(function(){
		$(".update_btn").on("click",function(){
			var nickname = $('.memberNickname_input');
			
			if(nickname.val()==""){
				nickname.css("border","1px solid red")
				nicknameCheck = false;
			} else {
				nickname.css("border","1px solid gray")
				nicknameCheck = true;
			}
			
			if(nicknameCheck&&nicknameckCheck){
				$('.warn').css("display","none");
				$("#update_form").attr("action","/mypage/update");
				$("#update_form").submit();
			} else{
				$('.warn').css("display","block");
			}
		});
	
	
	
	$('.memberNickname_input').on("input", function(){
		var memberNickname = $('.memberNickname_input').val();
		var data = {memberNickname : memberNickname}
		
		$.ajax({
			type: "post",
			url: "/member/memberNicknameChk",
			data: data,
			success : function(result){
				if(result != 'fail'){
					nicknameckCheck = true;
				} else{
					nicknameckCheck = false;
				}
			}
		});
	});

});




</script>
</html>