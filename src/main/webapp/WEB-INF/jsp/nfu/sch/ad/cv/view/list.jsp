<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%

	//모바일기기체크
	String useBrowser = request.getHeader("User-Agent"); 
	String [] arr_browser = {"iPhone","iPod","Android","iPad","IEMobile","Mobile","lgtelecom","PPC","LG","MOT","SAMSUNG","SonyEricsson","Windows CE"};
	boolean mobileAT = false;
	for(int i=0; i < arr_browser.length; i++)
	{
		if(useBrowser != null){
			if(useBrowser.indexOf(arr_browser[i]) > -1)
			{
				mobileAT = true;
				
			}
		}
	}
	String ssoDomain = "http://helpsc.cne.go.kr/cv/cvplView/";
	String ssoDomains = "https://helpsc.cne.go.kr/cv/cvplView/";
%>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<title>회원정보변경신청 :: 통합로그인</title>
		
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default_new.css">
		
		<script type="text/javascript">
			function goDiv(type) {
				if(type == "general") {
					document.getElementById("minwon_organ_div").style.display = "none";
					document.getElementById("minwon_general_div").style.display = "block";
				}
				if(type == "organ") {
					document.getElementById("minwon_general_div").style.display = "none";
					document.getElementById("minwon_organ_div").style.display = "block";
				}
			}
		</script>
	</head>
	<body id="ft12">
		<div class="tit">통합로그인 회원정보 변경 신청</div>
		<div class="mgt80"></div>
		<!-- minwon_wrap --> 
		<div class="minwon_wrap">
		
		<div class="minwon_gubun" id="minwon_gubun_div">
			<div id="gubun_tableWrap">
				<table>
					<caption>통합로그인 회원정보 변경 신청에 대한 일반회원 정보변경 신청 또는 기관회원 정보변경 신청에 대한  신청이 기능을 제공합니다.</caption>
					<tbody><tr>
						<td class="td_pr"><button class="change_btn" type="button" onclick="javascript:goDiv('general');" title="일반회원 정보 변경 신청(비밀번호, 성명, 생년월일 등)">일반회원 정보 변경 신청<br>(비밀번호, 성명, 생년월일 등)</button></td>
						<td class="td_pl">
						<% if (mobileAT) { %>
							<button class="change_btn" type="button" onclick="javascript:alert('모바일에서는 지원되지 않습니다.');" title="기관회원 정보 변경 신청(기관아이디 비밀번호 변경)">기관회원 정보 변경 신청<br>(기관아이디 비밀번호 변경)</button>
						<% } else { %>
							<button class="change_btn" type="button" onclick="javascript:goDiv('organ');" title="기관회원 정보 변경 신청(기관아이디 비밀번호 변경)">기관회원 정보 변경 신청<br>(기관아이디 비밀번호 변경)</button>
						<% } %>
						</td>
					</tr>
				</tbody></table>
			</div>
		</div>
		
		<div class="mgt40"></div>
		<div class="minwon_gubun" id="minwon_general_div" style="display: none;">
			<div id="select_tableWrap">
				<ul>
					<li>
						<button class="change_btn" type="button" onclick="location.href='<%=ssoDomains%>passwd.do'" title="비밀번호 변경">비밀번호 변경</button>
					</li>
					<li>
						<button class="change_btn" type="button" onclick="location.href='<%=ssoDomains%>name.do'" title="성명 변경">성명 변경</button>
					</li>
					<li>
						<button class="change_btn" type="button" onclick="location.href='<%=ssoDomains%>birthday.do'" title="생년월일 변경">생년월일 변경</button>
					</li>
					<li>
						<button class="change_btn" type="button" onclick="location.href='<%=ssoDomain%>selfCert.do'" title="본인 인증정보 변경">본인 인증정보 변경</button>
					</li>
					<li>
						<button class="change_btn btn_bg_1" type="button" onclick="location.href='<%=ssoDomain%>other.do'" title="개선사항 요청">개선사항 요청</button>
					</li>
				</ul>
			</div>
		</div>
		
		<div class="minwon_gubun" id="minwon_organ_div" style="display: none;">
			<div id="select_tableWrap">
				<ul>
					<% if (mobileAT) { %>
					<li><button class="change_btn btn_bg_1" type="button" onclick="javascript:alert('모바일에서는 지원되지 않습니다.');" title="기관아이디 비밀번호 변경">기관아이디<br><br> 비밀번호 변경</button></li>
					<% } else { %>
					<li><button class="change_btn btn_bg_1" type="button" onclick="location.href='<%=ssoDomain%>instt.do'" title="기관아이디 비밀번호 변경">기관아이디<br><br> 비밀번호 변경</button></li>
					<% } %>				
				</ul>
			</div>
		</div>
		
		</div>
		<!--// minwon_wrap -->
	</body>
</html>