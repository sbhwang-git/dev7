<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />
<style>
.grade_class025 .linkDiv p a {display:block; line-height:25px; padding-top:20px; color:#333; font-size:14px; text-align:center; font-family:'NotoR';}
.grade_class025 .linkDiv p a:hover, .M_link025_1 ul li a:focus {text-decoration:underline;}
</style>
	<script type="text/javascript">
	function classMove(){
		if($("#moveClassAct").attr("data-clasHmpgId") != "" && $("#moveClassAct").attr("data-clasYear") != ""
			&& $("#moveClassAct").attr("data-clasHmpgId") != "undefined" && $("#moveClassAct").attr("data-clasYear") != "undefined"
		){	
			window.open("about:blank").location.href = "${domainName}/${ctx}/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId="+$("#moveClassAct").attr("data-clasHmpgId")+"&srchClasYear="+$("#moveClassAct").attr("data-clasYear");
		}else{
			alert("학년/반을 선택해주세요.");
		}
	}
	function classMoveInfo(type){
		$("#moveClassAct").attr("data-clasHmpgId","");
		$("#moveClassAct").attr("data-clasYear","");
		$("#moveClassAct").attr("data-clasHmpgId",$("#"+type+" option:selected").attr("data-clasHmpgId"));
		$("#moveClassAct").attr("data-clasYear",$("#"+type+" option:selected").attr("data-clasYear"));
	}
	$(function(){
		selectAutoChViewList();
		function selectAutoChViewList(){
			var htmlGrade="<option value=''>전체</option>";
			var htmlClass="<option value=''>전체</option>";
			var optionPtrn = "<option value='%V'>%T</option>";
			$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectAutoGradeViewList.do",
				success : function(result){
					for(var i=0;i<result.length;i++){
						var oriClasGradeCode = result[i].clasGradeCode;
						var clasGradeCode = oriClasGradeCode;  
						var clasHmpgId = result[i].clasHmpgId;
						var clasYear = result[i].clasYear;
						if(clasGradeCode.length > 0){
							clasGradeCode = clasGradeCode.substring(1,2)+"학년";
						}
						if(clasGradeCode == "0" || clasGradeCode == "0학년"){
							clasGradeCode = "유치원";
						}
						htmlGrade += optionPtrn.replace('%V', oriClasGradeCode).replace('%T',clasGradeCode);
 					}
					$('#clasGradeCode').html(htmlGrade);
					$('#clasHmpgNm').html(htmlClass);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
		
		$('#clasGradeCode').on('change',function(){
			var srchGradeCode= $(this).val();
			var htmlClass="<option value=''>전체</option>";
			var optionPtrn = "<option value='%V' data-clasHmpgId='%I' data-clasYear='%Y'>%T</option>";
				$.ajax({
					type : "POST",
					url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectAutoClassViewList.do",
					data : {
						srchGradeCode:srchGradeCode
					},
					success : function(result){
						for(var i=0;i<result.length;i++){
							var clasDivNm = "";
							var clasHmpgNm = result[i].clasHmpgNm;
							var clasHmpgId = result[i].clasHmpgId;
							var clasYear = result[i].clasYear;
							if(clasHmpgNm.length>0){
								if(clasHmpgNm.substring(clasHmpgNm.length-1,clasHmpgNm.length) != "반"){
									clasDivNm = "반";
								}
							}
							htmlClass += optionPtrn.replace('%V', clasHmpgNm).replace('%T',clasHmpgNm+clasDivNm).replace('%I',clasHmpgId).replace('%Y',clasYear);
						}
						$('#clasHmpgNm').html(htmlClass);
						classMoveInfo("clasGradeCode");
					},
					error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			});
		  
			$('#clasHmpgNm').on('change',function(){
				classMoveInfo("clasHmpgNm");
			});
		
		})
		
	</script>

<div class="grade_class025">
	<c:choose>
		<c:when test="${listData[0].sysWidgTy eq 'HTML' || empty listData}">
			<h2>학년반 바로가기</h2>
			<p><img src="/images/sch/template/00162/main/025_img_class.png" alt="우리반 바로가기"></p>
			<form name="srchForm" method="post">
				<fieldset class="Sdata-srch">
					<div>
							<select name="clasGradeCode" title="학년선택" class="selTxt" id="clasGradeCode">
								<option value="">전체</option>
							</select>
							<select name="clasHmpgNm" title="반선택" class="selTxt" id="clasHmpgNm">
								<option value="">전체</option>
							</select>
						<p class="info">학급홈페이지로 이동합니다.</p>
						<a href="javascript:classMove();" id="moveClassAct" class="btnSearch" data-clasHmpgId="" data-clasYear="" style="padding:1px 10px; font-size:13px; color:#fff; font-family:'NotoR'; border:1px solid #fff;">GO</a>
					</div>
				</fieldset>
			</form>
		</c:when>
		<c:otherwise>
			<h2>${infoData.sysWidgDetailNm }</h2>
			<p>
			<c:choose>
				<c:when test="${not empty infoData.sysWidgDetailFlpth }">
					<img src="${infoData.sysWidgDetailFlpth }" alt="${infoData.sysWidgDetailAlt }">
				</c:when>
				<c:otherwise>
					<img src="/images/sch/template/00162/main/025_img_class.png" alt="바로가기">
				</c:otherwise>			
			</c:choose>
			</p>
			<div class="linkDiv">
				<p><a href="${infoData.sysWidgDetailUrl }" target="${infoData.sysWidgDetailTrgt }">${infoData.textData1 }</a></p>
			</div>
		</c:otherwise>
	</c:choose>

</div>


