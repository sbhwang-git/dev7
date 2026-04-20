<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script>$(function () {
	
// $('[name="widgSn"]').select2();
});

</script>
<form id="listForm" name="listForm" method="post" target="_self">
	<input type="hidden" name="tmplatId" id="tmplatId" value="${retMap.tmplatId}">
	<input type="hidden" name="Nm" id="Nm" value="${fn:substring(retMap.tmplatNm,0,4) }">
	<input type="hidden" name="tmplatNm" id="tmplatNm" value="${fn:substring(retMap.tmplatNm,0,3) }">
</form>

<h4 class="tit1">템플릿 콘텐츠 관리</h4>
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>템플릿아이디 : <strong><c:out value="${retMap.tmplatId}" /> ( ${retMap.tmplatNm } )</strong></span>
			&nbsp;
		</p>
		
	</section>
	<div class="common_float_right">
	<button class="btn_S btn_green previewTmplat common_mr_px_3" data-id="<c:out value="${retMap.tmplatId}"/>" type="button">미리보기</button>
	<button class="btn_S btn_red next common_mr_px_3"  type="button">다음</button>
	<button class="btn_S btn_dark listBtn" type="button">목록으로</button>
	</div>
</div>
<div style="height:300px">
	<div class="cnt_list" style="width: 49.9%;">
		<div class="inner">
			<h3 class="cnt_title">전체 콘텐츠 목록<button class="btn_S btn_blue mg10 addWidg" style="float:right;" type="button">추가</button></h3>
			<div class="list_box" style="height:230px; overflow-y: auto;">
				<ul>
					<c:forEach var="list" items="${widgList }" > 
						<li>
							<img src="/images/sch/ap/am/ico_pop.png" alt="">
							<span class="txt"><a href="javascript:" class="commonInfo" data-ty="widg" data-sn="<c:out value="${list.widgSn }"/>">[<c:out value="${list.widgSn }"/>]<c:out value="${list.widgNm }"/>_<c:out value="${list.widgGroup }"/>(<c:out value="${list.widgTy }"/>)</a></span>
						</li>
					</c:forEach>
				</ul>
			</div>
		</div>
	</div>
	<div class="cnt_list" style="width: 49.9%;">
		<div class="inner">
			<h3 class="cnt_title">전체 콘텐츠 아이콘 목록<button class="btn_S btn_blue mg10 addIcon" style="float:right;" type="button">추가</button></h3>
			<div class="list_box" style="height:230px; overflow-y: auto; background:#f3f3f3; ">
				<c:forEach var="list" items="${iconList }" > 
				<div class="fl pd10 mg10" <c:if test="${list.widgIconGroup eq 'BG' }">style="background:#8694a9;"</c:if> ><img src="${list.widgIconFlpth }" alt="${list.widgIconAlt }" height="50" style="cursor: pointer;" class="commonInfo" data-ty="icon" data-sn="<c:out value="${list.widgIconSn }"/>"></div>
				</c:forEach>
			</div>
		</div>
	</div>
</div>
<div style="height:300px">
	<div class="cnt_list" style="width: 49.9%;">
		<div class="inner">
			<h3 class="cnt_title">레이아웃 파일 목록<button class="btn_S btn_blue mg10 addFile" style="float:right;" type="button">추가</button></h3>
			<div class="list_box" style="height:230px; overflow-y: auto;">
				<ul>
					<c:forEach var="list" items="${tmplatFileList }" > 
						<li>
							<img src="/images/sch/ap/am/ico_pop.png" alt="">
							<span class="txt"><a href="javascript:" class="commonInfo" data-ty="file" data-sn="<c:out value="${list }"/>"><c:out value="${list }"/></a></span>
						</li>
					</c:forEach>
				</ul>
			</div>
		</div>
	</div>
	<div class="cnt_list" style="width: 49.9%;">
		<div class="inner">
			<h3 class="cnt_title">템플릿 사용 콘텐츠 목록<button class="btn_S btn_blue mg10 addTmplatWidg" style="float:right;" type="button">추가</button></h3>
			<div class="list_box" style="height:230px; overflow-y: auto;" >
				<ul>
					<c:forEach var="list" items="${tmplatWidgList }" > 
						<li>
							<img src="/images/sch/ap/am/ico_pop.png" alt="">
							<span class="txt"><a href="javascript:" class="commonInfo" data-ty="tmplat" data-sn="<c:out value="${list.sysWidgSn }"/>">[<c:out value="${list.sysWidgId }"/>]<c:out value="${list.sysWidgNm }"/>_<c:out value="${list.sysWidgTy }"/></a></span>
						</li>
					</c:forEach>
				</ul>
			</div>
		</div>
	</div>
