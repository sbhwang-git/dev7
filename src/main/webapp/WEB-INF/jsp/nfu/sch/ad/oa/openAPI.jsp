<%@page import="egovframework.com.cmm.service.EgovProperties"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script src="https://www.open.go.kr/api/openAPI.down?apiKey=NaUKDLFC0tF4HefcJiZ/6A==&nstList=Y"></script>
<script src="https://www.open.go.kr/api/openAPI_dec.down?apiKey=NaUKDLFC0tF4HefcJiZ%2F6A%3D%3D&nstList=Y"></script>
<link rel="stylesheet" href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.13/themes/humanity/jquery-ui.css" type="text/css" media="all" />

<%
	String schFileStorePath = EgovProperties.getProperty("Globals.schFileStorePath");
	request.setAttribute("schFileStorePath", schFileStorePath);
%>

<script>



</script>
<script>
	//날짜 셋팅
	var date = new Date();
	var date2 = new Date(date);
	var date3 = new Date(date);
	date2.setMonth(date.getMonth()-1); 
	date3.setMonth(date.getMonth()-3);
	var year  = date.getFullYear();
	var year2  = date2.getFullYear();
	
	var month = date.getMonth() + 1; // 0부터 시작하므로 1더함 더함
	var month1 = date2.getMonth()+ 1; // 1개월전
	var month3 = date3.getMonth()+1 ; // 3개월전
	var day   = date.getDate();
	var day1  = date.getDate() - 6; 
	
	if (("" + month).length == 1) { month = "0" + month; }
	if (("" + month1).length == 1) { month1 = "0" + month1; }
	if (("" + month3).length == 1) { month3 = "0" + month3; }
	
	if (("" + day).length   == 1) { day   = "0" + day;   }
	if (("" + day1).length   == 1) { day1   = "0" + day1;   }
	var Today = year +"."+ month +"."+ day;
	
	var WeekAgo = year +"."+ month +"."+ day1;
	var MonthAgo = year2 +"."+ month1 +"."+ day;
	var MonthAgo3 = year2 +"."+ month3 +"."+ day;

	var WeeKAgodate = new Date(Date.parse(date) - 7 * 1000 * 60 * 60 * 24); //일주일전
	var WeeKAgoMonth = WeeKAgodate.getMonth()+1;
	var WeeKAgoday = WeeKAgodate.getDate();
	if (("" + WeeKAgoday).length   == 1) { WeeKAgoday   = "0" + WeeKAgoday;   }
	if (("" + WeeKAgoMonth).length == 1) { WeeKAgoMonth = "0" + WeeKAgoMonth; }
	WeekAgo =  WeeKAgodate.getFullYear() +"."+ WeeKAgoMonth+"."+ WeeKAgoday;
	 
	/*페이지 로드시*/
	$(document).ready(function() {
		window.isValid_Date	=	function(val) {
			if (val == '')	return true;

			var chk		=	/^(19|20)\d{2}\.([0][1-9]|1[012])\.(0[1-9]|[12][0-9]|3[01])$/;
			if (chk.test(val) == false) 	return;

			return true;
		};

		$(".datepicker").datepicker({
			inline: true,
			monthNamesShort: ["1월","2월","3월","4월","5월","6월","7월","8월","9월","10월","11월","12월"],
			dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'],
			currentText: "오늘",
			closeText: "닫기",
			changeMonth: true,
			changeYear: true,
			showMonthAfterYear: true,
			showButtonPanel: true,
			buttonImage: '/images/sch/com/btn_calendar.png',
			buttonImageOnly: true,
			showOn: "both",
			dateFormat: "yy.mm.dd"
		}).focus(function() {
			$(".ui-datepicker-prev, .ui-datepicker-next").remove();
			$(".ui-datepicker select.ui-datepicker-year option").each(function(){
				if($(this).text().length == 4) {
					$(this).text($(this).text()+"년");
				}
			});
		});

		$('img.ui-datepicker-trigger').css({"cursor":"pointer"});
		$('img.ui-datepicker-trigger').attr("alt", "달력");

		if(typeof openAPI == "undefined"){
			alert("안정적인 정보공개포털 운영을 위한 시스템 정기점검을 실시합니다.\n점검시간 중에는 서비스 이용이 중단되오니 참고하시기 바랍니다.");
			return;
		}
		
		//openAPI.param.display	=	10;
		//openAPI.param.pageNo 	= 	1;
		var sysId = $("[name='sysId']").val();
		
		openAPI.param.nstCd 	= 	"${sysInfo.openapiCode}";
		if (sysId =='macheon-m'){
			openAPI.param.nstCd  = "${sysInfo.schdulInsttCode}";
		}
		//openAPI.param.sort 		= 	"date";
		openAPI.param.fromDt	= 	MonthAgo; //WeekAgo;
		openAPI.param.toDt		= 	Today;
		$("#sdate").val(MonthAgo); //WeekAgo
		$("#edate").val(Today);
		dataLoad();
	});
	
	/*데이터를 쿼리해서 뿌리는 함수*/
	function dataLoad(){
	    //로딩
	    loadingStart();
	   
	    if(typeof openAPI == "undefined"){
			alert("안정적인 정보공개포털 운영을 위한 시스템 정기점검을 실시합니다.\n점검시간 중에는 서비스 이용이 중단되오니 참고하시기 바랍니다.");
	        loadingEnd();
			return;
		}
	    // 데이터 로드
	    openAPI.getList(function(success, error){
	        if(error){
	            //alert("안정적인 정보공개포털 운영을 위한 시스템 점검을 실시합니다.\n점검시간 중에는 서비스 이용이 중단되오니 참고하시기 바랍니다.");
	            alert(error.error);	//api쪽에서 보내오는 에러메시지가 표출되도록 변경
	        }else{
	 		   	for (var i=0; i<openAPI.nstList.length; i++){
	        		var openApiList= JSON.stringify(openAPI.nstList[i]);
	 	        	var openApiCode= openApiList.indexOf('${sysInfo.openapiCode}');
 	        		if(openApiCode > -1){
 	        			
 	        			var chkOpenApiCode = true;
 	        			break;
 	        		}else{
	 	        		var chkOpenApiCode = false;3
 		        	}
	        	}
	    
	 		   	var result = success.data;
	            $("#openBillingTable > tbody").empty();
	            var str = "";
	            var seq = 1;
	            var regdate ="";
	            var dataTitle ="";
	            if(result.length > 0 && chkOpenApiCode == true ){
	                $.each(result, function(index, data){
	                	regdate	=	data.REGDATE;
	                	regdate	=	regdate.substring(0, 4) + "." + regdate.substring(4, 6) + "." + regdate.substring(6, 8);
	                    if(result.length == seq){
	                        str += "<tr class=\"last\">";
	                    }else{
	                        str += "<tr>";
	                    }
	                    str += "<td class=\"al\"><a href=\"javascript:detail(\'"+data.PRDNDT+"\',\'"+data.PRDNNSTRGSTNO+"\')\">" + data.TITLE + "</a></td>";
	                    str += "<td class=\"ac\">" + data.DEPTNM +  "</td>";
	                    
	                    str += "<td class=\"ac\">" + regdate + "</td>";
	                    str += "</tr>";
	                    seq++;
	                });
	            }else{
	            	str += "<tr class=\"last\">";
	                str += "<td class=\"ce bl_w br_w\" colspan=\"8\">검색된 내용이 없습니다.</td>";
	                str += "</tr>";
	            	
	            }
	            $("#openBillingTable > tbody").append(str);

	            $("#totalCount").text(success.info.totalCount);
	            
	        }
	       
	        
	        /*페이징 VIEW*/
	        var strPage 	= "";
	        var totCnt  	= parseInt(success.info.totalCount);
	        var lastPage	= (parseInt(success.info.totalCount) / 10).toFixed(0);
	        var pageNo      = parseInt(success.info.pageNo);
	        var displayRow	= parseInt(success.info.display);
	        var startPageNo = 1;
	        var prePageNo	= 1;
	        var nextPageNo	= 11;
	        
	        $("#nowNAll").text(setComma(pageNo) + " / " + setComma(lastPage));
	        
	        if(String(pageNo).length>1){
	        	startPageNo = parseInt(String(pageNo).substring(0,String(pageNo).length-1)+"1");
	        }
	        
	        if(pageNo<=20){
	        	prePageNo 	= 1;
	        }else{
	        	prePageNo 	= startPageNo-10;
	        }
	        
	        nextPageNo		= (startPageNo+10);
	        if(nextPageNo>=lastPage){
	        	nextPageNo 	= lastPage;
	        }
	        
	        //strPage = strPage + "<li style=\"float: left; margin-left: 200px; padding-right: 10px;cursor: pointer;\" onclick=\"paging(1)\"> 처음 </li>";
	        //strPage = strPage + "<li style=\"float: left; padding-right: 10px;cursor: pointer;\" onclick=\"paging("+prePageNo+")\"> 이전 </li>";
	        
	        if (totCnt>0 && pageNo>=10 && chkOpenApiCode == true) {
		        strPage = strPage + "<li class=\"page-pre\"><a href=\"#wrap\" onclick=\"paging(1)\" class=\"first\"><<</a></li>";
	        	strPage = strPage + "<li class=\"page-pre\"><a href=\"#wrap\" onclick=\"paging("+prePageNo+")\" class=\"first\"><</a></li>";
	        }

	        if (chkOpenApiCode == true){
		        for(var i=startPageNo; i<(startPageNo+10);i++){
		        	
		        	if(i<=lastPage){
		                //strPage = strPage + "<li style=\"float: left; padding-right: 10px;cursor: pointer;\" onclick=\"paging("+i+")\"> "+i+" </li>";
		                if (i==pageNo ) {
		                	strPage = strPage + "<li class=\"active\"><a href=\"#wrap\" onclick=\"paging("+i+")\">"+i+"</a></li>";
		                } else {
		                	strPage = strPage + "<li><a href=\"#wrap\" onclick=\"paging("+i+")\">"+i+"</a></li>";
		                } 
		        		//strPage = strPage + "<li"+pageActive+"><a href=\"#wrap\" onclick=\"paging("+i+")\">"+i+"</a></li>";
		        		
		        	}
		        }
	        }
   
	        //strPage = strPage + "<li style=\"float: left; padding-right: 10px;cursor: pointer;\" onclick=\"paging("+nextPageNo+")\"> 다음 </li>";
	        //strPage = strPage + "<li style=\"float: left; padding-right: 10px;cursor: pointer;\" onclick=\"paging("+lastPage+")\"> 마지막 </li>";
	        if (totCnt>0 && pageNo!=lastPage && chkOpenApiCode==true) {
	        strPage = strPage + "<li class=\"page-next\"><a href=\"#wrap\" onclick=\"paging("+nextPageNo+")\" class=\"last\">></a></li>";
	        strPage = strPage + "<li class=\"page-next\"><a href=\"#wrap\" onclick=\"paging("+lastPage+")\" class=\"last\">>></a></li>";
	        }
	        
	        $("#pageinglist").html(strPage);

	        //로딩 끝
	        loadingEnd();
	    })
	    
	};


	/*페이지를 변경하는 함수*/
	function paging(num){
	    openAPI.param.pageNo = num;
	    dataLoad();
	};

	/*한줄에 표시될 갯수를 바꾸는 함수*/
	function rowCount(value) {
	    openAPI.param.display = value;
	    dataLoad();
	};
	

	function setSrchdate(){
		document.getElementById("sdate").value = WeekAgo;
		document.getElementById("edate").value = Today;
		openAPI.param.fromDt = WeekAgo;
		openAPI.param.toDt = Today;
		dataLoad();
	}


	function setSrchdate1M(){
		document.getElementById("sdate").value = MonthAgo;
		document.getElementById("edate").value = Today;
		openAPI.param.fromDt = MonthAgo;
		openAPI.param.toDt = Today;
		dataLoad();
	}

	function setSrchdate3M(){
		document.getElementById("sdate").value = MonthAgo3;
		document.getElementById("edate").value = Today;
		openAPI.param.fromDt = MonthAgo3;
		openAPI.param.toDt = Today;
		dataLoad();
	}
	/*검색어가 변경되었을경우*/
	function searchTitle(title){
	    openAPI.param.q = title;
	    
	}
	function searchTitle1(){
	    openAPI.param.fromDt = document.getElementById("sdate").value;
		openAPI.param.toDt = document.getElementById("edate").value;
		dataLoad()
	}

	function reLoad(){
		document.getElementById("edate").value = "";
		document.getElementById("sdate").value = "";
		document.getElementById("title").value = "";
		openAPI.param.q = "";
		openAPI.param.fromDt ="";
		openAPI.param.toDt="";
		dataLoad();
	};
	/*정렬변경*/
	function sortChange(sort){
	    openAPI.param.sort = sort;
	    dataLoad();
	}

	/*상세 내용을 불러오는 함수*/
	function detail(prdnDt, prdnNstRgstNo){
	    $("#prdnDt").val(prdnDt);
	    $("#prdnNstRgstNo").val(prdnNstRgstNo);
	    
	    window.open("/${ctx}/api/info.do", "", "width=1024,height=320");
	    
	};	

	/*상세 내용을 불러오는 함수*/
	/* function detail(prdnDt, prdnNstRgstNo) {
		$("#prdnDt").val(prdnDt);
		$("#prdnNstRgstNo").val(prdnNstRgstNo);
		window.open("/index.cne?menuCd=DOM_000000106011002004", "", "width=1024,height=320");
	}; */
	
	/*로딩시작*/
	function loadingStart(){
	    $("#loadingBg").css('display','inline');
	};

	/*로딩끝*/
	function loadingEnd(){
	    $("#loadingBg").css('display','none');
	};

	function setComma ( value )
	{
	    if (value == null || value == ""){
	        return value;
	    }
	    
	    // 소수점 분리
	    var valueArr = value.toString().split(".");
	    
	    var str = valueArr[0].toString();
	        str = str.replace ( /,/g ,'' );
	    var retValue = "";
	 
	    for( var i = 1; i <= str.length; i++ ) {
	        if ( i > 1 && ( i % 3 ) == 1 )
	            retValue = str.charAt ( str.length - i ) + "," + retValue;
	        else
	            retValue = str.charAt ( str.length - i ) + retValue;
	    }
	 
	    return retValue + (valueArr.length > 1 ? "." + valueArr[1] : "");
	}	
	
	function groupMove(targetId,hideClass){
		$("."+hideClass).hide();
		$(".open"+targetId).show(); 
		$(".tab_st li").removeClass("on");
		$(".tab_st li[data-id="+targetId+"]").addClass("on");
		
	}
	function fileDown(year,sysId){
		window.open("/<c:out value="${ctx }"/>/openApi/fileDown.do?year="+year+"&sysId="+sysId);
		
	}
