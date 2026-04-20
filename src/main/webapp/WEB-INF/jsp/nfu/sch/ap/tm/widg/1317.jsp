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
		
	 $("#moveClass").click(function () {
		
		if($("#moveClass").attr("data-clasHmpgId") != "" && $("#moveClass").attr("data-clasYear") != ""
			&& $("#moveClass").attr("data-clasHmpgId") != "undefined" && $("#moveClass").attr("data-clasYear") != "undefined"
		){	
			window.open("about:blank").location.href = "${domainName}/${ctx}/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId="+$("#moveClass").attr("data-clasHmpgId")+"&srchClasYear="+$("#moveClass").attr("data-clasYear");
		}else{
			alert("학년/반을 선택해주세요.");
		}
	});
	 
	});
	function classMoveInfo(type){
		$("#moveClass").attr("data-clasHmpgId","");
		$("#moveClass").attr("data-clasYear","");
		$("#moveClass").attr("data-clasHmpgId",$("#"+type+" option:selected").attr("data-clasHmpgId"));
		$("#moveClass").attr("data-clasYear",$("#"+type+" option:selected").attr("data-clasYear"));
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
						console.log(oriClasGradeCode);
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
					$('#selClasGradeCode').html(htmlGrade);
					$('#selClasHmpgNm').html(htmlClass);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
		
		$('#selClasGradeCode').on('change',function(){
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
						$('#selClasHmpgNm').html(htmlClass);
						classMoveInfo("selClasGradeCode");
					},
					error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			});
		  
			$('#selClasHmpgNm').on('change',function(){
				classMoveInfo("selClasHmpgNm");
			});
		
		})
		
	</script>
	
	<div class="class00404">
		<img src="/images/sch/template/00404/main/00404_class_bg.png" alt="">
		<c:choose>
			<c:when test="${listData[0].sysWidgTy eq 'HTML' || empty listData}">
				<div class="class00404_left">
						<h2 class="heading">학급홈페이지</h2>
						<p>우리들의 학급 홈페이지로 이동합니다.</p>
				</div>
				<div class="class00404_right">	
					<form name="srchForm" method="post">						
						<select name="clasGradeCode" title="학년선택" class="selectBox" id="selClasGradeCode">
							<option value="">학년</option>
						</select>
						<select name="clasHmpgNm" title="반선택" class="selectBox" id="selClasHmpgNm">
							<option value="">반</option>
						</select>
						<a href="#" class="class_btn" id="moveClass" data-clasHmpgId="" data-clasYear="">바로가기<i class="xi-long-arrow-right" aria-hidden="true"></i></a>
					</form>
				</div>
			</c:when>
			<c:otherwise>
				<div class="golink_buttonWrap">
				<c:choose>
					<c:when test="${!empty listData}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
						<c:if test ="${itm.sysWidgDetailNm ne null}">
							<a class="golink" target="${itm.sysWidgDetailTrgt}" href="${itm.sysWidgDetailUrl }">${itm.sysWidgDetailNm }</a>
						</c:if>
					</c:forEach>
					</c:when>
					<c:otherwise>
						<a href="" class="golink">바로가기 버튼</a>
						<a href="" class="golink">바로가기 버튼</a>
						<a href="" class="golink">바로가기 버튼</a>
						<a href="" class="golink">바로가기 버튼</a>
					</c:otherwise>
				</c:choose>
				</div>
			</c:otherwise>
		</c:choose>
	</div>
	
	