</div>
<input type="hidden" name="listSize" id="size" value="${fn:length(tmplatWidgList)}">
<div id="tmplatAddFile" class="Pstyle" style="display: none; width: 50%; height: 20%;">
	<form name="tmplatAddFileForm" id="tmplatAddFileForm" method="POST">
		<input type="hidden" name="tmplatId" value="<c:out value="${retMap.tmplatId}" />" >
		<div style="height:50px">
			<h6 class="tit2 fl">파일 추가</h6>
			<a href="#cancel" class="b-close fr" data-id="tmplatAddFile" title="취소">
				<button class="btn_S btn_dark" type="button">취소</button>
			</a>
		</div>
		<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 30%;">
					<col style="width: 70%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">파일명(확장자 제외)</th>
						<td>
							<input type="text" name="addFileNm" class="input_w80" >
							<button class="btn_S btn_blue doAddFile" type="button">파일생성</button>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
	</form>
</div>

<div id="tmplatAddWidg" class="Pstyle" style="display: none; width: 80%; height: 55%;">
	<form name="tmplatAddWidgForm" id="tmplatAddWidgForm" method="POST">
		<input type="hidden" name="widgColor" value="BASIC" >
		<input type="hidden" name="widgPrpos" value="ALL" >
		<input type="hidden" name="widgSttus" value="Y" >
		<div style="height:50px">
			<h6 class="tit2 fl">콘텐츠 추가</h6>
			<a href="#cancel" class="b-close fr" data-id="tmplatAddWidg" title="취소">
				<button class="btn_S btn_dark" type="button">취소</button>
			</a>
		</div>
		<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 20%;">
					<col style="width: 80%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">콘텐츠명</th>
						<td>
							<input type="text" name="widgNm" id="addWidgNm" class="input_w90" value="${fn:substring(retMap.tmplatNm,0,4) }">
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠그룹</th>
						<td>
							<select name="widgGroup" class="widgGroupChg">
								<option value="BBS">게시판</option>
								<option value="LINK">바로가기링크</option>
								<option value="IMG">이미지</option>
								<option value="POPUP">팝업존</option>
								<option value="SCHDUL">일정</option>
								<option value="DIET">식단</option>
								<option value="HTML">HTML</option>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠타입</th>
						<td>
							<select name="widgTy" id="widgTyChg">
								<option value="BASIC">일반(제목)</option>
								<option value="PIC">사진(사진+제목)</option>
								<option value="GAL">갤러리(사진+제목+내용)</option>	
								<option value="GNRLZ">종합(사진+제목+내용)</option>
								<option value="NEWS">한줄소식(문자열)</option>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠갯수</th>
						<td>
							<select name="widgCo" id="widgCo">
								<c:forEach var="co" begin="1" end="20" varStatus="status">
									<option value="${co }">${co }개</option>
								</c:forEach>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠설명</th>
						<td>
							<input type="text" name="widgDc" class="input_w90" >
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt10">
				<a href="javascript:" class="btn btn_blue doAddWidg" title="등록">콘텐츠등록</a>
		    </div>  
		</div>
	</form>
</div>



