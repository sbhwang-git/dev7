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
					$('#widgClasGradeCode').html(htmlGrade);
					$('#widgClasHmpgNm').html(htmlClass);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
		
		$('#widgClasGradeCode').on('change',function(){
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
						$('#widgClasHmpgNm').html(htmlClass);
						classMoveInfo("widgClasGradeCode");
					},
					error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			});
		  
			$('#widgClasHmpgNm').on('change',function(){
				classMoveInfo("widgClasHmpgNm");
			});
		
		})
		
	</script>

	<c:choose>
		<c:when test="${listData[0].sysWidgTy eq 'HTML' || empty listData}">
<div class="class113">
<span class="imgBg"><img src="/images/sch/template/00313/main/113_img_class.png" alt="우리반 홈페이지아이콘"></span>  
		<h2>우리반 홈페이지</h2>
			<form name="srchForm" method="post">
					<div class="class_box">   
					<span>
							<select name="clasGradeCode" title="학년선택" class="selTxt" id="widgClasGradeCode">
								<option value="">전체</option>
							</select>
					</span>
					<span>
							<select name="clasHmpgNm" title="반선택" class="selTxt" id="widgClasHmpgNm">
								<option value="">전체</option>
							</select>
					</span>
						
					</div>
					<button  type="button" id="moveClass" class="btnSearch" data-clasHmpgId="" data-clasYear="" ><span style="color:white;">바로가기</span></button>
					
			</form>
			</div>
		</c:when>
		<c:otherwise>
			<div class="classlink113 ">
			<c:choose>
				<c:when test="${!empty listData}">
					<ul> 
						<c:forEach var="itm" items="${listData}" varStatus="status">
						<c:if test ="${itm.sysWidgDetailNm ne null && status.count le 5}">
							<li><a target="${itm.sysWidgDetailTrgt}" href="${itm.sysWidgDetailUrl }">${itm.sysWidgDetailNm }</a></li>
						</c:if>
						</c:forEach>
					</ul>
				</c:when>
			<c:otherwise>
				<ul>
					<li><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
					<li><a href="">바로가기바로가기바로가기바로가기바로가기</a></li>
				</ul>
			</c:otherwise>
			</c:choose>
		</div>
		</c:otherwise>
	</c:choose>


