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
                    <form method="post" name="MainSchdulForm" id ="MainSchdulForm" method="post">
                    <input type="hidden" id="schdulManageSn" name="schdulManageSn" value="${schdulInfo.schdulManageSn }"/>
                    <input type="hidden" id="sysId" name="sysId" value="${sysMap.sysId }"/>
                    <input type="hidden" id="insert" name="insert" value="Y"/>
                    <input type="hidden" id="weeks" name="weeks" value=""/>
                    
                    <div class="BD_Top"> 
                     &nbsp;&nbsp;     <span style="font-family:NotoM;line-height: 25px; float: left;" >   공통사용여부 
	                      <span style="border: 2px solid #c8d1db; border-radius:5px; padding: 3px 9px;">	   <input type="radio" id="clasAll1" name="clasAll" value="Y"> 사용
	                        <input type="radio" id="clasAll2" name="clasAll" value="N" checked>미사용</span></span> 
	                        
	                           <fieldset class="BD_srch "style="float:left;     padding-left: 24px;">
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
       <span class="clasNm" style="font-family:NotoM">반</span>&nbsp;<select name="clasNm" id="clasNm" class="clasNm">
                    <option value="">선택</option>
                    <c:if test="${not empty clasNmList }">
                    		<c:forEach var="clas" items="${clasNmList}">
                    		<option <c:if test="${clas.clasNm eq sysMap.clasNm }">selected</c:if> value="${clas.clasNm}">${clas.clasNm }반</option>
                    		</c:forEach>
                    	</c:if>
                    </select>&nbsp;&nbsp;
	                         
	                          &nbsp;&nbsp;<span id="nextWeek" style="font-family:NotoM"></span>
	                           </fieldset>
	                     
                    <br>
                    <br>
<div style="font-family:NotoM">
							<br/> 기간 :	시작일&nbsp;<span style="color:red">(월요일)</span>&nbsp;
								 <c:set var ="beginDt"><fmt:formatDate value="${schdulInfo.weeksBgndeDate}" pattern="YYYY/MM/dd"/></c:set>
								 <c:set var ="endDt"><fmt:formatDate value="${schdulInfo.weeksEnddeDate}" pattern="YYYY/MM/dd"/></c:set>
										<input name="beginDt" style="width:20%;"title="시작일" id="beginDt" type="text" maxlength="10"  value="${beginDt}" readonly> 
										&nbsp;&nbsp;&nbsp;&nbsp;종료일&nbsp;<span style="color:red">(일요일)</span>&nbsp;
										<input name="endDt" style="width:20%;"title="종료일" id="endDt" type="text" maxlength="10"  value="${endDt}" readonly>
										<br>
											<br/>
									 </div>
						
	                           </div>
	                           
