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
			
		//등록
		
		if(!confirm("학교를 등록하시겠습니까?")){
			return false;
		}
		
		$.ajax({
			type : "post",
			url : "/<c:out value='${ctx}'/>/func/spm/insertSpmMngInfo.do",
			data : $("#spmInsForm").serialize(),
			success : function() {
				alert("학교 등록을 완료했습니다.");
				$("#spmInsForm").attr("action", "/${ctx}/func/spm/selectSpmMngList.do").submit();
			},
			error : function(result) {
				alert("학교 등록이 일시적으로 원활하지 않아 처리되지 않았습니다."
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
	<input type="hidden" name="mi" value="<c:out value="${currMenuId}"/>" />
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
					<td class="al"><input type="text" name="schulNm" id="schulNm" style="width: 50%;" title="학교명"></td>
					<th scope="col">학교급</th>
					<td class="al">
						<select name="schulSe" id="schulSe" title="학교급">
							<option value="" >선택</option>
							<option value="유치원">유치원</option>
							<option value="초등학교">초등학교</option>
							<option value="중학교">중학교</option>
							<option value="고등학교">고등학교</option>
							<option value="특수학교">특수학교</option>	
							<option value="각종학교">각종학교</option>	
						</select>
					</td>
				</tr>
				<tr>
					<th scope="col">지역</th>
					<td class="al">
						<select name="areaCd" id="areaCd" title="지역">
							<option value="">선택</option>
							<option value="창원시">창원시</option>
							<option value="진주시">진주시</option>
							<option value="통영시">통영시</option>
							<option value="사천시">사천시</option>
							<option value="김해시">김해시</option>
							<option value="밀양시">밀양시</option>
							<option value="거제시">거제시</option>
							<option value="양산시">양산시</option>
							<option value="의령군">의령군</option>
							<option value="함안군">함안군</option>
							<option value="창녕군">창녕군</option>
							<option value="고성군">고성군</option>
							<option value="남해군">남해군</option>
							<option value="하동군">하동군</option>
							<option value="산청군">산청군</option>
							<option value="함양군">함양군</option>
							<option value="거창군">거창군</option>
							<option value="합천군">합천군</option>
						</select>
					</td>
					<th scope="col">홈페이지타입</th>
					<td class="al">
						<select name="hpgTy" id="hpgTy" title="홈페이지타입">
							<option value="">선택</option>
							<option value="학교">학교</option>
							<option value="행정">행정</option>
						</select>
					</td>
				</tr>
				<tr>
					<th scope="col">전화번호</th>
					<td class="al" colspan="3">
						<input type="text" name="schulTelno1" id="schulTelno1" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" maxlength="3" class="tel_input" title="전화번호 첫번째 최대 3자리">
						<input type="text" name="schulTelno2" id="schulTelno2" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" maxlength="4" class="tel_input" title="전화번호 두번째 최대 4자리">
						<input type="text" name="schulTelno3" id="schulTelno3" onKeyup="this.value=this.value.replace(/[^0-9]/g,'');" maxlength="4" class="tel_input" title="전화번호 세번째 최대 4자리">
					</td>
				</tr>
				<tr>
					<th scope="col">주소</th>
					<td colspan="3" class="al">
						<input type="text" name="schulAdres" id="schulAdres" style="width: 40%;" readonly="readonly" title="주소"><button type="button" onclick="execDaumPostCode();" class="btn btn_dark">검색</button><br>
						<input type="text" name="detailAdres" id="detailAdres" style="width: 50%;" title="상세 주소"><br>
						<div class="sch_map">
							<div id="map" style="width:100%; height: 10.15rem; margin-top: 5px"></div>
						</div>
					</td>
				</tr>
				<tr>
					<th scope="col">홈페이지 주소</th>
					<td colspan="3" class="al">
						<input type="text" name="hpgAdres" id="hpgAdres" style="width: 20%;" title="홈페이지 주소">
					</td>
				</tr>
				<tr>
					<th scope="col">알리미코드</th>
					<td colspan="3" class="al">
						<input type="text" name="schulCd" id="schulCd" style="width: 20%;" title="알리미코드">
					</td>
				</tr>
			</tbody>
		</table>
	</div>
	<p class="ar mgt20">
		<a href="javascript:;" name="spmInsert" id="spmInsert" class="btn_submit btn btn_blue">등록</a>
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
            center: new kakao.maps.LatLng(36.478096, 127.286417), // 지도의 중심좌표
            level: 4 // 지도의 확대 레벨
        };

    // 지도를 미리 생성
    var map = new kakao.maps.Map(mapContainer, mapOption);
    // 주소-좌표 변환 객체를 생성
    var geocoder = new kakao.maps.services.Geocoder();
    // 마커를 미리 생성
    var marker = new kakao.maps.Marker({
        position: new kakao.maps.LatLng(36.478096, 127.286417),
        map: map
    });
    
    // 주소 정보를 가져온다.
    var ad = document.getElementById("ad").value;
    // 수정할 때 지도 보여주기
    if(ad != null && ad.trim() !== ""){
        // 주소로 상세 정보를 검색
        geocoder.addressSearch(ad, function(results, status) {
            // 정상적으로 검색이 완료됐으면
            if (status === kakao.maps.services.Status.OK) {
                var result = results[0]; // 첫번째 결과의 값을 활용

                // 해당 주소에 대한 좌표를 받아서
                var coords = new kakao.maps.LatLng(result.y, result.x);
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
                var fullAddr = data.address; // 최종 주소 변수
                var extraAddr = ''; // 조합형 주소 변수

                // 기본 주소가 도로명 타입일때 조합한다.
                if(data.addressType === 'R'){
                    if(data.bname !== ''){
                        extraAddr += data.bname;
                    }
                    if(data.buildingName !== ''){
                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
                    }
                    fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
                }
				
                // 주소 정보를 해당 필드에 넣는다.
                document.getElementById("schulAdres").value = fullAddr;

                // 주소로 상세 정보를 검색
                geocoder.addressSearch(data.address, function(results, status) {
                    if (status === kakao.maps.services.Status.OK) {
                        var result = results[0];

                        var coords = new kakao.maps.LatLng(result.y, result.x);
                        mapContainer.style.display = "block";
                        map.relayout();
                        map.setCenter(coords);
                        marker.setPosition(coords)
                    }
                });
            }
        }).open();
    }
</script>