</script>

<c:set var ="sysNm" value=""/>
<c:set var ="sysNm2" value=""/>
<c:set var ="sysId" value="${ctx }"/>
<c:set var ="sysId2" value=""/>
<c:if test="${!empty yearList || !empty yearList2}">
<c:if test="${ctx eq 'hansan-pm' }">
<c:set var ="sysNm" value="한산초등학교"/>
<c:set var ="sysNm2" value="한산중학교"/>
<c:set var ="sysId" value="hansan-p"/>
<c:set var ="sysId2" value="hansan-m"/>
</c:if>
<c:if test="${ctx eq 'seosang-h' }">
<c:set var ="sysNm" value="서상중학교"/>
<c:set var ="sysNm2" value="서상고등학교"/>
<c:set var ="sysId" value="seosang-m"/>
<c:set var ="sysId2" value="seosang-h"/>
</c:if>
<c:if test="${ctx eq 'jinseo-m' }">
<c:set var ="sysNm" value="진서중학교"/>
<c:set var ="sysNm2" value="진서고등학교"/>
<c:set var ="sysId" value="jinseo-m"/>
<c:set var ="sysId2" value="jinseo-h"/>
</c:if>
<c:if test="${ctx eq 'sindeung-mh' }">
<c:set var ="sysNm" value="신등중학교"/>
<c:set var ="sysNm2" value="신등고등학교"/>
<c:set var ="sysId" value="sindeung-m"/>
<c:set var ="sysId2" value="sindeung-h"/>
</c:if>

 	<div>
        <ul class="tab_st tab_li2">
            <li data-id="1" class="on"><a href="javascript:groupMove('1','hideClass')">2019년 이후</a></li>
			<c:if test="${!empty yearList}">
            <li data-id="2" ><a href="javascript:groupMove('2','hideClass')">${sysNm }2019년 이전</a></li>
            </c:if>
            <c:if test="${!empty yearList2}">
            <li data-id="3" ><a href="javascript:groupMove('3','hideClass')">${sysNm2 }2019년 이전</a></li>
            </c:if>
           
        </ul>
    </div>