<br>
<br>                                     
	               <!-- 시간표 추가 하기 -->
				   <div class="addSchdulDiv">
                          	<div class="addBtnDiv">
                          	
                            	<span style="font-family:NotoM; color:blue;float: left; padding-top: 9px;">링크 주소는 http:// 또는 https:// 를 포함하여 작성</span>&nbsp;&nbsp;<a href="javascript:" class="btn btn_yellow" id ="saveSchdulBtn" >저장하기</a>
                            	<a href="javascript:" class="btn btn_green" id ="addClas" >표추가</a>
                            	
                            	<a href="javascript:" class="btn btn_red" id ="clearBtn" >초기화</a>
                            	
                            	
                            	<a href="/${ctx }/mainSchedul.do" class="btn btn_dark" id ="" >돌아가기</a>
                            </div>
                          
                          <div class="table_st">
                         	<table>
                         	
							  <tr>
							    <th></th>
							    <th></th>
							    <th>월</th>
							    <th>화</th>
							    <th>수</th>
							    <th>목</th>
							    <th>금</th>
							  </tr>
							  <tr>
							    <td class="clasCk" rowspan="4">1교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul01"  style="width:100px;"></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul01"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul01" ></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul01" ></td>
							    <td><input type="text" style="width:100px;" name="friSchdul01" ></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo01"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesInfo01"  style="width:100px;" ></td>
							    <td><input type="text" name="wedInfo01"  style="width:100px;" ></td>
							    <td><input type="text" name="thurInfo01"  style="width:100px;"></td>
							     <td><input type="text" name="friInfo01"  style="width:100px;"></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle01"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLinkTitle01"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLinkTitle01"  style="width:100px;"></td>
							    <td><input type="text" name="thurLinkTitle01"  style="width:100px;"></td>
							     <td><input type="text" name="friLinkTitle01"  style="width:100px;" ></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink01"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLink01"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLink01"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLink01"  style="width:100px;" ></td>
							     <td><input type="text" name="friLink01"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td class="clasCk" rowspan="4">2교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul02"  style="width:100px;" ></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul02" ></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul02" ></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul02" ></td>
							    <td><input type="text" style="width:100px;" name="friSchdul02"></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo02"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesInfo02"  style="width:100px;" ></td>
							    <td><input type="text" name="wedInfo02"  style="width:100px;" ></td>
							    <td><input type="text" name="thurInfo02"  style="width:100px;" ></td>
							     <td><input type="text" name="friInfo02"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle02"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLinkTitle02"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLinkTitle02"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLinkTitle02"  style="width:100px;" ></td>
							     <td><input type="text" name="friLinkTitle02"  style="width:100px;" ></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink02"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLink02"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLink02"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLink02"  style="width:100px;" ></td>
							     <td><input type="text" name="friLink02"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td class="clasCk" rowspan="4">3교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul03"  style="width:100px;" ></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul03" ></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul03" ></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul03" ></td>
							    <td><input type="text" style="width:100px;" name="friSchdul03" ></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo03"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesInfo03"  style="width:100px;" ></td>
							    <td><input type="text" name="wedInfo03"  style="width:100px;" ></td>
							    <td><input type="text" name="thurInfo03"  style="width:100px;" ></td>
							     <td><input type="text" name="friInfo03"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle03"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLinkTitle03"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLinkTitle03"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLinkTitle03"  style="width:100px;" ></td>
							     <td><input type="text" name="friLinkTitle03"  style="width:100px;" ></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink03"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLink03"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLink03"  style="width:100px;"></td>
							    <td><input type="text" name="thurLink03"  style="width:100px;" ></td>
							     <td><input type="text" name="friLink03"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td class="clasCk" rowspan="4">4교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul04"  style="width:100px;" ></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul04"></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul04" ></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul04" ></td>
							    <td><input type="text" style="width:100px;" name="friSchdul04" ></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo04"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesInfo04"  style="width:100px;" ></td>
							    <td><input type="text" name="wedInfo04"  style="width:100px;"></td>
							    <td><input type="text" name="thurInfo04"  style="width:100px;" ></td>
							     <td><input type="text" name="friInfo04"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle04"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLinkTitle04"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLinkTitle04"  style="width:100px;"></td>
							    <td><input type="text" name="thurLinkTitle04"  style="width:100px;" ></td>
							     <td><input type="text" name="friLinkTitle04"  style="width:100px;" ></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink04"  style="width:100px;"></td>
							    <td><input type="text" name="tuesLink04"  style="width:100px;"></td>
							    <td><input type="text" name="wedLink04"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLink04"  style="width:100px;" ></td>
							     <td><input type="text" name="friLink04"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td class="clasCk" rowspan="4">5교시</td>
							    <td >과목</td>
							    <td><input type="text" name="monSchdul05"  style="width:100px;" ></td>
							    <td><input type="text" style="width:100px;" name="tuesSchdul05" ></td>
							    <td><input type="text" style="width:100px;" name="wedSchdul05" ></td>
							    <td><input type="text" style="width:100px;" name="thurSchdul05" ></td>
							    <td><input type="text" style="width:100px;" name="friSchdul05" ></td>
							  </tr>
							  <tr>
							    <td>주제</td>
							    <td><input type="text" name="monInfo05"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesInfo05"  style="width:100px;" ></td>
							    <td><input type="text" name="wedInfo05"  style="width:100px;" ></td>
							    <td><input type="text" name="thurInfo05"  style="width:100px;" ></td>
							     <td><input type="text" name="friInfo05"  style="width:100px;" ></td>
							  </tr>
							  <tr>
							    <td>링크제목</td>
							    <td><input type="text" name="monLinkTitle05"  style="width:100px;" ></td>
							    <td><input type="text" name="tuesLinkTitle05"  style="width:100px;" ></td>
							    <td><input type="text" name="wedLinkTitle05"  style="width:100px;" ></td>
							    <td><input type="text" name="thurLinkTitle05"  style="width:100px;" ></td>
							     <td><input type="text" name="friLinkTitle05"  style="width:100px;" ></td>
							  </tr>
							   <tr>
							    <td>링크</td>
							    <td><input type="text" name="monLink05"  style="width:100px;"></td>
							    <td><input type="text" name="tuesLink05"  style="width:100px;"></td>
							    <td><input type="text" name="wedLink05"  style="width:100px;"></td>
							    <td><input type="text" name="thurLink05"  style="width:100px;" ></td>
							     <td><input type="text" name="friLink05"  style="width:100px;" ></td>
							  </tr>
							  
							  
							</table>
                          </div>
				   </form>
				   </div>
				   	
