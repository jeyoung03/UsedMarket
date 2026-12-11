<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<div class="header_wrap">
	<div class="mypage_wrap">
		<div class="mypage_name">
			마이페이지
		</div>
		<ul class="mypage_content_list">
			<li><a href="/mypage/main">마이페이지</a></li>
			<li><a href="#" id="logout">로그아웃</a></li>
		</ul>
	</div>
	
	<hr class="header_hr">
	
	<div class="activity_wrap">
		<div class="activity_name">
			활동정보
		</div>
		
		<ul class="activity_content_list">
			<li><a href="/mypage/buyinfo">구매정보</a></li>
			<li><a href="/mypage/sellinfo">판매정보</a></li>
		</ul>
	</div>
	
	<hr class="header_hr">
	
	<div class="myinfo_wrap">
		<div class="myinfo_name">
			내 정보
		</div>
		
		<ul class="myinfo_content_list">
			<li><a href="/mypage/update">개인정보수정</a></li>
			<li>회원탈퇴</li>
		</ul>
	</div>
	
	<hr class="header_hr">
</div>

<script>
	$(document).ready(function(){
		$("#logout").on("click",function(e){
			if(confirm("정말 로그아웃하시겠습니까?")){
				window.location.href ="/member/logout";
				alert("로그아웃 되었습니다.");
			} 
		});
	})
</script>