<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>관리자</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/admin/main.css">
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
					<h3>공지사항 보기</h3>
						<div class="notion_wrap">
				<table>
				  <thead>
				    <tr>
				      <th class="notion_line">번호</th>
				      <th class="notion_title">제목</th>
				      <th>작성자</th>
				      <th>작성일</th>
				      <th>수정일</th>
				    </tr>
				  </thead>
				  <tbody>
				  <c:forEach var="adminpost" items="${adminpostlist}">
				    <tr onclick="moveForm.find('input[name=postId]').remove(); moveForm.append('<input type=hidden name=postId value=${adminpost.postId}>'); moveForm.attr('action','/notion/detail'); moveForm.submit();" style="cursor:pointer;">
				        <td class="notion_line">${adminpost.postId}</td>
				        <td class="notion_title">${adminpost.title}</td>
				        <td>${adminpost.memberNickname}</td>
				        <td>${adminpost.created_At.toString().replace('T', ' ').substring(0, 16)}</td>
				        <td>${adminpost.updated_At.toString().replace('T', ' ').substring(0, 16)}</td>
				    </tr>
					</c:forEach>
				  </tbody>
				</table>
			</div>
<!-- 페이지 이동 인터페이스 영역 -->
                    <div class="pageMaker_wrap" >
                    
	                    <ul class="pageMaker">
	                    
	                    	<!-- 이전 버튼 -->
	                    	<c:if test="${pageMaker.prev}">
	                    		<li class="pageMaker_btn prev">
	                    			<a href="${pageMaker.pageStart - 1}">이전</a>
	                    		</li>
	                    	</c:if>
	                    	
	                    	<!-- 페이지 번호 -->
	                    	<c:forEach begin="${pageMaker.pageStart}" end="${pageMaker.pageEnd}" var="num">
	                    		<li class="pageMaker_btn ${pageMaker.cri.pageNum == num ? "active":""}">
	                    			<a href="${num}">${num}</a>
	                    		</li>
	                    	</c:forEach>
	                    	
	                    	<!-- 다음 버튼 -->
	                    	<c:if test="${pageMaker.next}">
	                    		<li class="pageMaker_btn next">
	                    			<a href="${pageMaker.pageEnd + 1 }">다음</a>
	                    		</li>
	                    	</c:if>
	                    	
	                    </ul>
					</div>
				</div>
	                    
		</div>
		
                    </div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
	
	 <form id="moveForm" method="get">
	 	<input type="hidden" name="pageNum" value="${pageMaker.cri.pageNum}">
		<input type="hidden" name="amount" value="${pageMaker.cri.amount}">
		<input type="hidden" name="keyword" value="${pageMaker.cri.keyword}">
     </form>
</body>
<script>

let moveForm = $("#moveForm");
$(".pageMaker_btn a").on("click", function(e){
    
    e.preventDefault();
    
    moveForm.find("input[name='pageNum']").val($(this).attr("href"));
    
    moveForm.submit();
});


</script>
</html>