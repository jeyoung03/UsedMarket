<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>관리자 게시글 작성</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/admin/post.css">
<link rel="stylesheet" href="/resources/css/admin/commons/header.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		<div class="wrap">
			<%@include file="/WEB-INF/view/admin/commons/header.jsp" %>
			<div class="content_wrapper">
				<div class="content_wrap">
					<h3>게시글 작성</h3>
					<form id="content_form" method="POST">
					<div class="title_wrap">
						<div class="title_name">
							제목
						</div>
						<div class="title_input_wrap">
							<input type="text" class="title_input" name="title">
						</div>
						
						<div class="contentd_wrap">
							<div class="contentd_name">
								작성 내용
							</div>
							<div class="contentd_input_wrap">
								<textarea class="contentd_input" name="content" rows="5" cols="50"></textarea>
							</div>
						</div>
						
						<span class="warn">
							필수 입력칸을 모두 입력해주세요.
						</span>
						
						<hr class="post_hr">
						
						<div class="contentd_btn_wrap">
							<input type="button" class="contentd_btn" value="작성">
						</div>
					</div>
					<input type="hidden" value="${member.memberId}" name="memberId">
					</form>
				</div>
			</div>
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
<script>
	$(document).ready(function(){
		var titleCheck = false;
		var contentdCheck = false;
		
		$(".contentd_btn").on("click",function(e){
			e.preventDefault();
			
			var title = $(".title_input");
			var contentd = $(".contentd_input")
			
			if(title.val()==""){
				title.css("border","1px solid red");
				titleCheck = false;
			} else{
				title.css("border","1px solid #ccc");
				titleCheck = true;
			}
			
			if(contentd.val()==""){
				contentd.css("border","1px solid red");
				contentdCheck = false;
			} else {
				contentd.css("border","1px solid #ccc");
				contentdCheck = true;
			}
			
			if(titleCheck && contentdCheck){
				if(confirm("작성하시겠습니까?")){
					$(".warn").css("display","none");
					$("#content_form").attr("action","/admin/post")
					$("#content_form").submit();
					alert("작성완료되었습니다.");
				} 
			}else {
				$(".warn").css("display","block");
			}
			
		});
	});
</script>
</html>