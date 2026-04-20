<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<script>
$(function(){
	$('#btnDelete').click(function(){
		
		if(!confirm("학교를 삭제하시겠습니까?")){
			return false;
		}
		
		$.ajax({
			url : "/<c:out value='${ctx}'/>/func/spm/deleteSpmMngInfo.do",
			data : $("#spmUpdateForm").serialize(),
			success : function(){
				alert("삭제를 완료했습니다.");
				$("#spmUpdateForm").attr("action", "/${ctx}/func/spm/selectSpmMngList.do").submit();
			},
			error : function(){
				alert("학교 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
						+"\n다시 한번 삭제해주시기 바랍니다.");
			}
		});
	});
	
	$('#btnUpdate').click(function(){
		$("#spmUpdateForm").attr("action", "/${ctx}/func/spm/updateSpmPage.do").submit();
	});
});
/* 목록 */
var goList = function() {
	$("#spmUpdateForm").attr("action", "/${ctx}/func/spm/selectSpmMngList.do").submit();
}
</script>
</head>
<body>
<div> 
	<form name="spmUpdateForm" id="spmUpdateForm" method="post">
		<input type="hidden" id="mi" name="mi" value="<c:out value='${currMenuId }' />" />
		<input type="hidden" id="schulSn" name="schulSn" value="<c:out value='${selectSpmInfo.schulSn}'/>"/>
		<div>
			<table class="detail_tb">
				<caption>학교현황관리 수정 : 학교명, 설립구분, 학급수, 학샏수, 교장(원장), 교감(원감), 상세정보</caption>
				<colgroup>
					<col style="width: 20%;">
					<col style="width: 30%;">
					<col style="width: 20%;">
					<col style="width: 30%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="col">학교명</th>
						<td class="al"><c:out value="${selectSpmInfo.schulNm }"/></td>
						<th scope="col">학교급</th>
						<td class="al">
							<c:choose>
								<c:when test="${selectSpmInfo.schulSe eq '유치원'}">유치원</c:when>
								<c:when test="${selectSpmInfo.schulSe eq '초등학교'}">초등학교</c:when>
								<c:when test="${selectSpmInfo.schulSe eq '중학교'}">중학교</c:when>
								<c:when test="${selectSpmInfo.schulSe eq '고등학교'}">고등학교</c:when>
								<c:when test="${selectSpmInfo.schulSe eq '특수학교'}">특수학교</c:when>
								<c:when test="${selectSpmInfo.schulSe eq '각종학교'}">각종학교</c:when>
							</c:choose>
						</td>
					</tr>
					<tr>
						<th scope="col">주소</th>
						<td class="al" colspan="3"><c:out value="${selectSpmInfo.schulAdres }"/> <c:out value="${selectSpmInfo.detailAdres}" /></td>
					</tr>
					<tr>
						<th scope="col">지역</th>
						<td class="al"><c:out value="${selectSpmInfo.areaCd}" /></td>
						<th scope="col">홈페이지 주소</th>
						<td class="al"><c:out value="${selectSpmInfo.hpgAdres }" /></td>
					</tr>
					<tr>
						<th scope="col">전화번호</th>
						<td class="al" colspan="3">
							<c:out value="${selectSpmInfo.schulTelno }" />
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		<p class="ar mgt20">
				<a href="javascript:" class="btn btn_yellow" id="btnUpdate" >수정</a>
				<a href="javascript:" class="btn btn_red" id="btnDelete" >삭제</a>
				<a href="javascript:goList();" class="btn btn_dark">목록</a>
		</p>
	</form>
</div>
<script src="//dapi.kakao.com/v2/maps/sdk.js?appkey=${kaokaoApiKey}&libraries=services"></script> 
<script>
var mapContainer = document.getElementById('map'), // 지도를 표시할 div
	mapOption = {
	    center: new daum.maps.LatLng(36.478096, 127.286417), // 지도의 중심좌표
	    level: 4 // 지도의 확대 레벨
	};
	
//마커 설정
var imageSrc = 'https://t1.daumcdn.net/mapjsapi/images/2x/marker.png',
	imageSize = new daum.maps.Size(29,42),
	imageOption = {
		alt: document.getElementById("ad").value
	}
var markerImage = new daum.maps.MarkerImage(imageSrc, imageSize, imageOption);

//지도를 미리 생성
var map = new daum.maps.Map(mapContainer, mapOption);
//주소-좌표 변환 객체를 생성
var geocoder = new daum.maps.services.Geocoder();
//마커를 미리 생성
var marker = new daum.maps.Marker({
	position: new daum.maps.LatLng(36.478096, 127.286417),
	map: map,
	image: markerImage
	});

//주소 정보를 가져온다.
var ad = document.getElementById("ad").value;
// 주소로 상세 정보를 검색
geocoder.addressSearch(ad, function(results, status) {
    // 정상적으로 검색이 완료됐으면
    if (status === daum.maps.services.Status.OK) {

        var result = results[0]; //첫번째 결과의 값을 활용

        // 해당 주소에 대한 좌표를 받아서
        var coords = new daum.maps.LatLng(result.y, result.x);
        // 지도를 보여준다.
        mapContainer.style.display = "block";
        map.relayout();
        // 지도 중심을 변경한다.
        map.setCenter(coords);
        // 마커를 결과값으로 받은 위치로 옮긴다.
        marker.setPosition(coords)
    }
});
</script>
</body>
</html>