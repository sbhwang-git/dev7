<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	<c:set var="sysInfo1" value="${ssId }_SSsysInfo_${ctx }" />	
	<c:set var="sysInfo" value="${sessionScope[sysInfo1]}" />

<c:if test="${sysInfo.gradeGroup eq 'Y'}">
	<%-- <link href="/css/sch/web/common/quickMenu.css" rel="stylesheet"> --%>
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
						var clasGroupClass = result[i].clasGroupClass;
						
						/* 다중 학년 */
						if(clasGradeCode.indexOf("c") > 0){
							if(clasGradeCode.indexOf("08") > -1){
								clasGradeCode = clasGroupClass+" - "+ clasGradeCode.replace('c08','');
							}
							if(clasGradeCode.indexOf('00') > -1){
								clasGradeCode = clasGradeCode.replace('00','유치원');
							}
							if(clasGradeCode.indexOf("07") > -1){
								clasGradeCode = clasGradeCode.replace('07','특수학급');
							}else{
								clasGradeCode = clasGradeCode+"학년";
							}
							clasGradeCode = clasGradeCode.replace(/c/g,',').replace(/0/g,'');
						}else{
							if(clasGradeCode.indexOf("00") > -1){
								clasGradeCode = "유치원";
							}else if (clasGradeCode.indexOf("07") > -1){
								clasGradeCode = clasGradeCode.replace('07','특수학급');
							}else{
								clasGradeCode = clasGradeCode.replace(/0/g,'') +"학년";
							}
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

	<!-- 우리반 바로가기 -->
	<c:choose>
		<c:when test="${param.areaYn eq 'Y'}"><%--quickArea 사용하는 템플릿의 경우 클래스 이름 변경--%>
			<div class="w_quickClass2">
		</c:when>
		<c:otherwise>
			<div class="w_quickClass">
		</c:otherwise>
	</c:choose>
		<h2>학년반 바로가기</h2>
		<ul>
			<li>
				<span>학년</span>
				<select name="clasGradeCode" title="학년선택" class="selTxt" id="clasGradeCode">
					<option value="">전체</option>
				</select>
			</li>
			<li>
				<span>반</span>	
				<select name="clasHmpgNm" title="반선택" class="selTxt" id="clasHmpgNm">
					<option value="">전체</option>
				</select>
			</li>
		</ul>
		<a href="javascript:classMove();" id="moveClassAct" class="btn_classGo" data-clasHmpgId="" data-clasYear=""><img src="/images/sch/template/btn_classGo.png" alt="바로가기"></a>
	</div>
	<!-- //우리반 바로가기 -->

</c:if>