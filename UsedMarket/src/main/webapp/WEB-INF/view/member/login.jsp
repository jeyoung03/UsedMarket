<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>로그인</title>
<link rel="stylesheet" href="/resources/css/member/login.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<div class="wrap">
		<form id="login_form" method="POST">
			<div class="logo_wrap">
				<a href="/main"><img src="/resources/img/C2CSlogo3.png"></a>
			</div>
			
			
			<div class="id_wrap">
				<div class="id_input_wrap">
					<input type="text" class="id_input_text" name="memberId"> 
					
				</div>
				
			</div>
			
			<div class="pw_wrap">
				<div class="pw_input_wrap">
					<input type="password" class="pw_input_text" name="memberPw">
				</div>
			</div>
			<c:if test = "${result == 0}">
						<div class ="Login_warn">사용자 ID 또는 비밀번호를 잘못 입력하셨습니다.</div>
					</c:if>
			<div class="saveid_wrap">
				<input type="checkbox" value="true" id="saveId" class="saveId">
				<label for="saveId">아이디 저장</label>
			</div>
			
			<div class="login_btn_wrap">
				<input type="button" class="login_btn" value="로그인">
			</div>
			
			<hr class="login_hr">
			
			<div class="join_btn_wrap">
				<input type="button" class="join_btn" value="회원가입">
			</div>		
			</form>
		</div>
	</div>
</body>
<script>


$(document).ready(function(){
    // 회원가입 버튼
    $(".join_btn").on("click",function(){
        window.location.href ="/member/join";
    });

    // 엔터 입력 시 로그인 버튼 클릭
    $("#login_form").on("keydown",function(e){
        if(e.key === 'Enter'){
            e.preventDefault();
            $(".login_btn").click();
        }
    });

    const idInput = document.querySelector(".id_input_text");
    const checkbox = document.querySelector("#saveId");

    // 페이지 로드 시 저장된 아이디 불러오기
    const savedId = localStorage.getItem('savedId');
    if (savedId) {
        idInput.value = savedId;
        checkbox.checked = true;
    }

    // 로그인 버튼 클릭 처리
    $(".login_btn").on("click", function(e) {
        e.preventDefault();
        $("#login_form").attr("action", "/member/login");
        $("#login_form").submit();

        // 아이디 저장 처리
        const id = idInput.value;
        if (checkbox.checked) {
            localStorage.setItem("savedId", id);
        } else {
            localStorage.removeItem("savedId");
        }
    });
});

</script>
</html>	