<script>
//시간표 추가하기


	$(function () {
		
		$("#clasAll1").click(function () {
			$(".clasNm").hide();
			$("#nextWeek").hide();
		});
		
		$("#clasAll2").click(function () {
			$(".clasNm").show();
			$("#nextWeek").show();
		});
	
		$("#addClas").click(function () {
			var clasCount =$(".clasCk").length;
			var clas =$(".clasCk").length;
			if(clasCount >= 15){
				alert("15개까지 추가가 가능합니다.");
				return;
			}
			clasCount++;
			clas++;
			if(clasCount < 10){
				clasCount = "0" +clasCount;
			}
			var addHtml="";
			addHtml += '<tr><td class="clasCk" rowspan="4">'+clas+'교시</td><td >과목</td><td><input type="text" name="monSchdul'+clasCount+'"  style="width:100px;" ></td>';
			addHtml += '<td><input type="text" style="width:100px;" name="tuesSchdul'+clasCount+'" ></td><td><input type="text" style="width:100px;" name="wedSchdul'+clasCount+'" ></td>';
			addHtml += '<td><input type="text" style="width:100px;" name="thurSchdul'+clasCount+'" ></td><td><input type="text" style="width:100px;" name="friSchdul'+clasCount+'" ></td></tr>';
			addHtml += '<tr><td>주제</td><td><input type="text" name="monInfo'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="tuesInfo'+clasCount+'"  style="width:100px;" ></td>';
			addHtml += '<td><input type="text" name="wedInfo'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="thurInfo'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="friInfo'+clasCount+'"  style="width:100px;" ></td></tr><tr><td>링크제목</td><td><input type="text" name="monLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="tuesLinkTitle'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="wedLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='<td><input type="text" name="thurLinkTitle'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="friLinkTitle'+clasCount+'"  style="width:100px;" ></td>';
			addHtml +='</tr><tr><td>링크</td><td><input type="text" name="monLink'+clasCount+'"  style="width:100px;"></td><td><input type="text" name="tuesLink'+clasCount+'"  style="width:100px;"></td>';
			addHtml +='<td><input type="text" name="wedLink'+clasCount+'"  style="width:100px;"></td><td><input type="text" name="thurLink'+clasCount+'"  style="width:100px;" ></td><td><input type="text" name="friLink'+clasCount+'"  style="width:100px;" ></tr>';
			 $(".table_st tr:last").after(addHtml);
			
	
		});
		
		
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
		
		$("#clearBtn").click(function () {
			$(".table_st input").val("");
		});
		
		
		$("#deleteSchdulBtn").click(function () {
			var clasGradeCode = $("#clasGradeCode").val();
			var clasNm = $("#clasNm").val();
			var weeks = $("#weeks").val();
			var beginDt =$("#beginDt").val();
			var endDt =$("#endDt").val();
		
			if(clasGradeCode == ""){
				alert("학년을 선택해주세요.");
				return;
			}
			if(clasNm == ""){
				alert("반을 선택헤주세요.");
				return;
			}
			if(weeks == ""){
				alert("회차를 선택해주세요.");
				return;
			}
			
			var schdulManageSn = $("#schdulManageSn").val();
			if(schdulManageSn == "" || schdulManageSn == "0"){
				alert("선택된 회차의 시간표가 존재하지 않습니다.");
				return;
			}
			
			if(confirm(clasNm+"반의"+weeks+"회차시간표를 삭제하시겠습니까?")){
			
				$.ajax({
					url : "/${ctx}/mainSchedulDelete.do",
					data : $("form[name='MainSchdulForm']").serialize(),
					dataType : "json",
					success:function(data){
						if(data.resultAt == "Y"){
							alert("삭제가 완료되었습니다.")
							$("#MainSchdulForm").action = "/${ctx}/mainSchedulInfo.do";
							$("#MainSchdulForm").submit();
						}else{
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					},
					error : function(error) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
				
			}
		});
		
		
		
		//등록
		$("#saveSchdulBtn").click(function () {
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
			
			$.ajax({
				url : "/${ctx}/mainSchedulSave.do",
				data : $("form[name='MainSchdulForm']").serialize(),
				dataType : "json",
				type : "POST",
				success:function(data){
					if(data.resultAt == "Y"){
						alert("저장이 완료되었습니다.")
						location.href="/${ctx}/mainSchedul.do";
					}else{
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				},
				error : function(error) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		});
		
		$(".table_st ").on('click','input',function () {
			var clas= $("#clasGradeCode").val();
			var clasNm= $("#clasNm").val();
			var weeks= $("#weeks").val();
			var clasAll = $("[name='clasAll']:checked").val();
			
			
			if(clas == "" ){
				alert("학년을 선택해주세요");
				$("#clasGradeCode").focus();
				
				return;
				
			}else if (clasNm=="" && clasAll=='N' ){
				alert("반을 선택해주세요");
				$("#clasNm").focus();
				return;
			}else if(weeks =="" && clasAll=='N'){
				alert("회차를 선택해주세요");
				$("#weeks").focus();
				return;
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