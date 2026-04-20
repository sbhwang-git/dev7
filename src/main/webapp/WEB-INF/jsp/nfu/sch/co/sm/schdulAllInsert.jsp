<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script src="/js/sch/calendar.js"></script>
<style>
.addBtnDiv{text-align: right;}
.addSchdulTbody{text-align:center;}
.chsTbody{text-align:center;}
.clasNm{text-align:center;}
.clasSchdul{width:80%;text-align:center;}
.addSchdulDiv {padding-top:20px;}
</style>

<script>
$(document).ready(function(){
	$('#pageTitle').text("시간표 관리");
	$('#sideContent h1').text("시간표 관리");
	
	
});


</script>

                <!-- 오른쪽 -->
                    <form method="post" name="MainSchdulForm" id ="MainSchdulForm"  method="post" >
                    <input type="hidden" id="sysId" name="sysId" value="${sysMap.sysId }"/>
                    <input type="hidden" name = "fileName" id="fileName" value=""/>
                     <input type="hidden" id="weeks" name="weeks" value=""/>
                       <input type="hidden" id="insert" name="insert" value="Y"/>
                    
                    <div class="BD_Top"> 
                    &nbsp;&nbsp;     <span style="font-family:NotoM;line-height: 25px; float: left;" >   공통사용여부 : 
	                         <span style="border: 2px solid #c8d1db; border-radius:5px; padding: 3px 9px;">  <input type="radio" id="clasAll1" name="clasAll" value="Y"> 사용
	                        <input type="radio" id="clasAll2" name="clasAll" value="N" checked>미사용</span>  </span> &nbsp;&nbsp; 
	                        <fieldset class="BD_srch"  style="float: left; padding-left: 24px;">
	                        <!-- 셀렉트박스 -->
	                         <div class="BD_term">
	                         <span style="font-family:NotoM">학년</span>&nbsp;<select name="clasGradeCode" id="clasGradeCode">
                    	<option value="">선택</option>
                    <c:forEach var="clsf" items="${deptList }"> 
                    	
                    	<option <c:if test="${sysMap.clasGradeCode eq clsf.clasGradeCode }">selected</c:if> value="${clsf.clasGradeCode }">
                    	<c:choose>
									<c:when test="${fn:contains(clsf.clasGradeCode, 'c')}">
										<c:choose>
											<c:when test="${fn:contains(clsf.clasGradeCode, '08')}">
												<c:set var="clasGradeCode" value="${clsf.clasGroupClass} - ${fn:replace(fn:replace(clsf.clasGradeCode,'c08',''),'c',',')}"/>
											</c:when>
											<c:otherwise>
												<c:set var="clasGradeCode" value="${fn:replace(clsf.clasGradeCode,'c',',')}"/>
											</c:otherwise>
										</c:choose>
										<c:choose>
											<c:when test="${fn:contains(clasGradeCode, '00')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "00", "유치원")}' /><br></c:when>
											<c:when test="${fn:contains(clasGradeCode, '07')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "07", "특수학급")}' /><br></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '201')}"><c:out value='${fn:replace(fn:replace(clsf.clasGradeCode, "201", "유치원"),"c",",")}' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '202')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "202c", "초등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '203')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "203c", "중학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '204')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "204c", "고등학교"),"c",","),"0"," ")}학년' /></c:when>
												<c:when test="${fn:contains(clsf.clasGradeCode, '205')}"><c:out value='${fn:replace(fn:replace(fn:replace(clsf.clasGradeCode, "205c", "전공과"),"c",","),"0"," ")}학년' /></c:when>
											<c:otherwise>
											<c:out value="${fn:replace(clasGradeCode,'0','')}"/>학년<br>
											</c:otherwise>
										</c:choose>
										
									</c:when>
									<c:otherwise>
										<c:choose>
											<c:when test="${fn:contains(clsf.clasGradeCode, '00')}"><c:out value='${fn:replace(clsf.clasGradeCode, "00", "유치원")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '07')}"><c:out value='${fn:replace(clsf.clasGradeCode, "07", "특수학급")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '201')}"><c:out value='${fn:replace(clsf.clasGradeCode, "201", "유치원")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '202')}"><c:out value='${fn:replace(clsf.clasGradeCode, "202", "초등학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '203')}"><c:out value='${fn:replace(clsf.clasGradeCode, "203", "중학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '204')}"><c:out value='${fn:replace(clsf.clasGradeCode, "204", "고등학교")}' /></c:when>
											<c:when test="${fn:contains(clsf.clasGradeCode, '205')}"><c:out value='${fn:replace(clsf.clasGradeCode, "205", "전공과")}' /></c:when>
											<c:otherwise>
				 							<c:out value="${fn:replace(clsf.clasGradeCode,'0','')}"/>학년<br>
											</c:otherwise>
										</c:choose>
									</c:otherwise>
									
								</c:choose>
                    	
                    	</option>
                    </c:forEach>
                
                    
                                        </select>&nbsp;&nbsp;
       <span class="clasNm" style="font-family:NotoM">반</span>&nbsp;<select name="clasNm" class="clasNm" id="clasNm">
                    <option value="">선택</option>
                    <c:if test="${not empty clasNmList }">
                    		<c:forEach var="clas" items="${clasNmList}">
                    		<option <c:if test="${clas.clasNm eq sysMap.clasNm }">selected</c:if> value="${clas.clasNm}">${clas.clasNm }반</option>
                    		</c:forEach>
                    	</c:if>
                    </select>

	                      
                     
	                           </fieldset>
	                            
 <span id="nextWeek" style="font-family:NotoM"></span>
                    <br>
                    <br>
<div style="font-family:NotoM">
							<br/> 기간 :	시작일&nbsp;<span style="color:red">(월요일)</span>&nbsp;
								 <c:set var ="beginDt"><fmt:formatDate value="${schdulInfo.weeksBgndeDate}" pattern="YYYY/MM/dd"/></c:set>
								 <c:set var ="endDt"><fmt:formatDate value="${schdulInfo.weeksEnddeDate}" pattern="YYYY/MM/dd"/></c:set>
										<input name="beginDt" style="width:25%;" title="시작일" id="beginDt" type="text" maxlength="10"  value="${beginDt}" readonly> 
										&nbsp;&nbsp;&nbsp;&nbsp;종료일&nbsp;<span style="color:red">(일요일)</span>&nbsp;
										<input name="endDt" style="width:25%;" title="종료일" id="endDt" type="text" maxlength="10"  value="${endDt}" readonly>
										<br>
											<br/>
									 </div>
						
	                           </div>
	                         
	                         
	                         
	<div class="BD_table">
	<table class="detail_tb dietTb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 </th>
				<td class="font_b">
					<button type="button" id ="dwldFile" title="엑셀다운로드" class="btn btn_green">양식 다운로드</button>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 첨부 </th>
				<td class="font_b">
					<input type="file" name="file" id ="schdulAllFile" size="20" value="" title="일괄등록 양식 첨부"/>
				</td>
			</tr>
		</tbody>
	</table>
  </div>
	                         </form>  
	                         
	                         <div class="ar mgt20">
	<a href="javascript:" id="allInsert" title="등록" class="btn btn_blue">등록</a>
	<a href="/${ctx }/mainSchedul.do" title="취소" class="btn btn_dark">취소</a>	
</div>
<br>
<script>






	$(function () {
		
		$("#allInsert").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
			var beginDt =$("#beginDt").val();
			var endDt =$("#endDt").val();
			var clasAll = $("[name='clasAll']:checked").val();
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasAll == 'N'){
			if(clasNm == ""){
				alert("반을 선택해주세요.");
				return;
			}
			
			if(weeks == ""){
				alert("회차를 선택해주세요.");
				return;
			}
			}
			
			if(beginDt == ""){
				alert("시작일자를 선택해주세요.");
				return;
			}
			if(endDt == ""){
				alert("종료일자 선택해주세요.");
				return;
			}
			
			if ( beginDt >= endDt){
				 alert("기간을 잘못설정하셨습니다.");
				 return;
			}	

			
			
		 	$("#MainSchdulForm").ajaxSubmit({
		 		
				data     : $("#MainSchdulForm").serialize(),
		        url      : "/${ctx}/co/schdul/mainSchdulInsertAllForm.do",
		        dataType : "json",
		        async    : true,
		        success  : function(result){
		        		if ( result.resultAt == 'Y') {
		        				alert("완료되었습니다.");
		        				location.href="/${ctx}//mainSchedul.do";
		        				
		        		} else {
		        			alert("일괄등록 양식이 잘못되었습니다.\n양식을 다시 확인 해주세요 ");
		        			$("#dietAllFile").val("");
		        		}
		        		
				             	
		        },
		    	error    : function(data){   
		    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
				 }
		    }); 
			
		});
		
		
		$("#schdulAllFile").on("change", function () {

		    var file = this.files[0];
		    fileName = file.name
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    
		   if ( filesExt != "xlsx" ) {
		    	alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
		    	$("#schdulAllFile").val("");
		    	
		    } else {
		    	$("#fileName").val(fileName);
		    }

		});
		
		
		$("#clasNm").change(function () {
			var clasNm = $(this).val();
			if(clasNm ==""){
				alert("반을 선택해주세요.");
				return;
			}else{
				
				$.ajax({
					url : "/${ctx}/selectMainMaxWeeks.do",
					data : $("form[name='MainSchdulForm']").serialize(),
					dataType : "json",
					success:function(result){
						 var resultMap  = result;
						   if ( resultMap.resultAt == 'Y') {
							    var maxWeek = resultMap.maxWeek;
							    maxWeek++;
							   	$("#weeks").val(maxWeek);
							   	$("#nextWeek").text(maxWeek+"회차");
						   	
						   }  
				  },
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
				
			}
		});
		
		$("#dwldFile").click(function(){
			$("#MainSchdulForm").attr("action", "/${ctx}/schduldwldFile.do").submit();
		});
		
		
		$("#clasAll1").click(function () {
			$(".clasNm").hide();
			$("#nextWeek").hide();
		});
		
		$("#clasAll2").click(function () {
			$(".clasNm").show();
			$("#nextWeek").show();
		});
		
		//주차 선택시 해당 정보 조회
		$("#clasGradeCode").change(function () {
			
			$.ajax({
				url : "/${ctx}/selectMainClasNm.do",
				data : $("form[name='MainSchdulForm']").serialize(),
				dataType : "json",
				success:function(result){
					 var resultMap  = result;
					   if ( resultMap.resultAt == 'Y') {
						    var codeList = resultMap.clasNmList;
						    var addOption = "";
						    if ( codeList.length > 0 ) {
						    	addOption += "<option value='' title='선택'>선택</option>";
						    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
						    		 	addOption += "<option value = '"+codeList[cd].clasNm+"'>"+codeList[cd].clasNm+"반</option>";	
							  	} 
						    } else {
						    	addOption = "<option value='' title='선택'>선택</option>";
						    }
					    
						   	$("#clasNm").html(addOption);
					   	
					   }  
			  },
				error : function(error) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		});
		
		
		
		$("#beginDt").change(function () {
			var week = ['일', '월', '화', '수', '목', '금', '토'];
			var day = $(this).val();
			var newdate = new Date(day);
			var dayOfWeek = week[new Date(newdate).getDay()];
			if(dayOfWeek == "월"){
				newdate.setDate(newdate.getDate() + 6);
			}else if (dayOfWeek == "화"){
				newdate.setDate(newdate.getDate() + 5);
			}else if (dayOfWeek == "수"){
				newdate.setDate(newdate.getDate() + 4);
			}else if (dayOfWeek == "목"){
				newdate.setDate(newdate.getDate() + 3);
			}else if (dayOfWeek == "금"){
				newdate.setDate(newdate.getDate() + 2);
			}else if (dayOfWeek == "토"){
				newdate.setDate(newdate.getDate() + 1);
			}else if (dayOfWeek == "일"){
				newdate.setDate(newdate.getDate() + 7);
			}
			var nd = new Date(newdate);
			var newDay = dateToYYYYMMDD(nd);
			$("#endDt").val(newDay);
		});
			
		function dateToYYYYMMDD(date){
		    function pad(num) {
		        num = num + '';
		        return num.length < 2 ? '0' + num : num;
		    }
		    
		    return date.getFullYear() + '/' + pad(date.getMonth()+1) + '/' + pad(date.getDate());
		}
	});

</script>