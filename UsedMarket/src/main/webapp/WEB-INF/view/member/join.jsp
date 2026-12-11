<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>회원가입</title>
<link rel="stylesheet" href="/resources/css/member/join.css">
<script
  src="https://code.jquery.com/jquery-3.4.1.js"
  integrity="sha256-WpOohJOqMqqyKL9FccASB9O0KwACQJpFTUBLTYOVvVU="
  crossorigin="anonymous"></script>
</head>
<body>
	<div class="wrapper">
	<form id="join_form" method="post">
		<div class="wrap">
			<div class="logo_wrap">
				<a href="/main"><img src="/resources/img/C2CSlogo3.png"></a>
			</div>
			
			<hr class="join_hr">
			
			<div class="id_wrap">
				<div class="id_name">
					아이디
				</div>
				<div class="id_input_wrap">
					<input type="text" class="id_input" name="memberId">
				</div>
				<span class="id_input_re_1">사용 가능한 아이디 입니다.</span>
				<span class="id_input_re_2">아이디가 이미 존재합니다.</span>
			</div>
			
			<div class="pw_wrap">
				<div class="pw_name">
					비밀번호
				</div>
				<div class="pw_input_wrap">
					<input type="password" class="pw_input" name="memberPw">
				</div>
			</div>
			
			<div class="repw_wrap">
				<div class="repw_name">
					비밀번호 재확인
				</div>
				<div class="repw_input_wrap">
					<input type="password" class="repw_input">
				</div>
				<span class="repw_input_re_1">비밀번호가 일치합니다.</span>
				<span class="repw_input_re_2">비밀번호가 일치하지 않습니다.</span>
			</div>
			
			<div class="member_wrap">
				<div class="member_name">
					이름
				</div>
				<div class="member_input_wrap">
					<input type="text" class="member_input" name="memberName">
				</div>
			</div>
			
			<div class="nickname_wrap">
				<div class="nickname_name">
					닉네임
				</div>
				<div class="nickname_input_wrap">
					<input type="text" class="nickname_input" name="memberNickname">
				</div>
			</div>
			
			<div class="mail_wrap">
				<div class="mail_name">
					이메일
				</div>
				<div class="mail_input_wrap">
					<input type="text" class="mail_input" name="memberEmail">
				</div>
				<span class="mail_input_re_1">사용 가능한 이메일 입니다.</span>
				<span class="mail_input_re_2">해당 이메일로 가입된 정보가 이미 존재합니다.</span>
			</div>
			
			<div class="mail_ok_wrap">
				<div class="mail_ok_input_wrap">
					<input type="number" class="mail_ok_input" disabled="disabled">
				</div>
				<div class="mail_ok_btn_wrap">
					<input type="button" class="mail_ok_btn" value="인증번호 전송">
				</div>
			</div>
			
			<div class="clearfix"></div>
			
			<!-- 주소 -->
			<div class="address_wrap">
				<div class="address_name">주소</div>
				<div class="address_input_1_wrap">
					<input class="address_input_1" name="memberAddr1" readonly="readonly" >
				</div>
				<div class="address_btn_wrap">
						<input type="button" class="address_btn" value="주소찾기" onclick="execution_daum_address()">
					</div>
				<div class="clearfix"></div>
				<div class ="address_input_2_wrap">
					<input class="address_input_2" name="memberAddr2" readonly="readonly">
				</div>
				<div class ="address_input_3_wrap">
						<input class="address_input_3" name="memberAddr3" >
				</div>
			
				<span class="warn"><br>필수 입력칸을 모두 입력해주세요.</span>
			</div>
			
			<hr class="join_hr_2">
			
			<div class="member_join_btn_wrap">
				<input type="button" class="member_join_btn" value="가입하기">
			</div>
			
		</div>
		</form>
	</div>
</body>
<script src="https://t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script>
var idCheck = false;
var pwCheck = false;
var repwCheck = false;
var nameCheck = false;
var mailCheck = false;
var addr1Check = false;
var addr2Check = false;
var addr3Check = false;
var idckCheck = false;
var mailckCheck = false;
var nicknameCheck = false;


