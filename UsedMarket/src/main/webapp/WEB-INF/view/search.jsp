<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="/resources/css/search.css">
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
			<div class="content_wrap">
				<div class="goods-list">
				    <c:forEach var="item" items="${goodsInfo}">
				        <div class="goods-card" onclick="moveForm.find('input[name=goodsId]').remove(); moveForm.append('<input type=hidden name=goodsId value=${item.goodsId}>'); moveForm.attr('action','/trade/detail'); moveForm.submit();" style="cursor:pointer;">
				        <div id="uploadResult_${item.goodsId}">
				
						</div>
				        	No. ${item.goodsId}
				            <h3>제목: ${item.title}</h3>
				            <p>가격: <fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/>원</p>
				            <p>판매자: ${item.memberNickname}</p>
				            <c:choose>
				            	<c:when test="${item.status == 0}">
				            		<p class="status_selling">상태: 판매중</p>
				            	</c:when>
				            	<c:when test="${item.status==1}">
				            		<p class="status_trading">상태: 거래진행중</p>
				            	</c:when>
				            	<c:when test="${item.status==2}">
				            		<p class="status_deliverling">상태: 배송중</p>
				            	</c:when>
				            	<c:when test="${item.status==3}">
				            		<p class="status_finish">상태: 배송완료 </p>
				            	</c:when>
				            	<c:when test="${item.status==4}">
				            		<p class="status_trade_end">상태: 구매자 거래 완료 </p>
				            	</c:when>
				            	<c:when test="${item.status==5}">
				            		<p class="status_trade_end">상태: 거래 완료 </p>
				            	</c:when>
				            </c:choose>
				        </div>
				    </c:forEach>
				</div>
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
$(".move").on("click",function(e){
	e.preventDefault();
	moveForm.find("input[name='postId']").remove();
	moveForm.append("<input type='hidden' name='postId' value='"+ $(this).attr("href")+ "'>");
	moveForm.attr("action", "/notion/detail");
	moveForm.submit();
})

<c:forEach var="item" items="${goodsInfo}">
    $.getJSON("/getAttachList", {goodsId : '${item.goodsId}'}, function(arr){   
        let uploadResult = $("#uploadResult_${item.goodsId}");
        if(arr.length === 0){
            let str = "<div id='result_card'><img src='/resources/img/goodsNoImage.png'></div>";
            uploadResult.html(str); 
            return;
        }

        let obj = arr[0];   
        let fileCallPath = encodeURIComponent(obj.uploadPath.replace(/\\/g, "/") + "/s_" + obj.uuid + "_" + obj.fileName);

        let str = "<div id='result_card' data-path='" + obj.uploadPath + "' data-uuid='" + obj.uuid + "' data-filename='" + obj.fileName + "'>";
        str += "<img src='/display?fileName=" + fileCallPath +"'>";
        str += "</div>";        

        uploadResult.html(str);                     
    }); 
</c:forEach>

</script>
</html>