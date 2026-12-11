<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>상품 등록</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/trade/detail.css">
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
				<label>제목: ${goodsInfo.title}</label> 
			</div>
			
			<div class="seller_wrap">
				<label>판매자: ${goodsInfo.memberNickname}</label>
				<c:if test="${goodsInfo.buyer eq member.memberId}"><br>현재 사용자님과 거래중입니다.</c:if>
			</div>
			
			<div id="uploadResult">
				
			</div>
			
			
			
			<div class="price_wrap">
				<label>가격: ${goodsInfo.price}</label>
			</div>
			
			<div class="contentd_wrap">
				<label>설명</label><br>
				${goodsInfo.content}
			</div>
			
			<div class="seller_region_wrap">
				<label>위치</label><br>
				${goodsInfo.region1}<br>
				${goodsInfo.region2}
			</div>
			
			
			<div class="btn_wrap">
			
				<div class="list_btn_wrap">
					<input type="button" value="목록" class="list_btn" onclick="location.href='/trade/list'">
				</div>
				
				<div class="buyer_btn_wrap">
					<c:choose>
						<c:when test="${goodsInfo.seller != member.memberId}">
							<c:choose>	
								
								
								<c:when test="${goodsInfo.status==0}">
									<input type="button" value="거래신청" class="seller_btn" id="trade_btn">
								</c:when>
								
								<c:when test="${goodsInfo.status==2}">
									<input type="button" value="배송확인" class="seller_btn" id="ship_confirm_btn">
								</c:when>
								
								<c:when test="${goodsInfo.status==3}">
									<input type="button" value="거래완료" class="buyer_btn" id="buyer_trade_confirm_btn">
								</c:when>
							</c:choose>
						</c:when>
					</c:choose>
				</div>
				
				<div class="seller_btn_wrap">
					<c:choose>
						<c:when test="${goodsInfo.seller == member.memberId}">
							<c:choose>
								<c:when test="${goodsInfo.status==0}">
									<input type="button" value="삭제" class="buyer_btn" id="delete_btn">
								</c:when>
								
								<c:when test="${goodsInfo.status==1}">
									<input type="button" value="배송" class="buyer_btn" id="ship_btn">
								</c:when>
								
								<c:when test="${goodsInfo.status==4}">
									<input type="button" value="거래완료" class="seller_btn" id="seller_trade_confirm_btn">
								</c:when>
							</c:choose>
						</c:when>
					</c:choose>
				</div>
				
				
					
			</div>

			
						
			
		
		</div>	
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
	
	<form id="moveform" method="get"></form>
</body>
<script>
    /* 이미지 정보 호출 */
    let goodsId = '${goodsInfo.goodsId}';
    let uploadResult = $("#uploadResult");

    $.getJSON("/trade/getAttachList", {goodsId : goodsId}, function(arr){   
        if(arr.length === 0){
            let str = "<div id='result_card'><img src='/resources/img/goodsNoImage.png'></div>";
            uploadResult.html(str); 
            return;
        }

        let obj = arr[0];   
        let fileCallPath = encodeURIComponent(obj.uploadPath + "/" + obj.uuid + "_" + obj.fileName);

        let str = "<div id='result_card' data-path='" + obj.uploadPath + "' data-uuid='" + obj.uuid + "' data-filename='" + obj.fileName + "'>";
        str += "<img src='/trade/display?fileName=" + fileCallPath +"'>";
        str += "</div>";        

        uploadResult.html(str);                     
    }); 
    
    let moveForm = $("#moveform");
    $(".move").on("click",function(e){
    	moveForm.attr("action", "/notion/list");
    	moveForm.submit();
    })
    
    
    /* 거래신청 버튼 클릭 */
$("#trade_btn").on("click", function() {
    let goodsId  = '${goodsInfo.goodsId}';
    let price    = '${goodsInfo.price}';
    let itemName = '${goodsInfo.title}';

    $.ajax({
        url  : "/pay/ready",
        type : "POST",
        data : {
            goodsId  : goodsId,
            price    : price,
            itemName : itemName
        },
        success: function(res) {
            window.location.href = res.next_redirect_pc_url;
        },
        error: function() {
            alert("결제 준비 중 오류가 발생했습니다.");
        }
    });
});
    
  //상품 삭제
$(document).ready(function(){
	$("#delete_btn").on("click",function(e){
		if(confirm("정말 삭제하시겠습니까?")){
			let moveForm = $("#moveform");
	    	moveForm.find("input[name='goodsId']").remove();
	    	let goodsId = '${goodsInfo.goodsId}';
	    	moveForm.append("<input type='hidden' name='goodsId' value='"+ goodsId + "'>");
	    	moveForm.attr("action","/trade/deleteGoods");
	    	moveForm.attr("method","POST");
	    	moveForm.submit();
	    	alert("삭제가 완료되었습니다.");
		}
    });
	
	$("#ship_btn").on("click",function(e){
		if(confirm("배송을 보내셨습니까?")){
			let moveForm = $("#moveform");
	    	moveForm.find("input[name='goodsId']").remove();
	    	let goodsId = '${goodsInfo.goodsId}';
	    	moveForm.append("<input type='hidden' name='goodsId' value='"+ goodsId + "'>");
	    	moveForm.append("<input type='hidden' name='status' value='"+ 2 + "'>");
	    	moveForm.attr("action","/pay/ship");
	    	moveForm.attr("method","POST");
	    	moveForm.submit();
	    	alert("배송 확인까지 기다려주세요.");
		}
	});
	
	$("#ship_confirm_btn").on("click",function(e){
		if(confirm("상품을 받으셨습니까?")){
			let moveForm = $("#moveform");
	    	moveForm.find("input[name='goodsId']").remove();
	    	let goodsId = '${goodsInfo.goodsId}';
	    	moveForm.append("<input type='hidden' name='goodsId' value='"+ goodsId + "'>");
	    	moveForm.append("<input type='hidden' name='status' value='"+ 3 + "'>");
	    	moveForm.attr("action","/pay/shipconfirm");
	    	moveForm.attr("method","POST");
	    	moveForm.submit();
	    	alert("배송 확인이 완료되었습니다.");
		}
	});
	
	$("#buyer_trade_confirm_btn").on("click",function(e){
		if(confirm("구매자 거래를 완료하시겠습니까?")){
			let moveForm = $("#moveform");
	    	moveForm.find("input[name='goodsId']").remove();
	    	let goodsId = '${goodsInfo.goodsId}';
	    	moveForm.append("<input type='hidden' name='goodsId' value='"+ goodsId + "'>");
	    	moveForm.append("<input type='hidden' name='status' value='"+ 4 + "'>");
	    	moveForm.attr("action","/pay/buyertrade");
	    	moveForm.attr("method","POST");
	    	moveForm.submit();
	    	alert("판매자가 거래가 완료되기 까지 기다려주세요.");
		}
	});
	
	$("#seller_trade_confirm_btn").on("click",function(e){
		if(confirm("거래를 완료하시겠습니까?")){
			let moveForm = $("#moveform");
	    	moveForm.find("input[name='goodsId']").remove();
	    	let goodsId = '${goodsInfo.goodsId}';
	    	moveForm.append("<input type='hidden' name='goodsId' value='"+ goodsId + "'>");
	    	moveForm.append("<input type='hidden' name='status' value='"+ 5 + "'>");
	    	moveForm.attr("action","/pay/sellertrade");
	    	moveForm.attr("method","POST");
	    	moveForm.submit();
	    	alert("거래가 완전히 완료되었습니다.");
		}
	});

});
  
	   

 


</script>
</html>