<div id="tmplatAddTmplatWidg" class="Pstyle" style="display: none; width: 80%; height: 50%;">
	<form name="tmplatAddTmplatWidgForm" id="tmplatAddTmplatWidgForm" method="POST">
		<input type="hidden" name="tmplatId" value="<c:out value="${retMap.tmplatId}" />" >
		<input type="hidden" name="sysId" value="<c:out value="${retMap.tmplatId}" />" >
		<input type="hidden" name="sysWidgGroupSn" value="<c:out value="${sysWidgGroupInfo.sysWidgGroupSn}" />" >
		<input type="hidden" name="sysWidgSttus" value="S" >
		<input type="hidden" name="orignlSysWidgSn" value="0" >
		<div style="height:50px">
			<h6 class="tit2 fl">템플릿 콘텐츠 추가</h6>
			<a href="#cancel" class="b-close fr" data-id="tmplatAddTmplatWidg" title="취소">
				<button class="btn_S btn_dark" type="button">취소</button>
			</a>
		</div>
		<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 30%;">
					<col style="width: 70%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">템플릿 콘텐츠명</th>
						<td>
							<input type="text" name="sysWidgNm" id="addSysWidgNm" class="input_w90" value="${fn:substring(retMap.tmplatNm,0,4) }" >
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠 아이디</th>
						<td>
							<select name="sysWidgId" id="size2">
							<c:forEach var="co" begin="1" end="20" varStatus="status">
								<option value="${co }">${co }</option>
							</c:forEach>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠선택</th>
						<td>
							<select name="widgSn" id="list1">
							<c:forEach var="list" items="${widgList }" > 
							<c:if test="${fn:substring(list.widgNm,0,3) eq fn:substring(retMap.tmplatNm,0,3)}">
								<option value="<c:out value="${list.widgSn }"/>" ><c:out value="${list.widgNm }"/></option>
								</c:if>
							</c:forEach>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">콘텐츠출력건수(게시판만 해당)</th>
						<td>
							<select name="sysWidgDetailCo">
							<c:forEach var="co" begin="1" end="10" varStatus="status">
								<option value="${co }">${co }</option>
							</c:forEach>
							</select>
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt10">
				<a href="javascript:" class="btn btn_blue doAddTmplatWidg" title="등록">콘텐츠등록</a>
		    </div>  
		</div>
	</form>
</div>

<div id="tmplatAddIcon" class="Pstyle" style="display: none; width: 80%; height: 50%;">
	<form name="tmplatAddIconForm" id="tmplatAddIconForm" method="POST">
		<input type="hidden" name="widgIconGroup" value="BASIC" >
		<input type="hidden" name="widgIconTy" value="IMG" >
		<input type="hidden" name="tmplatId" value="<c:out value="${retMap.tmplatId}" />" >
		<div style="height:50px">
			<h6 class="tit2 fl">콘텐츠 아이콘 추가</h6>
			<a href="#cancel" class="b-close fr" data-id="tmplatAddIcon" title="취소">
				<button class="btn_S btn_dark" type="button">취소</button>
			</a>
		</div>
		<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 30%;">
					<col style="width: 70%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">대체텍스트(필요시 입력)</th>
						<td>
							<input type="text" name="widgIconAlt" class="input_w90" >
						</td>
					</tr>
					<tr>
						<th scope="row">이미지 파일</th>
						<td>
							<input type="file" name="file" class="input_w90" >
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt10">
				<a href="javascript:" class="btn btn_blue doAddIcon" title="등록">콘텐츠등록</a>
		    </div>  
		</div>
	</form>
</div>

<div id="tmplatCommonInfo" class="Pstyle" style="display: none; width: 80%; height: 90%;">
	<div id="tmplatCommonInfoHtml"></div>
</div>


