<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<script src="/js/jquery-confirm.min.js"></script>
<script>
$(document).ready(function(){
	if($('#schulSe').val() == '유치원'){
		$('#schulGrade').val('1');
	}else if($('#schulSe').val() == '초등학교'){
		$('#schulGrade').val('2');
	}else if($('#schulSe').val() == '중학교'){
		$('#schulGrade').val('3');
	}else if($('#schulSe').val() == '고등학교'){
		$('#schulGrade').val('4');
	}else if($('#schulSe').val() == '특수학교'){
		$('#schulGrade').val('5');
	}
});

$(function(){
	
	$(".btn_submit").click(function(){
		
		if($("#schulNm").val() == ""){
			alert("학교명을 입력하세요");
			$("#schulNm").focus();
			return false;
		}
		/* if($("#schulSe").val() == ""){
			alert("학교급을 선택하세요");
			$("#schulSe").focus();
			return false;
		}
		if($("#areaCd").val() == ""){
			alert("지역을 선택하세요");
			$("#areaCd").focus();
			return false;
		}
		if($("#hpgTy").val() == ""){
			alert("홈페이지타입을 선택하세요");
			$("#hpgTy").focus();
			return false;
		}
		if($("#schulTelno1").val() == ""){
			alert("전화번호를 입력하세요");
			$("#schulTelno1").focus();
			return false;
		}
		if($("#schulTelno2").val() == ""){
			alert("전화번호를 입력하세요");
			$("#schulTelno2").focus();
			return false;
		}
		if($("#schulTelno3").val() == ""){
			alert("전화번호를 입력하세요");
			$("#schulTelno3").focus();
			return false;
		}
		if($("#schulAdres").val() == ""){
			alert("주소를 검색하세요");
			$("#schulAdres").focus();
			return false;
		}else if($("#detailAdres").val() == ""){
			alert("상세주소를 입력하세요");
			$("#detailAdres").focus();
			return false;
		}
		if($("#hpgAdres").val() == ""){
			alert("홈페이지 주소를 입력하세요");
			$("#hpgAdres").focus();
			return false;
		}
		if($("#schulCd").val() == ""){
			alert("알리미코드를 입력하세요");
			$("#schulCd").focus();
			return false;
		} */
		
		if(!confirm("학교를 수정하시겠습니까?")){
			return false;
		}
		
		$.ajax({
			type : "post",
			url : "/<c:out value='${ctx}'/>/func/spm/updateSpmMngInfo.do",
			data : $("#spmInsForm").serialize(),
			success : function() {
				alert("학교 수정을 완료했습니다.");
				$("#spmInsForm").attr("action", "/${ctx}/func/spm/selectSpmInfo.do").submit();
			},
			error : function(result) {
				alert("학교 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
						+"\n다시 한번 등록해주시기 바랍니다.");
			}
		});
	});
	
	/*var cd1 = '${sysMap.schulSe}';
	if(cd1 != null){
		selSchul(cd1);
	}*/
	
});
var selSchul = function(cd1) {
	
	var scValue = $("select[name='schulSe']").val();
	var objVal2 = '${sysMap.schulCode}';
	
	var checkedStr = 'selected';
	
	$.ajax({
		type : "POST"	,
		data : {
			schulSe : scValue
		} ,
		url : "/<c:out value="${ctx }"/>/ad/func/amll/selectSchulCode.do",
		dataType : "json",
		async : false,
		success:function(result){
			if (result.resultAt == 'Y'){
				$("form[name='spmInsForm'] select[name='schulCode'] option").remove(); 
				
				$("#schulCode").append("<option value='${selectSpmInfo.schulCode }'>${selectSpmInfo.schulNm }</option>");
				for (var i = 0; i < Object.keys(result.schulCode).length; i++) { 
					
					$("#schulCode").append("<option value="+result.schulCode[i].neisCode+" "+(result.schulCode[i].neisCode == objVal2 ? cheackedStr : '') +">"+result.schulCode[i].deptNm+"</option>");
						
				}
			}else if(result.resultAt == 'N'){
				alert("오류가 발생했습니다\n관리자에게 문의해주세요");
			}
		},
		error : function(data){
			alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		}
	});

}

$(document).on("keyup", "#stdntNmpr", function(){
	$(this).val( $(this).val().replace(/[^0-9]/g, "")); 
	});
$(document).on("keyup", "#clasCo", function(){
	$(this).val( $(this).val().replace(/[^0-9]/g, "")); 
	});
