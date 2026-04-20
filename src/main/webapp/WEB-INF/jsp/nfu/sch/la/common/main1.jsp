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
<link href="/css/sch/ap/tm/widget.css" rel="stylesheet" />
<script>
	
	$(document).ready(function(){
		// 위젯관리시
		$("a").attr("href","javascript:");
		$("a").attr("target","");
		/*
		var addWidgetBtn = "<div class=\"widgOptionAdd widgOption widgOptionCss\" >\n";
		addWidgetBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
		addWidgetBtn += "</div>\n";
		addWidgetBtn += "<div class=\"widgOptionMod widgOption widgOptionCss\" >\n";
		addWidgetBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
		addWidgetBtn += "</div>";
		
		var addWidgetLeftBtn = "<div class=\"widgOptionAdd widgOption widgOptionLeftCss\" >\n";
		addWidgetLeftBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
		addWidgetLeftBtn += "</div>\n";
		addWidgetLeftBtn += "<div class=\"widgOptionMod widgOption widgOptionLeftCss\" >\n";
		addWidgetLeftBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
		addWidgetLeftBtn += "</div>";
		
		var addWidgetTopBtn = "<div class=\"widgOptionAdd widgOption widgOptionTopCss\" >\n";
		addWidgetTopBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
		addWidgetTopBtn += "</div>\n";
		addWidgetTopBtn += "<div class=\"widgOptionMod widgOption widgOptionTopCss\" >\n";
		addWidgetTopBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
		addWidgetTopBtn += "</div>";
		
		var addWidgetLeftTopBtn = "<div class=\"widgOptionAdd widgOption widgOptionLeftTopCss\" >\n";
		addWidgetLeftTopBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
		addWidgetLeftTopBtn += "</div>\n";
		addWidgetLeftTopBtn += "<div class=\"widgOptionMod widgOption widgOptionLeftTopCss\" >\n";
		addWidgetLeftTopBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
		addWidgetLeftTopBtn += "</div>";
		*/
		
		var uniqueNum = 1;
		$(".widgDiv").each(function(){
			if( $(this).attr("data-align") == "left"){
				if( $(this).attr("data-valign") == "top"){
					//$(this).append(addWidgetLeftTopBtn);
					$(this).append(createAddBtn("leftTop",uniqueNum));
					uniqueNum += 1;
				} else {
					//$(this).append(addWidgetLeftBtn);
					$(this).append(createAddBtn("left",uniqueNum));
					uniqueNum += 1;
				}
			} else {
				if( $(this).attr("data-valign") == "top"){
					//$(this).append(addWidgetTopBtn);
					$(this).append(createAddBtn("top",uniqueNum));
					uniqueNum += 1;
				} else {
					//$(this).append(addWidgetBtn);
					$(this).append(createAddBtn("default",uniqueNum));
					uniqueNum += 1;
				}
			}
		});
		
		$("#widgetManage").dialog({
		    autoOpen: true,
		    modal: false,
		    resizeable : false,
		    title: "홈페이지 메인위젯관리",
		    width: 300,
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
		
		widgetOption = $("#widgetOption").dialog({
			draggable:false,
		    autoOpen: false,
		    modal: true,
		    resizeable : false,
		    title: "위젯설정",
		    width: 1024,
		    height: 700,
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
		    	fn_widgRefresh();
			},
			open: function () {
				if ($.ui && $.ui.dialog && $.ui.dialog.prototype._allowInteraction) {
				    var ui_dialog_interaction = $.ui.dialog.prototype._allowInteraction;
				    $.ui.dialog.prototype._allowInteraction = function(e) {
				        if ($(e.target).closest('.select2-dropdown').length) return true;
				        return ui_dialog_interaction.apply(this, arguments);
				    };
				}
			},
			_allowInteraction: function (event) {
				return !!$(event.target).is(".select2-input") || this._super(event);
			}
		});
	})
	
	function createAddBtn(type,key){
		var addBtn = "";
		if(type == "default" ){
			addBtn = "<div class=\"widgOptionAdd widgOption widgOptionCss widgAddOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
			addBtn += "</div>\n";
			addBtn += "<div class=\"widgOptionMod widgOption widgOptionCss widgModOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
			addBtn += "</div>";
		}else if(type == "left" ){		
			var addBtn = "<div class=\"widgOptionAdd widgOption widgOptionLeftCss widgAddOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
			addBtn += "</div>\n";
			addBtn += "<div class=\"widgOptionMod widgOption widgOptionLeftCss widgModOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
			addBtn += "</div>";
		}else if(type == "top" ){
			var addBtn = "<div class=\"widgOptionAdd widgOption widgOptionTopCss widgAddOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
			addBtn += "</div>\n";
			addBtn += "<div class=\"widgOptionMod widgOption widgOptionTopCss widgModOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
			addBtn += "</div>";
		}else if(type == "leftTop" ){
			var addBtn = "<div class=\"widgOptionAdd widgOption widgOptionLeftTopCss widgAddOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetInsert btn btn_dark\" >위젯추가</button>\n";
			addBtn += "</div>\n";
			addBtn += "<div class=\"widgOptionMod widgOption widgOptionLeftTopCss widgModOptionCss"+key+"\" >\n";
			addBtn += "	<button class=\"widgetUpdate btn btn_dark\" ></button>\n";
			addBtn += "</div>";
		}
		return addBtn;
	}
	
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
		
		$("#widgetOption").dialog('open');	
	}
	
	$(document).on("mouseover",".widgDiv",function(){
		if($(this).children().length > 0){
			$(this).children(".widgDetail").css("opacity","0.5");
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
					window.opener.parent.location.reload();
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
    		window.opener.parent.location.reload();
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
	
	function fn_widgRefresh(){
		location.reload();
	}
</script>
<input type="hidden" id="currWidgetId" />
<input type="hidden" id="currSysId" value="${retMap.sysId }"/>
<input type="hidden" id="sysWidgGroupSn" value="${RScurrSysWidgGroupSn }"/>	
	</c:when>
	<c:otherwise>
<style>
.popupZindex {z-index: 9999;}

</style>

<c:set var="SSsysInfo" value="${ssId}_SSsysInfo_${ctx}" />
<c:set var="sysInfo" value="${sessionScope[SSsysInfo]}" />
<script>
$(function () {
	
	
	var sysPopupCall = "${sysPopupCall}";
	var ctx = "${ctx}" 
	if(sysPopupCall == "P"){
		
	$("#listPopup").dialog({
	    autoOpen: true,
	    modal: false,
	    resizeable : false,
	    title: "${htmlTitle} 팝업 목록",
	    width: 380,
	    height: 450,
	    dialogClass: "popupZindex",
	    show:{
	  		effect:"blind",
	  		duration: 100
	    },
	    hide:{
	   	 	effect:"blind",
	   	 	duration: 100
	    },						    
	    position: {my:'left+50 top+137', at: 'left top' }
	}).dialog('open');	
	}
	//리스트 팝업 : 보기, 취소
	$(".viewPopListBtn").click(function(){
		var btnTy = $(this).attr("id");
		
		if ( btnTy == "close" ) {
				//팝업 목록 닫기
				$(".pop_header").hide();	
			
		} else { 			
			$("#listPopup").dialog({
			    autoOpen: true,
			    modal: false,
			    resizeable : false,
			    title: "${htmlTitle} 팝업 목록",
			    width: 380,
			    height: 450,
			    dialogClass: "popupZindex",
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },						    
			    position: {my:'left+50 top+137', at: 'left top' }
			}).dialog('open');	
			
		}
		
	});
	
	//리스트 팝업 : 팝업 보기 
	$(".viewPopupBtn").click(function(){
		var popupSn = $(this).attr("data-seq");
		var popupTitle = $(this).attr("title"); 
		var popupWidth = $("#popupData"+popupSn).attr("data-width");
		var popupHeight = $("#popupData"+popupSn).attr("data-height");
		var popupWidthLc = $("#popupData"+popupSn).attr("data-widthLc");
		var popupHeightLc = $("#popupData"+popupSn).attr("data-heightLc");
		var popupFileId = $("#popupData"+popupSn).attr("data-fileId");
		var popupFileList = $("#popupData"+popupSn).attr("data-fileList");
		
		
		var fileHeight = "";
		if( popupFileId != "" && popupFileList != "" ) {
			fileHeight = popupFileList.split("},").length;
			popupHeight = parseInt(popupHeight) + parseInt(fileHeight)*20;
			popupWidth = parseInt(popupWidth) + parseInt(fileHeight)*5;
			
		}
		
			$("#popupNormal"+popupSn).dialog({
			    autoOpen: true,
			    modal: false,
			    resizeable : false,
			    title: popupTitle,
			    width: popupWidth,
			    height: popupHeight,
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },		
			    close:function(event,ui){
			    	$("video").load();
			    },
			    position: {my:'left+'+popupWidthLc+' top+'+popupHeightLc+'', at: 'left top'}
			}).dialog('open');	
		
	});
	
	
	
});
	
$(document).ready(function(){
	// 리스트 팝업 호출 여부	
	var popCallAt = "<c:out value="${popCallAt}"/>";
	var sysId ="<c:out value="${ctx}"/>";
	// 팝업 호출 : 기본 창 팝업
		<c:forEach var="pop" items="${popNList}" varStatus="status">//main2에서 팝업을 그려놓고 main1에서 호출
		<c:if test="${pop.popcall eq 'P'}">
			<c:set var="popWidth" value="${pop.popupWidth + 30}" />
			<c:set var="popHeight" value="${pop.popupHeight + 100}" />
			<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList }">
				<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
				<c:set var="fileHeight" value="${fileCnt*50 }" />
				<c:set var="popHeight" value="${popHeight + fileHeight}" />
			</c:if>
			
			var popupWidthLc = parseInt(<c:out value="${pop.widthLc}"/>);
			var popupheightLc = parseInt(<c:out value="${pop.heightLc}"/>);
			var usePopYN = getCookie("popCookie${pop.popupInsttSn}");
			/* 좌측메뉴와 겹침 현상으로 인한 해당 템플릿 예외처리 (팝업 왼쪽값 증가)*/
				<c:if test="${sysInfo.tmplatId eq '00121'}">
					popupWidthLc = popupWidthLc+220;
				</c:if>
				var popupInsttSn = "${pop.popupSn}";
			
		if(usePopYN != "hide") {
		
				$("#"+"popupNormal${pop.popupInsttSn}").dialog({
				    autoOpen: true,
				    modal: false,
				    resizeable : false,
				    title: "${pop.popupTitle}",
				    width: "${popWidth}",
				    height: "${popHeight}",
				    dialogClass: "showpop "+ popupInsttSn ,	
				    show:{
				  		effect:"blind",
				  		duration: 100
				    },
				    hide:{
				   	 	effect:"blind",
				   	 	duration: 100
				    },	
				    close:function(event,ui){
				    	$("video").load();
				    },
				    position: {my:'left+'+popupWidthLc+' top+'+popupheightLc+'', at: 'left top'}
				}).dialog('open');	
				$("#"+"popupNormal${pop.popupInsttSn}").closest(".ui-dialog").addClass("pop_ui");
			
			
		}
	
		
		</c:if>
		</c:forEach>
		var schdulPopupCall ="${schdulPopupCall}";
		
		if(( sysId =='gn-p') && (schdulPopupCall =='Y' || schdulPopupCall == '')){
			$("#mainSchdul").dialog({
			    autoOpen: true,
			    modal: false,
			    resizeable : false,
			    title: "시간표",
			    width: "auto",
			    height: "auto",
			    dialogClass: "showpop",	
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },					
			    position: {my:'left+0 top+0', at: 'left top'}
			}).dialog('open');	
			$("mainSchdul").closest(".ui-dialog").addClass("pop_ui");	
			}
		
	//만족도 조사
	$("#"+"popupNormal12345").dialog({
			    autoOpen: true,
			    modal: false,
			    resizeable : false,
			    title: "2024년도 학교홈페이지 만족도 조사",
			    width: "auto",
			    height: "auto",
			    dialogClass: "showpop",	
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },	
			    close:function(event,ui){
			    	$("video").load();
			    },
			    position:  {my:'left+0 top+0', at: 'left top'}
			}).dialog('open');	
			$("#"+"popupNormal${pop.popupInsttSn}").closest(".ui-dialog").addClass("pop_ui");
	 
	
});
	
</script>	
	</c:otherwise>
</c:choose>