<script type="text/javascript">
$(".next").click(function () {
	var tmplatId = $("#tmplatId").val();
	var tmplatNm = $("#tmplatNm").val();
	
	tmplatId = Number(tmplatId)+1;
	tmplatNm = Number(tmplatNm)+1;
	tmplatId= "00"+tmplatId;
	 $("#tmplatId").val(tmplatId);
	 $("#tmplatNm").val(tmplatNm+"번템플릿");
	
	 $("#listForm").attr("action","/apple/tm/tmplat/tmplatWidgManage.do").submit();
})
$("#list1").change(function () {
	aaa();
	
})
function aaa() {
	
	var size = $('#list1 option').length;
	var index = $('#list1 option').index($('#list1 option:selected'));
	if($("#list1 option:selected").text().indexOf("게시판") > -1){
		$("[name=sysWidgDetailCo]").val("4");
	}else if($("#list1 option:selected").text().indexOf("앨범") > -1){
		$("[name=sysWidgDetailCo]").val("3");
	}else{
		$("[name=sysWidgDetailCo]").val("1");
	}
	$("#addSysWidgNm").val($("#list1 option:selected").text());
	$("#size2").val(size-index);
}
	$(".listBtn").click(function(){
		location.href ="/apple/tm/tmplat/selectTmplatList.do";
	})
	
	$(".b-close").click(function(){
		$("#"+$(this).attr("data-id")).bPopup().close();
	});
	
	$(".previewTmplat").click(function(){
		$("#tmplatId").val($(this).attr("data-id"));
		$("#listForm").attr("action","/apple/tm/tmplat/previewTmplat.do").attr("target","_blank").submit();
	})
	
	$(document).on('click','.b-close2',function(){
		$("#tmplatCommonInfoHtml").html("<div id=\"tmplatCommonInfoHtml\"></div>");
		$("#"+$(this).attr("data-id")).bPopup().close();
	});
	
	$(document).on('click','.addFile',function(){
		$('#tmplatAddFile').bPopup({
			modalClose : false,
			opacity : 0.6,
			position:[230, 60]
		});
	});
	
	$(document).on('click','.doAddFile',function(){
		if(!confirm('파일을 생성하시겠습니까?')){
			return;
		}
		
		var dataList = $("#tmplatAddFileForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/addLayoutFile.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("파일이 생성되었습니다.");
					$('#tmplatAddFile').bPopup().close();
				} else if(result == "D"){
					alert("이미 존재하는 파일입니다.");
				} else {
					alert("파일 생성에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.addWidg',function(){
		$('#tmplatAddWidg').bPopup({
			modalClose : false,
			opacity : 0.6,
			position:[230, 60]
		});
	});
	
	$(document).on('change','.widgGroupChg',function(){
		$("#widgTyChg").children().remove();
		var groupVal = $(this).val();
		if(groupVal =="BBS"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }게시판");	
		}else if(groupVal =="LINK"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }바로가기");	
		}else if(groupVal =="IMG"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }메인이미지");	
		}else if(groupVal =="POPUP"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }팝업존");	
		}else if(groupVal =="SCHDUL"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }일정");	
		}else if(groupVal =="DIET"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }식단");	
		}else if(groupVal =="HTML"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }학급홈페이지");	
		}
		
		if(groupVal == "BBS"){
			$("#widgTyChg").append("<option value=\"BASIC\">일반(제목)</option>");
			$("#widgTyChg").append("<option value=\"PIC\">사진(사진+제목)</option>");
			$("#widgTyChg").append("<option value=\"GAL\">갤러리(사진+제목+내용)</option>");
			$("#widgTyChg").append("<option value=\"GNRLZ\">종합(사진+제목+내용)</option>");
			$("#widgTyChg").append("<option value=\"NEWS\">한줄소식(문자열)</option>");
		} else if(groupVal == "LINK"){
			$("#widgTyChg").append("<option value=\"BASIC\">이미지(이미지+텍스트)</option>");
			$("#widgTyChg").append("<option value=\"BASIC2\">이미지2(이미지+텍스트2건)</option>");
			$("#widgTyChg").append("<option value=\"BASIC3\">이미지3(이미지+텍스트3건)</option>");
			$("#widgTyChg").append("<option value=\"BASIC4\">이미지4(1.제목2.제목+이미지+텍스트)</option>");
			$("#widgTyChg").append("<option value=\"TEXT\">텍스트(텍스트)</option>");
			$("#widgTyChg").append("<option value=\"TEXT2\">텍스트2(텍스트2건)</option>");
			$("#widgTyChg").append("<option value=\"TEXT3\">텍스트3(텍스트3건</option>");
			$("#widgTyChg").append("<option value=\"D-DAY\">D-day</option>");
		} else if(groupVal == "IMG"){
			$("#widgTyChg").append("<option value=\"BASIC\">이미지(이미지+텍스트)</option>");
			$("#widgTyChg").append("<option value=\"BASIC2\">이미지2(이미지+텍스트2건)</option>");
			$("#widgTyChg").append("<option value=\"BASIC3\">이미지3(이미지+텍스트3건)</option>");
		} else {
			$("#widgTyChg").append("<option value=\"BASIC\">기본(콘텐츠 타이틀)</option>");
		}
	});
			
	$(document).on('change','.widgGroupChg2',function(){
		$("#widgTyChg2").children().remove();
		var groupVal = $(this).val();
		if(groupVal == "BBS"){
			$("#widgTyChg2").append("<option value=\"BASIC\">일반(제목)</option>");
			$("#widgTyChg2").append("<option value=\"PIC\">사진(사진+제목)</option>");
			$("#widgTyChg2").append("<option value=\"GAL\">갤러리(사진+제목+내용)</option>");
			$("#widgTyChg2").append("<option value=\"GNRLZ\">종합(사진+제목+내용)</option>");
			$("#widgTyChg2").append("<option value=\"NEWS\">한줄소식(문자열)</option>");
		} else if(groupVal == "LINK"){
			$("#widgTyChg2").append("<option value=\"BASIC\">이미지(이미지+텍스트)</option>");
			$("#widgTyChg2").append("<option value=\"BASIC2\">이미지2(이미지+텍스트2건)</option>");
			$("#widgTyChg2").append("<option value=\"BASIC3\">이미지3(이미지+텍스트3건)</option>");
			$("#widgTyChg2").append("<option value=\"BASIC4\">이미지4(1.제목2.제목+이미지+텍스트)</option>");
			$("#widgTyChg2").append("<option value=\"TEXT\">텍스트(텍스트)</option>");
			$("#widgTyChg2").append("<option value=\"TEXT2\">텍스트2(텍스트2건)</option>");
			$("#widgTyChg2").append("<option value=\"TEXT3\">텍스트3(텍스트3건)</option>");
			$("#widgTyChg2").append("<option value=\"D-DAY\">D-day</option>");
		} else if(groupVal == "IMG"){
			$("#widgTyChg2").append("<option value=\"BASIC\">이미지(이미지+텍스트)</option>");
			$("#widgTyChg2").append("<option value=\"BASIC2\">이미지2(이미지+텍스트2건)</option>");
			$("#widgTyChg2").append("<option value=\"BASIC3\">이미지3(이미지+텍스트3건</option>");
		} else {
			$("#widgTyChg2").append("<option value=\"BASIC\">기본(콘텐츠 타이틀)</option>");
		}
	});		
			
	$(document).on('change','#widgTyChg',function(){
		if($(this).val()=="PIC"){
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }학교앨범");	
		}else{
			$("#addWidgNm").val("${fn:substring(retMap.tmplatNm,0,4) }게시판");
		}
			if($(this).val() == 'BASIC4'){
				$("#widgCo").children().remove();
				for(var i=2; i<=20;i++){
					$("#widgCo").append("<option value="+i+">"+i+"</option>");
				}
			}else{
				$("#widgCo").children().remove();
				for(var i=1; i<=20;i++){
					$("#widgCo").append("<option value="+i+">"+i+"</option>");
				}
			}
	});
	
			
	$(document).on('click','.doAddWidg',function(){
		
		if($("#addWidgNm").valueEmpty()){
			alert("콘텐츠명을 입력하세요.");
			$("#addWidgNm").focus();
			return;
		}
		
		if(!confirm('콘텐츠을 등록하시겠습니까?')){
			return;
		}
		
		var dataList = $("#tmplatAddWidgForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/addWidgInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("콘텐츠이 등록되었습니다.");
// 					$('#tmplatAddWidg').bPopup().close();
// 					fn_pageRefresh();
				} else {
					alert("콘텐츠 등록에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.doUptWidg',function(){
		
		if($("#uptWidgNm").valueEmpty()){
			alert("콘텐츠명을 입력하세요.");
			$("#uptWidgNm").focus();
			return;
		}
		
		if(!confirm('콘텐츠을 수정하시겠습니까?')){
			return;
		}
		
		var dataList = $("#uptTmplatWidgForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/uptWidgInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("콘텐츠이 수정되었습니다.");
					$('#tmplatCommonInfo').bPopup().close();
					fn_pageRefresh();
				} else {
					alert("콘텐츠 수정에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.doUptFile',function(){
		
		if(!confirm('파일을 수정하시겠습니까?')){
			return;
		}
		
		var dataList = $("#uptTmplatFileForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/uptFileInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("파일이 수정되었습니다.");
					$('#tmplatCommonInfo').bPopup().close();
					fn_pageRefresh();
				} else {
					alert("파일 수정에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.addTmplatWidg',function(){
		$('#tmplatAddTmplatWidg').bPopup({
			modalClose : false,
			opacity : 0.6,
			position:[230, 60]
		});
	});
	
	$(document).on('click','.doAddTmplatWidg',function(){
		
		
		if($("#addSysWidgNm").valueEmpty()){
			alert("템플릿 콘텐츠명을 입력하세요.");
			$("#addSysWidgNm").focus();
			return;
		}
		
		if(!confirm('템플릿 콘텐츠을 등록하시겠습니까?')){
			return;
		}
		
		var dataList = $("#tmplatAddTmplatWidgForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/addTmplatWidg.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("템플릿 콘텐츠이 등록되었습니다.");
// 					$('#tmplatAddTmplatWidg').bPopup().close();
// 					fn_pageRefresh();
					var index = $("#list1 option").index($("#list1 option:selected"));
					index=index-1;
					$("#list1 option:eq("+index+")").prop("selected", true);
					var size = $('#list1 option').length;
					aaa();

				} else if(result == "E"){
					alert("이미 존재하는 콘텐츠 아이디입니다.\n다른 아이디를 선택 후 등록해주세요.");
					$('#tmplatAddTmplatWidg').bPopup().close();
				} else {
					alert("템플릿 콘텐츠 등록에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.doDelTmplatWidg',function(){
		
		if(!confirm('템플릿 콘텐츠을 삭제하시겠습니까?')){
			return;
		}
		
		var dataList = $("#uptTmplatSysWidgForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/delTmplatWidg.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("템플릿 콘텐츠이 삭제되었습니다.");
					$('#tmplatCommonInfo').bPopup().close();
					fn_pageRefresh();
				} else {
					alert("템플릿 콘텐츠 삭제에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.addIcon',function(){
		$('#tmplatAddIcon').bPopup({
			modalClose : false,
			opacity : 0.6,
			position:[230, 60]
		});
	});
	
	$(document).on('click','.doAddIcon',function(){
		
		if(!confirm('콘텐츠 아이콘을 등록하시겠습니까?')){
			return;
		}
		
		var dataList = $("#tmplatAddIconForm").serialize();
		
		$("#tmplatAddIconForm").ajaxSubmit({
			type : "POST",
			url : "/apple/tm/tmplat/addWidgIcon.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("콘텐츠 아이콘이 등록되었습니다.");
					$('#tmplatAddIcon').bPopup().close();
					fn_pageRefresh();
				} else {
					alert("콘텐츠 아이콘 등록에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.doDelIcon',function(){
		
		if(!confirm('콘텐츠 아이콘을 삭제하시겠습니까?')){
			return;
		}
		
		var dataList = $("#uptTmplatIconForm").serialize();
		
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/delWidgIcon.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("콘텐츠 아이콘이 삭제되었습니다.");
					$('#tmplatCommonInfo').bPopup().close();
					fn_pageRefresh();
				} else {
					alert("콘텐츠 아이콘 삭제에 실패하였습니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	});
	
	$(document).on('click','.commonInfo',function(){
		var dataTy = $(this).attr("data-ty");
		var dataSn = $(this).attr("data-sn");
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/selectTmplatWidgManageInfo.do",
			data : {
				parDataSn : dataSn,
				parDataTy : dataTy,
				tmplatId : "<c:out value="${retMap.tmplatId}" />"
			},
			success : function(result){
				$("#tmplatCommonInfoHtml").html(result);
				$('#tmplatCommonInfo').bPopup({
					modalClose : false,
					opacity : 0.6,
					position:[230, 60]
				});
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
		
	});
	
	function fn_pageRefresh(){
		location.reload();
	}
			
</script>