</script>
<body>
<div> 
<form name="spmInsForm" id="spmInsForm" method="post">
	<input type="hidden" name="schulSn" value="${selectSpmInfo.schulSn}" />
	<input type="hidden" name="mi" value="${currMenuId}" />
	<div class="tbl_st mob_tbl sch_rgstr">
		<table class="detail_tb">
			<caption>학교현황관리 등록</caption>
			<colgroup>
				<col style="width: 20%;">
				<col style="width: 30%;">
				<col style="width: 20%;">
				<col style="width: 30%;">
			</colgroup>
			<tbody>
				<tr>
					<th scope="col">학교명</th>
					<td class="al"><input type="text" name="schulNm" id="schulNm" style="width: 50%;" title="학교명" value="<c:out value="${selectSpmInfo.schulNm}"/>"></td>
					<th scope="col">학교급</th>
					<td class="al">
						<select name="schulSe" id="schulSe" title="학교급">
							<option value="">선택</option>
							<option value="1" <c:if test="${selectSpmInfo.schulSe eq '유치원'}">selected</c:if>>유치원</option>
							<option value="2" <c:if test="${selectSpmInfo.schulSe eq '초등학교'}">selected</c:if>>초등학교</option>
							<option value="3" <c:if test="${selectSpmInfo.schulSe eq '중학교'}">selected</c:if>>중학교</option>
							<option value="4" <c:if test="${selectSpmInfo.schulSe eq '고등학교'}">selected</c:if>>고등학교</option>
							<option value="5" <c:if test="${selectSpmInfo.schulSe eq '특수학교'}">selected</c:if>>특수학교</option>	
							<option value="6" <c:if test="${selectSpmInfo.schulSe eq '각종학교'}">selected</c:if>>각종학교</option>	
						</select>
					</td>
				</tr>
				<tr>
					<th scope="col">지역</th>
					<td class="al">
						<select name="areaCd" id="areaCd" title="지역">
							<option value="">선택</option>
							<option value="창원시" <c:if test="${selectSpmInfo.areaCd eq '창원시'}">selected</c:if>>창원시</option>
							<option value="진주시" <c:if test="${selectSpmInfo.areaCd eq '진주시'}">selected</c:if>>진주시</option>
							<option value="통영시" <c:if test="${selectSpmInfo.areaCd eq '통영시'}">selected</c:if>>통영시</option>
							<option value="사천시" <c:if test="${selectSpmInfo.areaCd eq '사천시'}">selected</c:if>>사천시</option>
							<option value="김해시" <c:if test="${selectSpmInfo.areaCd eq '김해시'}">selected</c:if>>김해시</option>
							<option value="밀양시" <c:if test="${selectSpmInfo.areaCd eq '밀양시'}">selected</c:if>>밀양시</option>
							<option value="거제시" <c:if test="${selectSpmInfo.areaCd eq '거제시'}">selected</c:if>>거제시</option>
							<option value="양산시" <c:if test="${selectSpmInfo.areaCd eq '양산시'}">selected</c:if>>양산시</option>
							<option value="의령군" <c:if test="${selectSpmInfo.areaCd eq '의령군'}">selected</c:if>>의령군</option>
							<option value="함안군" <c:if test="${selectSpmInfo.areaCd eq '함안군'}">selected</c:if>>함안군</option>
							<option value="창녕군" <c:if test="${selectSpmInfo.areaCd eq '창녕군'}">selected</c:if>>창녕군</option>
							<option value="고성군" <c:if test="${selectSpmInfo.areaCd eq '고성군'}">selected</c:if>>고성군</option>
							<option value="남해군" <c:if test="${selectSpmInfo.areaCd eq '남해군'}">selected</c:if>>남해군</option>
							<option value="하동군" <c:if test="${selectSpmInfo.areaCd eq '하동군'}">selected</c:if>>하동군</option>
							<option value="산청군" <c:if test="${selectSpmInfo.areaCd eq '산청군'}">selected</c:if>>산청군</option>
							<option value="함양군" <c:if test="${selectSpmInfo.areaCd eq '함양군'}">selected</c:if>>함양군</option>
							<option value="거창군" <c:if test="${selectSpmInfo.areaCd eq '거창군'}">selected</c:if>>거창군</option>
							<option value="합천군" <c:if test="${selectSpmInfo.areaCd eq '합천군'}">selected</c:if>>합천군</option>
						</select>
					</td>
					<th scope="col">홈페이지타입</th>
					<td class="al">
						<select name="hpgTy" id="hpgTy" title="홈페이지타입">
							<option value="">선택</option>
							<option value="학교" <c:if test="${selectSpmInfo.hpgTy eq '학교'}">selected</c:if>>학교</option>
							<option value="행정" <c:if test="${selectSpmInfo.hpgTy eq '행정'}">selected</c:if>>행정</option>
						</select>
					</td>
				</tr>
				<tr>
					<th scope="col">전화번호</th>
					<td class="al" colspan="3">
						<input type="text" name="schulTelno1" id="schulTelno1" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" value="<c:out value="${fn:split(selectSpmInfo.schulTelno,'-')[0]}"/>" maxlength="3" class="tel_input" title="전화번호 첫번째 최대 3자리">
						<input type="text" name="schulTelno2" id="schulTelno2" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" value="<c:out value="${fn:split(selectSpmInfo.schulTelno,'-')[1]}"/>" maxlength="4" class="tel_input" title="전화번호 두번째 최대 4자리">
						<input type="text" name="schulTelno3" id="schulTelno3" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" value="<c:out value="${fn:split(selectSpmInfo.schulTelno,'-')[2]}"/>" maxlength="4" class="tel_input" title="전화번호 세번째 최대 4자리">
					</td>
				</tr>
				<tr>
					<th scope="col">주소</th>
					<td colspan="3" class="al">
						<input type="text" name="schulAdres" id="schulAdres" style="width: 40%;" value="<c:out value="${selectSpmInfo.schulAdres}"/>" readonly="readonly" title="주소"><button type="button" onclick="execDaumPostCode();" class="btn btn_dark">검색</button><br>
						<input type="text" name="detailAdres" id="detailAdres" style="width: 50%;" value="<c:out value="${selectSpmInfo.detailAdres}"/>" title="상세 주소"><br>
						<div class="sch_map">
							<div id="map" style="width:100%; height: 10.15rem; margin-top: 5px"></div>
						</div>
					</td>
				</tr>
				<tr>
					<th scope="col">홈페이지 주소</th>
					<td colspan="3" class="al">
						<input type="text" name="hpgAdres" id="hpgAdres" value="<c:out value="${selectSpmInfo.hpgAdres}"/>" style="width: 20%;" title="홈페이지 주소">
					</td>
				</tr>
				<tr>
					<th scope="col">알리미코드</th>
					<td colspan="3" class="al">
						<input type="text" name="schulCd" id="schulCd" value="<c:out value="${selectSpmInfo.schulCd}"/>" style="width: 20%;" title="알리미코드">
					</td>
				</tr>
			</tbody>
		</table>
	</div>
	<p class="ar mgt20">
		<a href="javascript:;" name="spmInsert" id="spmInsert" class="btn_submit btn btn_blue">수정</a>
		<a href="selectSpmMngList.do?mi=52309" class="btn btn_dark">취소</a>
	</p>
	</form>
