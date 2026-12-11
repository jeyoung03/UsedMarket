<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>상품 등록</title>
<link rel="stylesheet" href="/resources/css/commons/top_gnb.css">
<link rel="stylesheet" href="/resources/css/commons/footer.css">
<link rel="stylesheet" href="/resources/css/trade/sells.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
		<%@include file="/WEB-INF/view/commons/top_gnb.jsp" %>
		<div class="wrap">
			<form id="goods_sells_form" method="POST">
				<div class="title_wrap">
					<div class="title_name">
						제목
					</div>
					<div class="title_input_wrap">
						<input type="text" class="title_input" name="title">
					</div>
				</div>
				
				<div class="seller_wrap">
					<div class="seller_name">
						판매자: <input type="text" class="seller_input" value="${member.memberId}" readonly="readonly" name="seller">
					</div>
				
				</div>
				
				<div class="image_wrap">
					<div class="image_name">
						이미지
					</div>
					<div class="image_input_wrap">
						<input type="file" name="image" accept="image/*" class="image_input" multiple>
						<div id="uploadResult">
							
						</div>
					</div>
				</div>
				
				
				
				<div class="price_wrap">
					<div class="price name0">
						가격: <div class="price_input_wrap">
							<input type="number" class="price_input" name="price">
						</div> 
					</div>
				</div>
				
				<div class="region_wrap">
					<div class="region_name">
						지역
					</div>
			
					<div class="region1_input_Wrap">
						<input type="text" class="region1_input" name="region1">
					</div>
					<div class="region2_input_wrap">
						<input type="text" class="region2_input" name="region2">
					</div>
				</div>
				
				
				<div class="goods_content_wrap">
					<div class="godds_content_name">
						상품 설명
					</div>
					
					<div class="goods_contents_input_wrap">
						<textarea class="goods_input" name="content" rows="5" cols="50"></textarea>
					</div>
				</div>
				
				<div class="safe_trade_wrap">
					<div class="safe_trade_checkbox_wrap">
						<input type="checkbox" class="safe_checkbox" name="safe" value="yes"> 안전 거래를 하시겠습니까?
					</div>
				</div>
				
				<span class="warn"> 필수 입력칸을 모두 입력해주세요. </span>
				
				<div class="goods_sells_btn_warp">
					<input type="button" class="goods_sells_btn" value="등록">
				</div>
				</form>
		
		</div>	
		<%@include file="/WEB-INF/view/commons/footer.jsp" %>
	</div>
</body>
<script>

var titleCheck = false;
var priceCheck = false;
var region1Check = false;
var region2Check = false;
var goodsCheck = false;

$(".goods_sells_btn").on("click",function(e){
	var title = $(".title_input").val();
	var price = $(".price_input").val();
	var region1 = $(".region1_input").val();
	var region2 = $(".region2_input").val();
	var goods = $(".goods_input").val();

	e.preventDefault();
	if(title==""){
		$(".title_input").css("border","1px solid red");
		titleCheck = false;
	} else {
		$(".title_input").css("border","1px solid #ccc");
		titleCheck = true;
	}
	
	if(price==""){
		$(".price_input").css("border","1px solid red");
		priceCheck = false;
	} else {
		$(".price_input").css("border","1px solid #ccc");
		priceCheck = true;
	}
	
	if(region1==""){
		$(".region1_input").css("border","1px solid red");
		region1Check = false;
	} else {
		$(".region1_input").css("border","1px solid #ccc");
		region1Check = true;
	}
	
	if(region2==""){
		$(".region2_input").css("border","1px solid red");
		region2Check = false;
	} else {
		$(".region2_input").css("border","1px solid #ccc");
		region2Check = true;
	}
	
	if(goods==""){
		$(".goods_input").css("border","1px solid red");
		goodsCheck = false;
	} else {
		$(".goods_input").css("border","1px solid #ccc");
		goodsCheck = true;
	}
	
	if(title&&price&&region1&&region2&&goods){
		$(".warn").css("display","none");
		$("#goods_sells_form").attr("action","/trade/sells")
		$("#goods_sells_form").submit();
	} else {
		$(".warn").css("display","block");
	}
	
});


//이미지 업로드
$("input[type='file']").on("change",function(e){
	
	/* 이미지 존재시 삭제 */
	if($(".imgDeleteBtn").length > 0){
		deleteFile();
	}
	
	let formData = new FormData();
	let fileInput = $("input[name='image']");
	let fileList = fileInput[0].files;
	
	for(let i=0;i<fileList.length; i++){
		let fileObj = fileList[i];
		
		if(!fileCheck(fileObj.name, fileObj.size)){
			return false;
		}
	}
	
	for(let i = 0; i < fileList.length; i++){
		formData.append("uploadFile", fileList[i]);
	}
	
	$.ajax({
		url: '/trade/uploadAjaxAction',
		processData: false,
		contentType: false,
		data: formData,
		type: 'POST',
		dataType: 'json',
		success: function(result){
			console.log(result);
			showUploadImage(result);
		},
		error: function(result){
			alert("이미지 파일이 아닙니다.");
		}
		
	});
});

let regex = new RegExp("(.*?)\.(jpg|png)$");
let maxSize = 4000000;

function fileCheck(fileName, fileSize){
	if(fileSize>= maxSize){
		alert("사진의 크기가 너무 큽니다.");
		return false;
	}
	
	if(!regex.test(fileName)){
		alert("해당 종류의 파일은 업로드할 수 없습니다.");
		return false;
	}
	
	return true;
}

function showUploadImage(uploadResultArr){
if(!uploadResultArr || uploadResultArr.length == 0){return}
	
	let uploadResult = $("#uploadResult");
	let obj = uploadResultArr[0];
	
	let str = "";
	
	let fileCallPath = obj.uploadPath.replace(/\\/g, '/') + "/s_" + obj.uuid + "_" + encodeURIComponent(obj.fileName);

	str += "<div id='result_card'>";
	str += "<img src='/trade/display?fileName=" + fileCallPath +"'>";
	str += "<div class='imgDeleteBtn' data-file='" + fileCallPath + "'>x</div>";
	str += "<input type='hidden' name='imageList[0].fileName' value='"+ obj.fileName +"'>";
	str += "<input type='hidden' name='imageList[0].uuid' value='"+ obj.uuid +"'>";
	str += "<input type='hidden' name='imageList[0].uploadPath' value='"+ obj.uploadPath +"'>";	
	str += "</div>";
	
	uploadResult.append(str);     
}

/* 파일 삭제 메서드 */
function deleteFile(){
	
	let targetFile = $(".imgDeleteBtn").data("file");
	
	let targetDiv = $("#result_card");
	
	$.ajax({
		url: '/trade/deleteFile',
		data : {fileName : targetFile},
		dataType : 'text',
		type : 'POST',
		success : function(result){
			console.log(result);
			
			targetDiv.remove();
			$("input[type='file']").val("");
			
		},
		error : function(result){
			console.log(result);
			
			alert("파일을 삭제하지 못하였습니다.")
		}
	});
}

/* 이미지 삭제 버튼 동작 */
$("#uploadResult").on("click", ".imgDeleteBtn", function(e){
	
	deleteFile();
	
});
</script>
</html>