</c:if>
<div class="hideClass open1"> 
<div class="openApi mgt10">
        	<!-- table -->
            <form name="openApiSearch" method="" action="#">
                    <table cellspacing="0" class="open_api_search" summary="정보목록공개">
                    <caption>정보목록공개</caption>
                    <colgroup>
                        <col width="20%">
                        <col width="80%" >
                    </colgroup>
                    <tbody>
                    <tr>
                        <th scope="row">기관명</th>
                        <td>경상남도교육청</td>
                    </tr>
                    <tr>
                      <th scope="row">기간설정</th>
                      <td>
	                     <div class="btn_st">
	                     	<a title="1주일" class="line mini mgb10" href="javascript:setSrchdate()">1주일</a>
	                     	<a title="1개월" class="line mini mgb10" href="javascript:setSrchdate1M()">1개월</a>
	                     	<a title="3개월" class="line mini mgb10" href="javascript:setSrchdate3M()">3개월</a>
	                     </div>
						<input type="text" name="fromDt" id="sdate" class="datepicker input_text" value=""  width="18px;" height="21px;" placeholder="yyyy.mm.dd" autocomplete="off" title="시작일"/>
						~ <!-- <label for="endDate" class="blind">종료일</label> -->
						<input type="text" name="toDt" id="edate" class="datepicker input_text" value=""  width="18px;" height="21px;" placeholder="yyyy.mm.dd" autocomplete="off" title="종료일"/>
					 	</td>
                    </tr>
                    <tr>
                      <th scope="row">정렬순서</th>
                      <td>
                        
                        <select id="sort" name="sort" onchange="sortChange(this.value)" title="정렬순서">
                        	<option value="date">날짜</option>
                        	<option value="title">제목</option>
                    	</select>
                    	</td>
                    </tr>
                    <tr>
                      <th scope="row"><label for="title">제목검색</label></th>
                      <td><input type="text" name="input4" id="title" style="width:80%;" class="input_text" onchange="searchTitle(this.value)" />
                     
                      </td>
                    </tr>
                   
                    </tbody>
                    </table>
            </form>
            <!-- // table -->
            <!--btn-->
            <div class="btn_st mgt10 ar">
            	<a href="javascript:searchTitle1()" class="blue">검색</a>
            	<a href="javascript:reLoad()" class="line">전체보기</a>
            </div>
            

