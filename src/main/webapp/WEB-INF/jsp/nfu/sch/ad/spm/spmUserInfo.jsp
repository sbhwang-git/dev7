<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<div> 
	<div class="tbl_st mob_tbl sch_rgstr">
		<table>
			<caption>학교현황관리 조회 : 학교명, 설립구분, 학급수, 학생(원아) 수, 교장(원장), 교감(원감), 상세정보, 주소, 지역, 홈페이지주소, 전화번호, 팩스번호, 행정실장, 담당자</caption>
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
					<th scope="col">설립구분</th>
					<td class="al"><c:out value="${selectSpmInfo.fondSe }"/></td>
				</tr>
				<tr>
					<th scope="col">학급수</th>
					<td class="al"><c:out value="${selectSpmInfo.clasCo }"/> 학급</td>
					<th scope="col">학생(원아) 수</th>
					<td class="al"><c:out value="${selectSpmInfo.stdntNmpr }"/> 명</td>
				</tr>
				<tr>
					<th scope="col">교장(원장)</th>
					<td class="al"><c:out value="${selectSpmInfo.schulmstrNm }"/></td>
					<th scope="col">교감(원감)</th>
					<td class="al"><c:out value="${selectSpmInfo.schulsbmstrNm }"/></td>
				</tr>
				<tr>
					<th scope="col">상세정보</th>
					<td colspan="3" class="al">
						<div class="sch_map">
							<div id="map" style="width:100%; height: 10.15rem;"></div>
							<input type="hidden" id="ad" value="<c:out value="${selectSpmInfo.schulAdres}"/>" />
						</div>
					</td>
				</tr>
				<tr>
					<th scope="col">주소</th>
					<td class="al" colspan="3"><c:out value="${selectSpmInfo.schulAdres }"/> <c:out value="${selectSpmInfo.detailAdres}"/></td>
				</tr>
				<tr>
					<th scope="col">지역</th>
					<td class="al"><c:out value="${selectSpmInfo.area }"/></td>
					<th scope="col">홈페이지 주소</th>
					<td class="al"><c:out value="${selectSpmInfo.hmpgAdres }"/></td>
				</tr>
				<tr>
					<th scope="col">전화번호</th>
					<td class="al">
						<c:out value="${selectSpmInfo.schulTelno }" />
					</td>
					<th scope="col">팩스번호</th>
					<td class="al">
						<c:out value="${selectSpmInfo.schulFax }"/>
					</td>
				</tr>
				<tr>
					<th scope="col">행정실장</th>
					<td class="al"><c:out value="${selectSpmInfo.administScchfNm }"/></td>
					<th scope="col">담당자</th>
					<td class="al"><c:out value="${selectSpmInfo.chargerNm }"/></td>
				</tr>
			</tbody>
		</table>
	</div>
	<p class="ar mgt20">
			<a href="selectSpmUserList.do?mi=52358" class="btn_gray">목록</a>
	</p>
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