</div>
</body>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script src="//dapi.kakao.com/v2/maps/sdk.js?appkey=${kaokaoApiKey}&libraries=services"></script> 
<script>
    var mapContainer = document.getElementById('map'), // 지도를 표시할 div
        mapOption = {
            center: new daum.maps.LatLng(36.478096, 127.286417), // 지도의 중심좌표
            level: 4 // 지도의 확대 레벨
        };

    //지도를 미리 생성
    var map = new daum.maps.Map(mapContainer, mapOption);
    //주소-좌표 변환 객체를 생성
    var geocoder = new daum.maps.services.Geocoder();
    //마커를 미리 생성
    var marker = new daum.maps.Marker({
        position: new daum.maps.LatLng(36.478096, 127.286417),
        map: map
    });
    
  	//주소 정보를 가져온다.
    var ad = document.getElementById("ad").value;
    //수정할 때 지도보여주기
  	if(ad != null){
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
  	}

    function execDaumPostCode() {
        new daum.Postcode({
            oncomplete: function(data) {
                // 각 주소의 노출 규칙에 따라 주소를 조합한다.
                // 내려오는 변수가 값이 없는 경우엔 공백('')값을 가지므로, 이를 참고하여 분기 한다.
                var fullAddr = data.address; // 최종 주소 변수
                var extraAddr = ''; // 조합형 주소 변수

                // 기본 주소가 도로명 타입일때 조합한다.
                if(data.addressType === 'R'){
                    //법정동명이 있을 경우 추가한다.
                    if(data.bname !== ''){
                        extraAddr += data.bname;
                    }
                    // 건물명이 있을 경우 추가한다.
                    if(data.buildingName !== ''){
                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
                    }
                    // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
                    fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
                }
				
                // 주소 정보를 해당 필드에 넣는다.
                document.getElementById("schulAdres").value = fullAddr;
                // 주소로 상세 정보를 검색
                geocoder.addressSearch(data.address, function(results, status) {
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
            }
        }).open();
    }
    </script>