$(document).ready(function(){
	$(".member_join_btn").on("click",function(){
		//무결성 기본 체크
		var id = $('.id_input').val();
		var pw = $('.pw_input').val();
		var name = $('.member_input').val();
		var mail = $('.mail_input').val();
		var addr1 = $('.address_input_1').val();
		var addr2 = $('.address_input_2').val();
		var addr3 = $('.address_input_3').val();
		var repw = $('.repw_input').val();
		var nickname = $('.nickname_input').val();
		
		if(id==""){
			$(".id_input").css("border","1px solid red")
			idCheck = false;
		} else {
			$(".id_input").css("border","1px solid gray")
			idCheck = true;
		}
		
		if(pw==""){
			$(".pw_input").css("border","1px solid red")
			pwCheck = false;
		} else{
			$(".pw_input").css("border","1px solid gray")
			pwCheck = true;
		} 
		
		if(repw==""){
			$(".repw_input").css("border","1px solid red")
			
		} else{
			$(".repw_input").css("border","1px solid gray")
			
		} 
		
		if(name==""){
			$(".member_input").css("border","1px solid red")
			nameCheck = false;
		} else {
			$(".member_input").css("border","1px solid gray")
			nameCheck = true;
		}
		
		if(mail==""){
			$(".mail_input").css("border","1px solid red")
			mailCheck = false;
		} else {
			$(".mail_input").css("border","1px solid gray")
			mailCheck = true;
		}
		
		if(addr1==""){
			$(".address_input_1").css("border","1px solid red")
			addr1Check = false;
		} else{
			$(".address_input_1").css("border","1px solid gray")
			addr1Check = true;
		}
		if(addr2==""){
			$(".address_input_2").css("border","1px solid red")
			addr2Check = false;
		} else{
			$(".address_input_2").css("border","1px solid gray")
			addr2Check = true;
		}
		if(addr3==""){
			$(".address_input_3").css("border","1px solid red")
			addr3Check = false;
		} else{
			$(".address_input_3").css("border","1px solid gray")
			addr3Check = true;
		}
		
		if(nickname ==""){
			$(".nickname_input").css("border","1px solid red")
			nicknameCheck = false;
		} else {
			$(".nickname_input").css("border","1px solid gray")
			nicknameCheck = true;
		}
			
		if(idCheck&&idckCheck&&repwCheck&&pwCheck&&nameCheck&&mailCheck&&addr1Check&&addr2Check&&addr3Check &&nicknameCheck){
			$('.warn').css("display","none");
			$("#join_form").attr("action","/member/join");
			$("#join_form").submit();
		} else {
			$('.warn').css("display","block");
		}
	});
	
	
	$('.repw_input').on("propertychange change keyup paste input", function(){
		var pw = $('.pw_input').val();
		var repw = $('.repw_input').val();
		if(pw == repw){

		    repwCheck = true;
		    }else{

		   	repwCheck = false;
		    }        
		
	});
	
	
	$('.id_input').on("propertychange change keyup paste input", function(){
		var memberId = $('.id_input').val();
		var data = {memberId : memberId}
		
		$.ajax({
			type: "post",
			url: "/member/memberIdChk",
			data: data,
			success : function(result){
				if(result != 'fail'){
					$('.id_input_re_1').css("display","inline-block");
					$('.id_input_re_2').css("display","none");
					idckCheck = true;
				} else{
					$('.id_input_re_2').css("display","inline-block");
					$('.id_input_re_1').css("display","none");
					idckCheck = false;
				}
			}
		});
	});
	
	
	$('.repw_input').on("propertychange change keyup paste input", function(){
		$('.final_pwck_ck').css('display','none');
		var pw = $('.pw_input').val();
	    var repw = $('.repw_input').val();
		if(pw == repw){
			$('.repw_input_re_1').css('display','block');
		    $('.repw_input_re_2').css('display','none');
		    repwCheck = true;
		    }else{
		    $('.repw_input_re_1').css('display','none');
		    $('.repw_input_re_2').css('display','block');
		    repwCheck = false;
		    }        
		
	});
	
	$('.mail_input').on("propertychange change keyup paste input", function(){
		var memberMail = $('.mail_input').val();
		var data = {memberEmail : memberMail}
		
		$.ajax({
			type: "post",
			url: "/member/memberMailChk",
			data: data,
			success : function(result){
				if(result != 'fail'){
					$('.mail_input_re_1').css("display","inline-block");
					$('.mail_input_re_2').css("display","none");
					$('.mail_input').css("border","1px solid gray");
					mailckCheck = true;
				} else{
					$('.mail_input_re_2').css("display","inline-block");
					$('.mail_input_re_1').css("display","none");
					$('.mail_input').css("border","1px solid red");
					mailckCheck = false;
				}
			}
		});
	});	

});
function execution_daum_address(){
	new daum.Postcode({
		oncomplete: function(data) {
			//팝업에서 검색결과 항목을 클랙했을때 실행할 코드

			// 각 주소의 노출 규칙에 따라 주소를 조합한다.
			                // 내려오는 변수가 값이 없는 경우엔 공백('')값을 가지므로, 이를 참고하여 분기 한다.
			                var addr = ''; // 주소 변수
			                var extraAddr = ''; // 참고항목 변수
			 
			                //사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
			                if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
			                    addr = data.roadAddress;
			                } else { // 사용자가 지번 주소를 선택했을 경우(J)
			                    addr = data.jibunAddress;
			                }
			 
			                // 사용자가 선택한 주소가 도로명 타입일때 참고항목을 조합한다.
			                if(data.userSelectedType === 'R'){
			                    // 법정동명이 있을 경우 추가한다. (법정리는 제외)
			                    // 법정동의 경우 마지막 문자가 "동/로/가"로 끝난다.
			                    if(data.bname !== '' && /[동|로|가]$/g.test(data.bname)){
			                        extraAddr += data.bname;
			                    }
			                    // 건물명이 있고, 공동주택일 경우 추가한다.
			                    if(data.buildingName !== '' && data.apartment === 'Y'){
			                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
			                    }
			                    // 표시할 참고항목이 있을 경우, 괄호까지 추가한 최종 문자열을 만든다.
			                    if(extraAddr !== ''){
			                        extraAddr = ' (' + extraAddr + ')';
			                    }
			                    // 주소변수 문자열과 참고항목 문자열 합치기 (추가항목 데이터 합치기)
			                   	addr += extraAddr;
			                
			                } else {
								addr += ' ';
			                }
			 
			                // 우편번호와 주소 정보를 해당 필드에 넣는다.
			                $(".address_input_1").val(data.zonecode);
			                $(".address_input_2").val(addr);
			                // 커서를 상세주소 필드로 이동한다.
			                $(".address_input_3").attr("readonly",false);
			                $(".address_input_3").focus();
			     
		}
	}).open();
}


	

</script>
</html>