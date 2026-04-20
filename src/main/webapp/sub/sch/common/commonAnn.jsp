<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="sysInfo1" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="sysInfo" value="${sessionScope[sysInfo1] }" />

<c:if test="${sysInfo.ntcnNote eq 'Y' && mobileAt eq 'Y'}">
	<link href="/css/sch/web/common/main_ann.css" rel="stylesheet">
	<script type="text/javascript">
	function classAnnMove(moveAction){
		window.open("about:blank").location.href = "${domainName}/${ctx}/na/ntt/selectAutoNttList.do?clasSaveKey="+moveAction;
	}
		
	$(function(){
		if(bnlocalStorageUse()){
			selectAutoChViewList();
			function selectAutoChViewList(){
				var htmlPrivate="";
				var htmlTotal="";
				var annPList = "<li id='%SPL3'%SPL4><a href='%SPL1'><img src='/images/sch/web/common/sub/icon_ann1.png' ><span>%SPL2</span></a></li>";
				var annTlist = "<li><a href='%STL1' class='left'><span class='left'>%STL2</span></a><a href='%STL3' id='%STL4'%STL5><span class='right'></span></a></li>";
				$.ajax({
					type : "POST",
					url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectAutoChViewList.do",
					success : function(result){
						for(var i=0;i<result.length;i++){
							var clasBbsId = result[i].clasBbsId;
							if(clasBbsId != undefined && clasBbsId !=""){
								var clasGradeCode = result[i].clasGradeCode;
								var clasHmpgNm = result[i].clasHmpgNm;
								var clasDivNm = "";
								var clasVal = result[i].clasSaveKey;
								if(clasGradeCode.length > 0){
									clasGradeCode = clasGradeCode.substring(1,2)+"학년";
								}
								if(clasGradeCode == "0" || clasGradeCode == "0학년"){
									clasGradeCode = "유치원";
								}
								if(clasGradeCode == "7" || clasGradeCode == "7학년"){
									clasGradeCode = "특수학급";
								}
								if(clasHmpgNm.length>0){
									if(clasHmpgNm.substring(clasHmpgNm.length-1,clasHmpgNm.length) != "반"){
										clasDivNm = "반";
									}
								}
								var classMarkCheck = getClassMark(clasVal);
								var classMarkView = " style='display:none;'";
								var classStarMarkView = " class='right off'";
								if(classMarkCheck == "Y"){
									classMarkView = "";
									classStarMarkView = " class='right on'";
								}
								htmlPrivate += fnReplaceAll(annPList.replace("%SPL1", "javascript:classAnnMove(\""+clasVal+"\")").replace("%SPL2",clasGradeCode+" "+clasHmpgNm+clasDivNm).replace("%SPL3",clasVal).replace("%SPL4",classMarkView));
								htmlTotal += fnReplaceAll(annTlist.replace("%STL1", "javascript:classAnnMove(\""+clasVal+"\")").replace("%STL2",clasGradeCode+" "+clasHmpgNm+clasDivNm).replace("%STL3", "javascript:saveClassMark(\""+clasVal+"\",\""+clasGradeCode+" "+clasHmpgNm+clasDivNm+"\")").replace("%STL4","star_"+clasVal).replace("%STL5",classStarMarkView));
							}
	 					}
						$('.ann_list').html(htmlPrivate);
						$('.ann_Tlist').html(htmlTotal);
						$("#ann_tablet1").css("display", "block");
						$("#ann_tablet2").css("display", "block");
						$("#Ann_ListOpen").css("display", "block");
					},
					error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			}
		}else{
			alert("현재 접속하신 브라우저는 즐겨찾기 기능을 사용 할 수 없습니다.\n즐겨찾기 기능을 사용하기 위해서는 다른 브라우저로 접속해주시기\n바랍니다.");
		}
	})
	
	function saveClassMark(clasVal,clasHmpgNm){
		if(getClassMark(clasVal) == "Y"){
			setClassMark(clasVal,"N");
			$("#star_"+clasVal).removeClass("on");
			$("#star_"+clasVal).addClass("off");
			$("#"+clasVal).css("display","none");
			alert("알림장즐겨찾기["+clasHmpgNm+"]가 해제되었습니다.");
		}else{
			setClassMark(clasVal,"Y");
			$("#star_"+clasVal).removeClass("off");
			$("#star_"+clasVal).addClass("on");
			$("#"+clasVal).css("display","block");
			alert("알림장즐겨찾기["+clasHmpgNm+"]가 설정되었습니다.");
		}
	}
	function setClassMark(clasVal,clasSaveAt){
	 	return localStorage.setItem(clasVal, clasSaveAt);
	}

	function getClassMark(clasVal){
	 	return localStorage.getItem(clasVal);
	}
	</script>
							
	<div class="ann_tablet">
		<h2 id="ann_tablet1" style="display:none;">알림장 즐겨찾기</h2>
		<ul id="ann_tablet2" class="ann_list" style="display:none;">
		</ul>
		<a href="#" id="Ann_ListOpen" class="btn_more" style="display:none;">알림장 추가</a> 
		
		<!-- 리스트보기 클릭시 아래 div 스타일 display:block; 로 변경 -->
		<div class="ann_layer_box" style="display:none;">
				<div class="ann_layer">
						<h3>알림장 즐겨찾기 전체목록</h3>
						<ul class="ann_Tlist">
						</ul>
						<a href="javascript:" class="ann_close" id="Ann_ListClose">닫기</a></div>
		</div>
	</div>
	
</c:if>