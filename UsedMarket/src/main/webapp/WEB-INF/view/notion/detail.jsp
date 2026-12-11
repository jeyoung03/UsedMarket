<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>공지사항</title>
<link rel="stylesheet" href="/resources/css/main.css">
<link rel="stylesheet" href="/resources/css/notion/detail.css">
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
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
			<div class="title_wrap">
				<div class="title_name">
					제목: ${adminpost.title}
				</div>
			</div>
				
				<div class="memberNickname_wrap">
					<div class="memberNickname_name">
						작성자: ${adminpost.memberNickname}
					</div>
				</div>
				
				<div class="updated_At_wrap">
					<div class="updated_At_name">
						최종작성일: ${adminpost.updated_At.toString().replace('T', ' ').substring(0, 16)}
					</div>
				</div>
				
				<div class="contentd_wrap">
					<textarea class="contentd_input" name="content" rows="5" cols="50" readonly="readonly">${adminpost.content}</textarea>
				</div>
				
				<div class="btn_wrap">
					<div class="list_btn_wrap">
						<input type="button" value="목록" class="list_btn">
					</div>
					<c:if test="${member.memberRole == 'ADMIN'}">
					<div class="delete_btn_wrap">
						<input type="button" value="삭제" class="delete_btn">
					</div>
					
					
					<div class="modify_btn_wrap">
						<input type="button" value="수정" class="modify_btn">
					</div>
					</c:if>
				</div>
				
		
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>

<form id="moveform">
	
</form>

<script>
	$(document).ready(function(){
		$(".delete_btn").on("click",function(e){
			e.preventDefault();
			
			if(confirm("정말 삭제하시겠습니까?")){
				let moveForm = $("#moveform");
		    	moveForm.find("input[name='postId']").remove();
		    	let postId = '${adminpost.postId}';
		    	moveForm.append("<input type='hidden' name='postId' value='"+ postId + "'>");
		    	moveForm.attr("action","/notion/notionDelete");
		    	moveForm.attr("method","POST");
		    	moveForm.submit();
		    	alert("삭제가 완료되었습니다.");
			}
		});
		
		$(".list_btn").on("click",function(e){
			let moveForm = $("#moveform");
			moveForm.attr("action","/notion/list");
			moveForm.attr("method","GET");
			moveForm.submit();
		});
		
		$(".modify_btn").on("click",function(e){
			let moveForm = $("#moveform");
			moveForm.find("input[name='postId']").remove();
			let postId = '${adminpost.postId}';
			moveForm.append("<input type='hidden' name='postId' value='"+postId+"' >");
			let memberId = '${member.memberId}';
			moveForm.append("<input type='hidden' name='memberId' value='"+memberId+"'>");
			moveForm.attr("action","/admin/modify");
			moveForm.attr("method","GET");
			moveForm.submit();
		});
	});
</script>

</html>	