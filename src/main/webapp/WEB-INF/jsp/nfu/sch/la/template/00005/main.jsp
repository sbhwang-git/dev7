<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="reqUri" value="${requestScope['javax.servlet.forward.request_uri']}"/>
<c:set var="manageYn" value="N" />
<c:if test="${fn:indexOf(reqUri,'/apple/tm/sysWidg/selectWidgManageDisp.do') > -1 }">
	<c:set var="manageYn" value="Y" />
</c:if>
<c:choose>
	<c:when test="${manageYn eq 'Y'}">
<link href="/css/sch/co/na/ntt.css" rel="stylesheet">	
<script>
	
	$(document).ready(function(){
		// 위젯관리시
		$("a").attr("href","javascript:");
		$("a").attr("target","");
		var addWidgetBtn = "<div class=\"widgOptionAdd widgOption widgOptionCss\" >\n";
		addWidgetBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
		addWidgetBtn += "</div>\n";
		addWidgetBtn += "<div class=\"widgOptionMod widgOption widgOptionCss\" >\n";
		addWidgetBtn += "	<button class=\"widgetUpdate btn btn_dark\" >위젯수정</button>\n";
		addWidgetBtn += "	<button class=\"widgetDelete btn btn_dark\" >위젯삭제</button>\n";
		addWidgetBtn += "</div>";
		
		$(".widgDiv").append(addWidgetBtn);
		
		$("#widgetManage").dialog({
		    autoOpen: true,
		    modal: false,
		    resizeable : false,
		    title: "홈페이지 메인위젯관리",
		    width: 350,
		    height: 100,
		    show:{
		  		effect:"blind",
		  		duration: 100
		    },
		    hide:{
		   	 	effect:"blind",
		   	 	duration: 100
		    },
		    position:{
		    	my:"left top", 
		    	at:"left top"
		    },
			open: function(event, ui){
				$(".ui-dialog-titlebar-close", $(this).parent()).hide(); 
			}
		});	
	});
	
	function showWidgetList(){
		
		$.ajax({
			type: "POST",
			url: "/apple/tm/widg/selectWidgAddInfo.do",
			success:function(result){
				$("#widget").html(result);
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
		
		$("#widget").dialog({
		    autoOpen: true,
		    modal: false,
		    resizeable : false,
		    title: "위젯선택",
		    width: 1024,
		    height: 800,
		    show:{
		  		effect:"blind",
		  		duration: 100
		    },
		    hide:{
		   	 	effect:"blind",
		   	 	duration: 100
		    },
		    position:{
		    	my:"right top", 
		    	at:"right top"
		    },
		    close: function(event, ui){  
		    	$(this).dialog('close');  
			}
		}).dialog('open');	
		
	}
	
	function showWidgetOption(dataSeq){
		
		
		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/selectSysWidgInfo.do",
			data:{
				sysWidgSn : dataSeq,
				sysId : $("#currSysId").val()
			},
			success:function(result){
				$("#widgetOption").html(result);
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
		
		$("#widgetOption").dialog({
		    autoOpen: true,
		    modal: false,
		    resizeable : false,
		    title: "위젯수정",
		    width: 1024,
		    height: 800,
		    show:{
		  		effect:"blind",
		  		duration: 100
		    },
		    hide:{
		   	 	effect:"blind",
		   	 	duration: 100
		    },
		    position:{
		    	my:"right top", 
		    	at:"right top"
		    },
		    close: function(event, ui){  
		    	$(this).dialog('close');  
			}
		}).dialog('open');	
	}
	
	$(document).on("mouseover",".widgDiv",function(){
		if($(this).children(".widgDetail").length > 0){
			$(this).children(".widgOptionAdd").css("display","none");
			$(this).children(".widgOptionMod").css("display","block");
			$(this).children(".widgOptionMod").css("opacity","1.0");
		} else {
			$(this).children(".widgOptionAdd").css("display","block");
			$(this).children(".widgOptionMod").css("display","none");
			$(this).children(".widgOptionAdd").css("opacity","1.0");
		}
	}).on("mouseout",".widgDiv",function(){
		$(this).children(".widgDetail").css("opacity","1.0");
		$(this).children(".widgOption").css("opacity","0.01");
	});
	
	$(document).on("click",".manageSave",function(){
		if(!confirm("위젯을 임시로 저장하시겠습니까?\n\n※ 참고사항.\n임시저장된 위젯은 재관리 할 수 있습니다.")){
    		return null;
    	}
		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/updateSysWidgGroupInfo.do",
			dataType: "json",
			data:{
				sysWidgGroupSn : $("#sysWidgGroupSn").val()
			},
			success:function(result){
				var resultAt = result.resultAt;
				if(resultAt == "S"){
					alert("임시 저장이 완료되었습니다.");
				}else if(resultAt == "V"){
					alert("유효하지 않은 요청입니다.");
				}else if(resultAt == "X"){
					alert("데이터가 존재하지 않습니다.");
				}else {
					alert("임시 저장이 취소되었습니다.");
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
		
			
	});
	
	$(document).on("click",".manageUpdate",function(){
		if(!confirm("위젯을 홈페이지에 적용하시겠습니까?\n\n※ 주의사항.\n진행시 홈페이지에 바로 적용됩니다.")){
    		return null;
    	}
		
		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/updateSysWidgGroupList.do",
			dataType: "json",
			data:{
				sysWidgGroupSn : $("#sysWidgGroupSn").val()
			},
			success:function(result){
				var resultAt = result.resultAt;
				if(resultAt == "S"){
					alert("홈페이지 적용이 완료되었습니다.\n홈페이지 메인위젯관리 화면이 종료됩니다.");
					window.close();
				}else if(resultAt == "V"){
					alert("유효하지 않은 요청입니다.");
				}else if(resultAt == "X"){
					alert("데이터가 존재하지 않습니다.");
				}else {
					alert("홈페이지 적용 중 취소되었습니다.");
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
	});

	$(document).on("click",".manageClose",function(){
		if(!confirm("메인위젯관리를 종료하시겠습니까?\n\n※ 주의사항.\n저장되지 않은 위젯은 화면에 출력되지 않습니다.")){
    		return null;
    	} else {
    		window.close();
    	}
	});
	
	$(document).on("click",".widgetObjAdd",function(){
		if(!confirm("선택한 위젯을 추가하시겠습니까?")){
			return;
		}
		var currWidgId = $("#currWidgetId").val();
		var targetObj = $("#widgDiv"+currWidgId);
		if(targetObj.children(".widgDetail").length > 0){
			targetObj.children(".widgDetail").remove();
		}
		var dataSeq = $(this).attr("data-seq");
		var newObj = $(this).children(".widgetObjView").clone();
		newObj.css("display","block");
		newObj.addClass("widgDetail");
		newObj.removeClass("widgetObjAdd");
		
		targetObj.append(newObj);
		targetObj.attr("data-seq",dataSeq);
		targetObj.children(".widgOption").css("opacity","0.01");
		targetObj.children(".widgOption").css("display","none");
		targetObj.removeClass("noneWidgBg");
		
		var dataId = targetObj.attr("data-id");console.log(dataId);
		
		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/insertSysWidgInfo.do",
			dataType: "json",
			data:{
				sysWidgSn : dataSeq,
				sysWidgGroupSn : $("#sysWidgGroupSn").val(),
				sysId : $("#currSysId").val(),
				sysWidgId : dataId
			},
			success:function(result){
				var resultAt = result.resultAt;
				if(resultAt == "S"){
					targetObj.attr("data-seq",result.sysWidgSn);
					alert("위젯이 추가되었습니다.");
					$("#widget").parent(".ui-dialog").remove();
				} else {
					alert("위젯 추가를 실패하였습니다.");
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
	});
	
	$(document).on("click",".widgetInsert",function(){
		var dataId = $(this).parent().parent(".widgDiv").attr("data-id");
		$("#currWidgetId").val(dataId);
		showWidgetList();
	});
	
	$(document).on("click",".widgetUpdate",function(){
		var dataId = $(this).parent().parent(".widgDiv").attr("data-id");
		$("#currWidgetId").val(dataId);
		var dataSeq = $(this).parent().parent(".widgDiv").attr("data-seq");
		showWidgetOption(dataSeq);
	});
	
	$(document).on("click",".widgetDelete",function(){
		if(!confirm("선택한 위젯을 삭제하시겠습니까?")){
			return;
		}
		var dataId = $(this).parent().parent(".widgDiv").attr("data-id");
		var parentObj = $(this).parent().parent(".widgDiv");
		parentObj.children(".widgDetail").remove();
		$("#widgDiv"+dataId).addClass("noneWidgBg");
		
		var dataSeq = $(this).parent().parent(".widgDiv").attr("data-seq");
		parentObj.attr("data-seq",null);
		
		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/deleteSysWidgInfo.do",
			dataType: "json",
			data:{
				sysWidgSn : dataSeq
			},
			success:function(result){
				var resultAt = result.resultAt;
				if(resultAt == "S"){
					alert("삭제가 완료되었습니다.");
				} else {
					alert("삭제에 실패하였습니다.");
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		});
	});
</script>
<input type="hidden" id="currWidgetId" />
<input type="hidden" id="currSysId" value="${retMap.sysId }"/>
<input type="hidden" id="sysWidgGroupSn" value="${RScurrSysWidgGroupSn }"/>	
	</c:when>
	<c:otherwise>
<script>
	
	$(document).ready(function(){
		
		<c:forEach var="pop" items="${popList }" varStatus="status">
		
		<c:set var="popWidth" value="${pop.popupWidth + 30}" />
		<c:set var="popHeight" value="${pop.popupHeight + 100}" />
		<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList }">
			<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
			<c:set var="fileHeight" value="${fileCnt*20 }" />
			<c:set var="popHeight" value="${popHeight + fileHeight}" />
		</c:if>
		var usePopYN = getCookie("popCookie${pop.popupSeq}");
		if(usePopYN != "hide") {
			$("#"+"popupNormal${pop.popupSeq}").dialog({
			    autoOpen: true,
			    modal: true,
			    resizeable : false,
			    title: "${pop.popupTitle}",
			    width: ${popWidth},
			    height: ${popHeight},
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },						    
			    position: {my:'left+${pop.widthLc} top+${pop.heightLc}', at: 'left top' }
			}).dialog('open');		
		}
		
		</c:forEach>
		
	});
	
</script>	
	</c:otherwise>
</c:choose>


            <div class="main_content"> 
                <div id="widgDiv1" class="widgDiv widgDiv1" data-id="1" data-seq="${RQwidgInfo1.sysWidgSn }">
					<c:if test="${!empty widgDiv1Url }">
						<c:import url="${widgDiv1Url }">
							<c:param name="sysWidgId" value="1" />
						</c:import>
					</c:if>
				</div>
				
                <div id="widgDiv2" class="widgDiv widgDiv2" data-id="2" data-seq="${RQwidgInfo2.sysWidgSn }">
					<c:if test="${!empty widgDiv2Url }">
						<c:import url="${widgDiv2Url }">
							<c:param name="sysWidgId" value="2" />
						</c:import>
					</c:if>
				</div>
				
                <div id="widgDiv3" class="widgDiv widgDiv3" data-id="3" data-seq="${RQwidgInfo3.sysWidgSn }">
					<c:if test="${!empty widgDiv3Url }">
						<c:import url="${widgDiv3Url }">
							<c:param name="sysWidgId" value="3" />
						</c:import>
					</c:if>
				</div>
				
                <div id="widgDiv4" class="widgDiv widgDiv4" data-id="4" data-seq="${RQwidgInfo4.sysWidgSn }">
					<c:if test="${!empty widgDiv4Url }">
						<c:import url="${widgDiv4Url }">
							<c:param name="sysWidgId" value="4" />
						</c:import>
					</c:if>
				</div>
				
                <div id="widgDiv5" class="widgDiv widgDiv5" data-id="5" data-seq="${RQwidgInfo5.sysWidgSn }">
					<c:if test="${!empty widgDiv5Url }">
						<c:import url="${widgDiv5Url }">
							<c:param name="sysWidgId" value="5" />
						</c:import>
					</c:if>
				</div>
				
                <div id="widgDiv6" class="widgDiv widgDiv6" data-id="6" data-seq="${RQwidgInfo6.sysWidgSn }">
					<c:if test="${!empty widgDiv6Url }">
						<c:import url="${widgDiv6Url }">
							<c:param name="sysWidgId" value="6" />
						</c:import>
					</c:if>
				</div>
                <!-- //행사일정 --> 
                
                <div id="widgDiv7" class="widgDiv widgDiv7" data-id="7" data-seq="${RQwidgInfo7.sysWidgSn }">
					<c:if test="${!empty widgDiv7Url }">
						<c:import url="${widgDiv7Url }">
							<c:param name="sysWidgId" value="7" />
						</c:import>
					</c:if>
				</div>
                
                <div id="widgDiv8" class="widgDiv widgDiv8" data-id="8" data-seq="${RQwidgInfo8.sysWidgSn }">
					<c:if test="${!empty widgDiv8Url }">
						<c:import url="${widgDiv8Url }">
							<c:param name="sysWidgId" value="8" />
						</c:import>
					</c:if>
				</div>
                
                <div id="widgDiv9" class="widgDiv widgDiv9" data-id="9" data-seq="${RQwidgInfo9.sysWidgSn }">
					<c:if test="${!empty widgDiv9Url }">
						<c:import url="${widgDiv9Url }">
							<c:param name="sysWidgId" value="9" />
						</c:import>
					</c:if>
				</div>
				
				<div id="widgDiv10" class="widgDiv widgDiv10" data-id="10" data-seq="${RQwidgInfo10.sysWidgSn }">
					<c:if test="${!empty widgDiv10Url }">
						<c:import url="${widgDiv10Url }">
							<c:param name="sysWidgId" value="10" />
						</c:import>
					</c:if>
				</div>
				
				<div id="widgDiv11" class="widgDiv widgDiv11" data-id="11" data-seq="${RQwidgInfo11.sysWidgSn }">
					<c:if test="${!empty widgDiv11Url }">
						<c:import url="${widgDiv11Url }">
							<c:param name="sysWidgId" value="11" />
						</c:import>
					</c:if>
				</div>
                
            </div>
				<!-- 배너존 -->
	            <c:import url="/sub/sch/common/commonBannerZone.jsp"/>
                <!-- 배너존 --> 
<c:choose>
	<c:when test="${manageYn eq 'Y'}">
				<div id="widget" style="display:none; width:100%; height:800px"></div>
				<div id="widgetOption" style="display:none; width:100%; height:800px"></div>
				<div id="widgetManage" class="ac" style="display:none;">
					<button class="manageSave btn btn_blue" >임시저장</button>
					<button class="manageUpdate btn btn_yellow" >홈페이지적용</button>
					<button class="manageClose btn btn_red" >관리종료</button>
				</div>
	</c:when>
	<c:otherwise>
				<!-- 팝업리스트 -->
				<c:forEach var="pop" items="${popList }" varStatus="status">
					<div id="popupNormal${pop.popupSeq }" style="display:none;">
					<c:if test="${pop.popupTemp eq 'A' }">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<div id="popupBg${pop.popupSeq }" style="background:url('${pop.bcrnImagePath}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
							<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
							${pop.popupCn }
							</div>
						</div>
					 </a>
					</c:if>
					<c:if test="${pop.popupTemp eq 'B'}">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<div id="popupBg${pop.popupSeq }" style="background:url('${pop.fileStreCours}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
						<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
							${pop.popupCn }
						</div>
					 </a>
					</c:if>
					<c:if test="${pop.popupTemp eq 'C' }">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<img src="${pop.fileStreCours}" width="${pop.popupWidth}" height="${pop.popupHeight}" alt="${pop.popupTitle }" />
					 </a>
					</c:if>
					<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList }">
					<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
					<c:set var="fileHeight" value="${fileCnt*20 }" />
						<div style="height:${fileHeight}px;padding-top:10px; padding-left:20px; border:1px solid #ddd; ">
							<c:forEach var="files" items="${pop.atchFileList }" varStatus="status">
							첨부자료${status.count } : <a href="javascript:" onclick="javascript:mfn_fileDownload(${files.fileKey})" title="첨부자료 다운로드" style="padding-right:25px; background: url(/images/sch/ap/pm/icoFile.png) right center no-repeat;">${files.orignlFileNm }</a><br/>
							</c:forEach>
						</div>
					</c:if>
						<div style="background-color:#3b568f; height:20px; text-align:right; width:100%"><a href="javascript:" class="popupCookieSet" style="color:#fff" data-seq="${pop.popupSeq}" >하루동안 열지 않음 [ 클릭 ] </a></div>
					</div>
				</c:forEach>
				<!-- /팝업리스트 -->	
	</c:otherwise>
</c:choose>
				            


