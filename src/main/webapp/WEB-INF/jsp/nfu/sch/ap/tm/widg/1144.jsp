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

	<script type="text/javascript">
	$(function () {
		
	 $("#moveClassAct").click(function () {
		
		if($("#moveClassAct").attr("data-clasHmpgId") != "" && $("#moveClassAct").attr("data-clasYear") != ""
			&& $("#moveClassAct").attr("data-clasHmpgId") != "undefined" && $("#moveClassAct").attr("data-clasYear") != "undefined"
		){	
			window.open("about:blank").location.href = "${domainName}/${ctx}/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId="+$("#moveClassAct").attr("data-clasHmpgId")+"&srchClasYear="+$("#moveClassAct").attr("data-clasYear");
		}else{
			alert("학년/반을 선택해주세요.");
		}
	});
	 
	});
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
						var clasGradeNm = "";
// 						if(clasGradeCode.length > 0){
// 							clasGradeCode = clasGradeCode.substring(1,2)+"학년";
// 						}
// 						if(clasGradeCode == "0" || clasGradeCode == "0학년"){
// 							clasGradeCode = "유치원";
// 						}
						if (clasGradeCode.indexOf("c")>-1) {
							if(clasGradeCode.indexOf("00")>-1){
								clasGradeNm = clasGradeCode.replace("00","유치원");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 		}
		    		 		if(clasGradeCode.indexOf("07")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("07","특수학급");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 		}
		    		 		if(clasGradeCode.indexOf("08")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("c08","");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 			clasGradeNm = clasGroupClass +" - " + clasGradeNm;
		    		 		}
		    		 		if(clasGradeCode.indexOf("202")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("202c","초등학교 ");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 		}
		    		 		if(clasGradeCode.indexOf("203")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("203c","중학교 ");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 			
		    		 		}
		    		 		if(clasGradeCode.indexOf("204")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("204c","고등학교 ");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 		}
		    		 		if(clasGradeCode.indexOf("205")>-1){
		    		 			clasGradeNm = clasGradeCode.replace("205c","전공과 ");
		    		 			clasGradeNm = clasGradeNm.replace("c",",");
		    		 		}
		    		 		if(clasGradeNm == ""){
		    		 			clasGradeNm = clasGradeCode;
		    		 		}
		    		 		if(clasGradeCode !="c08"){
		    		 		clasGradeNm  = clasGradeNm.replaceAll("0","")+"학년";
		    		 		}
		    		 		clasGradeNm = clasGradeNm.replace("c",",");
			
						} else {
							clasGradeNm = clasGradeCode.substring(1,2)+"학년";	
							if(clasGradeCode=="201"){
								clasGradeNm = "유치원";
							}else if(clasGradeCode=="202"){
								clasGradeNm = "초등학교";
							}else if(clasGradeCode=="203"){
								clasGradeNm = "중학교";
							}else if(clasGradeCode=="204"){
								clasGradeNm = "고등학교";
							}else if(clasGradeCode=="205"){
								clasGradeNm = "전공과";
							}else if(clasGradeNm =="0" || clasGradeNm=="0학년"){
								clasGradeNm = "유치원";
							} else if (clasGradeNm=="7" || clasGradeNm=="7학년") {
								clasGradeNm = "특수학급";
							} else {
								clasGradeNm = clasGradeCode.substring(1,2)+"학년";
							}
						}
						
						htmlGrade += optionPtrn.replace('%V', oriClasGradeCode).replace('%T',clasGradeNm);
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

	<c:choose>
		<c:when test="${listData[0].sysWidgTy eq 'HTML' || empty listData}">
<div class="class128">
<span class="imgBg"><img src="/images/sch/template/00328/main/128_class_bg.png" alt="우리반 홈페이지아이콘"></span>  
		<h2>우리반 홈페이지</h2>
			<form name="srchForm" method="post">
					<div class="class_box">
						<div class="select_wrap">
							<span>
								<select name="clasGradeCode" title="학년선택" class="selTxt" id="clasGradeCode">
									<option value="">전체</option>
								</select>
							</span>
						</div>   
						<div class="select_wrap">
							<span>
								<select name="clasHmpgNm" title="반선택" class="selTxt" id="clasHmpgNm">
									<option value="">전체</option>
								</select>
							</span>
						</div>
					</div>
					<button href="javascript:classMove();" type="button" id="moveClassAct" class="btnSearch" data-clasHmpgId="" data-clasYear="" ><span>GO</span></button>
			</form>
		</div>
		</c:when>
		<c:otherwise>
			<div class="classlink128">
			<c:choose>
				<c:when test="${!empty listData}">
					<ul> 
						<c:forEach var="itm" items="${listData}" varStatus="status">
						<c:if test ="${itm.sysWidgDetailNm ne null && status.count le 5}">
							<li ><a target="${itm.sysWidgDetailTrgt}" href="${itm.sysWidgDetailUrl }">${itm.sysWidgDetailNm }</a></li>
						</c:if>
						</c:forEach>
					</ul>
				</c:when>
			<c:otherwise>
				<ul>
					<li ><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li ><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li ><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li ><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
				</ul>
			</c:otherwise>
			</c:choose>
		</div>
		</c:otherwise>
	</c:choose>