<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>자유시장, 차단계정</title>
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
차단되었습니다.

<div class="logout_wrap">
	<a href="#" id="logout">로그아웃</a>
</div>

</body>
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
</html>