</div>



	<!-- <span> 전체 <strong><em id="totalCount">1</em></strong> 건  <em id="nowNAll"></em> </span> -->
	<div class="top_box">
		<section class="boardTop">	
			<p class="board-total">
				<span>전체<strong><em id="totalCount">0</em></strong>건</span>
				<span><strong><em id="nowNAll"></em></strong> 페이지</span>
			</p>
			</section>
	</div>
	<div class="BD_list">
		<table border="0" summary="정보목록 테이블" class="grid" id="openBillingTable">
			<caption>정보목록 테이블 : 제목, 담당자, 생성일 등의 정보를 제공합니다.</caption>
            <colgroup>
                <col width="55%">
				<col width="20%">
				<col width="25%">
            </colgroup>
            <thead>
            <tr>
                <th scope="row">제목</th>  <th scope="row">담당자</th> <th scope="row">생성일</th>
            </tr>
            </thead>
            <tbody>

            </tbody>
        </table>
        <div class="ac">
        <ul class="pagination" id="pageinglist">
        </ul>
        </div>
        <input type="hidden" id="prdnDt">
        <input type="hidden" id="prdnNstRgstNo">
    </div>
    <div id="loadingBg"></div>
    </div>
    
    
    <div class="hideClass open2" style="display: none;">
    <form name="listForm" id ="listForm">
    	<input type="hidden" value="" id="fileYear" name="year">
    	<input type="hidden" value="${ctx }" name="sysId"> 
    
	    <div class="box_st3">
            <div class="box pd20">
                <div class="btn_st2 ac">
                   <c:set var="path" value="${schFileStorePath }/openapi/${sysId}/"/>
                    <c:forEach items="${yearList}" var="year">
    					<c:set var="file" value="${fn:replace(year.fileYear,path,'')}"/>
    					<a href="javascript:fileDown('${file}','${sysId}')" class="btn_down"><span>${file}년 정보목록공개 </span></a>
    				</c:forEach>
                  </div>
              </div>
         </div>
	</div> 
	
	<div class="hideClass open3" style="display: none;">
	    <div class="box_st3">
            <div class="box pd20">
                <div class="btn_st2 ac">
                   <c:set var="path2" value="${schFileStorePath }/openapi/${sysId2}/"/>
                    <c:forEach items="${yearList2}" var="year">
    					<c:set var="file" value="${fn:replace(year.fileYear2,path2,'')}"/>
    					<a href="javascript:fileDown('${file}','${sysId2}')" class="btn_down"><span>${file}년 정보목록공개 </span></a>
    				</c:forEach>
                  </div>
              </div>
         </div>
	</div> 
	</form>
	
    
