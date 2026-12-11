<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>게시글 수정</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css//admin/commons/header.css">
<link rel="stylesheet" href="/resources/css/admin/adminstration.css">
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
			<h3>유저 관리</h3>
				<div class="content_wrap">
					<form id="contentForm" method="POST">
					<table>
						<thead>
							<tr>
								<th>아이디</th>
								<th>이름</th>
								<th>닉네임</th>
								<th>등급</th>
								<th>역할</th>
								<th>상태</th>
							</tr>
						</thead>
						<tbody>
						<c:forEach var="memberlist" items="${memberlist}">
							<tr>
								<td>${memberlist.memberId}</td>
								<td>${memberlist.memberName}</td>
								<td>${memberlist.memberNickname}</td>
								<td>
									<select name="memberLevel" data-original="${memberlist.memberLevel}">
										<option value="BRONZE" ${memberlist.memberLevel eq 'BRONZE' ? 'selected': ''}>BRONZE</option>
										<option value="SILVER" ${memberlist.memberLevel eq 'SILVER' ? 'selected': ''}>SILVER</option>
										<option value="GOLD" ${memberlist.memberLevel eq 'GOLD' ? 'selected': ''}>GOLD</option>
										<option value="VIP" ${memberlist.memberLevel eq 'VIP' ? 'selected': ''}>VIP</option>
									</select>	
								</td>
								<td>
									<select name="memberRole" data-original="${memberlist.memberRole}">
										<option value="ADMIN" ${memberlist.memberRole eq 'ADMIN' ? 'selected': ''}>ADMIN</option>
										<option value="USER" ${memberlist.memberRole eq 'USER' ? 'selected': ''}>USER</option>
									</select>	
								</td>
								<td>
									<select name="status"  data-original="${memberlist.status}">
										<option value="1" ${memberlist.status == 1 ? 'selected': ''}>활성화</option>
										<option value="0" ${memberlist.status == 0 ? 'selected': ''}>비활성화</option>
									</select>	
								</td>
								<input type="hidden" value="${memberlist.memberId}" name="memberId">	
							</tr>
							
						</c:forEach>
						</tbody>
					</table>		
					
					</form>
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
                    
                    <div class="btn_wrap">
                    	<input type="button" value="관리" class="adminstration_btn">
                    </div>
                   
			</div>
		</div>
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
<form id="moveForm" method="get">
	 	<input type="hidden" name="pageNum" value="${pageMaker.cri.pageNum}">
		<input type="hidden" name="amount" value="${pageMaker.cri.amount}">
		<input type="hidden" name="keyword" value="${pageMaker.cri.keyword}">
     </form>
<script>
let moveForm = $("#moveForm");
let contentForm = $("#contentForm")
$(".pageMaker_btn a").on("click", function(e){
    
    e.preventDefault();
    
    moveForm.find("input[name='pageNum']").val($(this).attr("href"));
    
    moveForm.submit();
});

$(".adminstration_btn").on("click", function(e){
    e.preventDefault();
    let idx = 0;
    $("#contentForm tr").each(function(){
        let memberId = $(this).find("input[name='memberId']").val();
        let role = $(this).find("select[name='memberRole']").val();
        let status = $(this).find("select[name='status']").val();
        let level = $(this).find("select[name='memberLevel']").val();
        let originalRole = $(this).find("select[name='memberRole']").data("original");
        let originalStatus = $(this).find("select[name='status']").data("original");
        let originalLevel = $(this).find("select[name='memberLevel']").data("original");

        if(role !== originalRole || status != originalStatus || level !=originalLevel){
        	$("#contentForm").append(
        		    '<input type="hidden" name="updateList[' + idx + '].memberId" value="' + memberId + '">' +
        		    '<input type="hidden" name="updateList[' + idx + '].memberRole" value="' + role + '">' +
        		    '<input type="hidden" name="updateList[' + idx + '].status" value="' + status + '">' +
        		    '<input type="hidden" name="updateList[' + idx + '].memberLevel" value="' + level + '">'
        		);


            idx++;
        }
    });
    if(confirm("변경 하시겠습니까?")){
    	$("#contentForm").attr("action","/admin/adminstration");
        $("#contentForm").attr("method","POST");
        $("#contentForm").submit();
    }
    
});

</script>
</html>