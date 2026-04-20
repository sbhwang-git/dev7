<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.addBtnDiv{text-align: right;}
.addSchdulTbody{text-align:center;}
.chsTbody{text-align:center;}
.clasNm{text-align:center;}
.addSchdulDiv{margin-top:80px;}
.clasSchdul{width:80%;text-align:center;}
</style>

<script>
$(document).ready(function(){
	$('#pageTitle').text("시간표 관리");
	$('#subContent h1').text("시간표 관리");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>

                <!-- 오른쪽 -->
                    <form method="post" name="chSchdulForm" id ="chSchdulForm" method="post">            
                    <input type="hidden" id="sysNm" name="sysNm" value=""/>  
                    <c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear"  value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                	<input type="hidden" id = "chCnt" name="chCnt" value="" />
                    
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">시간표 목록</h6>
                       <div class="BD_list">
                        <table class="basic_tb chsTb" id = "chsTb">
                        	<colgroup>
	                            <col style="width:4%;">
	                            <col style="width:13%;">
	                            <col style="width:13%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:7%;">
                            </colgroup>
                            <thead>
                                <tr>
                                      <th class="ac">교시</th>
                                      <th class="ac">시작시간</th>
                                      <th class="ac">종료시간</th>
                                      <th class="ac">월</th>
                                      <th class="ac">화</th>
                                      <th class="ac">수</th>
                                      <th class="ac">목</th>
                                      <th class="ac">금</th>
<!--                                       <th class="ac">토</th> -->
<!--                                       <th class="ac">일</th> -->
                                      <th class="ac"></th>
                               </tr>
                             </thead>
                            <tbody class ="chsTbody" id="chsTbody" >
                            <c:forEach var="schdul" items="${chSchdulList }" varStatus="status">
                            <input type="hidden" name="clasSchdulSn${status.index }" value="${schdul.clasSchdulSn }">
                            	<tr>
                            	  <td><input type='text' class='clasSchdul'  id='clasSchdulPd<c:out value="${schdul.clasSchdulSn }"/>'  name='clasSchdulPd${status.index }'  value='<c:out value="${schdul.clasSchdulPd }"/>' title='교시 입력란' /></td>
                            	  <td>
                            	  <select id = "clasBeginTime<c:out value="${schdul.clasSchdulSn }"/>" name="clasBeginTime${status.index }" class="clasTime">
                            	  <option value="" title="선택">선택</option>
									<c:forEach var="bt" begin="06" end="24" step="1">
									 <option value="<c:out value="${bt }"/>" title="<c:out value="${bt }"/>" <c:if test="${schdul.clasBeginTime == bt }">selected</c:if> ><c:out value="${bt }"/></option>
									</c:forEach>
									                            	   
                            	  </select>
                            	  &nbsp;시
                            	  <select id = "clasBeginMnt<c:out value="${schdul.clasSchdulSn }"/>" name="clasBeginMnt${status.index }" class="clasMnt">
                            	  <option value="" title="선택">선택</option>
									<c:forEach var="bm" begin="00" end="59" step="1">
									 <option value="<c:out value="${bm }"/>" title="<c:out value="${bm }" />" <c:if test="${schdul.clasBeginMnt == bm }">selected</c:if> ><c:out value="${bm }"/></option>
									</c:forEach>                            	  
                            	  </select>
                            	  &nbsp;분
                            	  </td>
								  <td>
								  <select id = "clasEndTime<c:out value="${schdul.clasSchdulSn }"/>" name="clasEndTime${status.index }" class="clasTime">
								  <option value="" title="선택">선택</option>
									<c:forEach var="et" begin="06" end="24" step="1">
									 <option value="<c:out value="${et }"/>" title="<c:out value="${et }"/>" <c:if test="${schdul.clasEndTime == et }">selected</c:if> ><c:out value="${et }"/></option>
									</c:forEach>                            	  
                            	  </select>
                            	  &nbsp;시
                            	  <select id = "clasEndMnt<c:out value="${schdul.clasSchdulSn }"/>" name="clasEndMnt${status.index }" class="clasMnt">
                            	  <option value="" title="선택">선택</option>
									<c:forEach var="em" begin="00" end="59" step="1">
									 <option value="<c:out value="${em }"/>" title="<c:out value="${em }"/>" <c:if test="${schdul.clasEndMnt == em }">selected</c:if> ><c:out value="${em }"/></option>
									</c:forEach>                            	  
                            	  </select>
                            	  &nbsp;분
								  </td>
								  <td><input type='text' class='clasSchdul'  id='clasMonSchdul<c:out value="${schdul.clasSchdulSn }"/>'  name='clasMonSchdul${status.index }'  value='<c:out value="${schdul.clasMonSchdul}"/>'  title='월요일시간표 입력란'/></td>
								  <td><input type='text' class='clasSchdul'  id='clasTuesSchdul<c:out value="${schdul.clasSchdulSn }"/>' name='clasTuesSchdul${status.index }' value='<c:out value="${schdul.clasTuesSchdul}"/>' title='화요일시간표 입력란'/></td>
								  <td><input type='text' class='clasSchdul'  id='clasWedSchdul<c:out value="${schdul.clasSchdulSn }"/>'  name='clasWedSchdul${status.index }'  value='<c:out value="${schdul.clasWedSchdul}"/>'  title='수요일시간표 입력란'/></td>
								  <td><input type='text' class='clasSchdul'  id='clasThurSchdul<c:out value="${schdul.clasSchdulSn }"/>' name='clasThurSchdul${status.index }' value='<c:out value="${schdul.clasThurSchdul}"/>' title='목요일시간표 입력란'/></td>
								  <td><input type='text' class='clasSchdul'  id='clasFriSchdul<c:out value="${schdul.clasSchdulSn }"/>'  name='clasFriSchdul${status.index }'  value='<c:out value="${schdul.clasFriSchdul}"/>'  title='금요일시간표 입력란'/></td>
								 <input type='hidden' class='clasSchdul'  id='clasSatSchdul<c:out value="${schdul.clasSchdulSn }"/>'  name='clasSatSchdul${status.index }'  value='<c:out value="${schdul.clasSatSchdul}"/>'  title='토요일시간표 입력란'/>
								  <input type='hidden' class='clasSchdul'  id='clasSunSchdul<c:out value="${schdul.clasSchdulSn }"/>'  name='clasSunSchdul${status.index }'  value='<c:out value="${schdul.clasSunSchdul}"/>'  title='일요일시간표 입력란'/>
								  <td>
								  	
								  	<button type="button" class='btn_S btn_red' onClick ="javascript:updateClasSchdul('D','<c:out value="${schdul.clasSchdulSn }"/>')" id="updateBtn">삭제</button>
								  </td>
						    	</tr>
                       		</c:forEach>
                           	</tbody>
                        </table>
                        </div>
                        <div class="mgt15 ar">
                        <button type="button" class='btn btn_blue' onClick ="javascript:updateSchdulAll()" id="updateBtn">수정</button>
                        </div>
                     </form>
	               
	               <!-- 시간표 추가 하기 -->
				   <div class="addSchdulDiv">
				   <form method="post" name="addChSchdulForm" id ="addChSchdulForm" method="post">
				   	   <input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${cvMap.clasHmpgId }"/>"/>
                       <input type= "hidden" id = "scCnt" name="scCnt" value=""/>
                         <h6 class="tit2 mgt20">시간표 추가하기
                          	<div class="addBtnDiv">
                             <a href="javascript:" class="btn btn_green" id ="addSchdulBtn">추가하기</a>
                             <a href="javascript:" class="btn btn_yellow" id ="insertSchdulBtn" onClick="javascript:">저장하기</a>
                            </div>
                          </h6>
                          
                          <div class="BD_list">
                          <table class="basic_tb addClasTb">
                          	<colgroup>
	                            <col style="width:9%;">
	                            <col style="width:13%;">
	                            <col style="width:13%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:9%;">
	                            <col style="width:2%;">
                            </colgroup>
                            <thead>
                                <tr>
                                      <th class="ac">교시</th>
                                      <th class="ac">시작시간</th>
                                      <th class="ac">종료시간</th>
                                      <th class="ac">월</th>
                                      <th class="ac">화</th>
                                      <th class="ac">수</th>
                                      <th class="ac">목</th>
                                      <th class="ac">금</th>
<!--                                       <th class="ac">토</th> -->
<!--                                       <th class="ac">일</th> -->
                                      <th class="ac"></th>
                               </tr>
                             </thead>
                            <tbody class="addSchdulTbody">
                            </tbody>
                          </table> 
                          </div>
				   </form>
				   </div>
				   	
<script>
//시간표 추가하기
var scCnt = 0;
$(document).on('click','#addSchdulBtn',function(){
	scCnt++;
	var scTr = $(".addSchdulTbody tr").length;		
	if( scTr > 13){
		alert("최대 12개까지 추가 가능합니다.");
		return;
	}
	
	var addSchdul ="";
	    addSchdul +=" <tr data-sn='"+scCnt+"'>";
	    addSchdul += "<td><input type='text' class='clasSchdul'  id='clasSchdulPd"+scCnt+"'  name='clasSchdulPd/"+scCnt+"'  value='' title='교시 입력란' placeholder='ex)1'/></td>";
	    addSchdul +=" <td><select id ='clasBeginTime' name='clasBeginTime/"+scCnt+"' class='clasTime'>";
	    addSchdul +=" <option value='' title='선택'>선택</option>";
		for( var bt = 6 ; bt < 24 ; bt++ ){
			addSchdul +=" <option value='"+bt+"' title='"+bt+"'>"+bt+"&nbsp;시</option>";	
		}
		addSchdul +=" </select>&nbsp;시";
		addSchdul +=" <select id = 'clasBeginMnt' name='clasBeginMnt/"+scCnt+"' class='clasMnt'>";
		addSchdul +=" <option value='' title='선택'>선택</option>";
		for( var bm = 0 ; bm < 60 ; bm++ ){
			addSchdul +=" <option value='"+bm+"' title='"+bm+"'>"+bm+"&nbsp;분</option>";
		}
		addSchdul +=" </select>&nbsp;분</td>";
	    addSchdul +=" <td><select id ='clasEndTime' name='clasEndTime/"+scCnt+"' class='clasTime'>";
	    addSchdul +=" <option value='' title='선택'>선택</option>";
		for( var et = 6 ; et < 24 ; et++ ){
			addSchdul +=" <option value='"+et+"' title='"+et+"'>"+et+"&nbsp;시</option>";	
		}
		addSchdul +=" </select>&nbsp;시";
		addSchdul +=" <select id ='clasEndMnt' name='clasEndMnt/"+scCnt+"' class='clasMnt'>";
		addSchdul +=" <option value='' title='선택'>선택</option>";
		for( var em = 0 ; em < 60 ; em++ ){
			addSchdul +=" <option value='"+em+"' title='"+em+"'>"+em+"&nbsp;분</option>";
		}
		addSchdul +=" </select>&nbsp;분</td>";
		addSchdul += " <td><input type='text' class='clasSchdul'  id='clasMonSchdul"+scCnt+"'  name='clasMonSchdul/"+scCnt+"'  value='' title='월요일시간표 입력란'/></td>";
		addSchdul += " <td><input type='text' class='clasSchdul'  id='clasTuesSchdul"+scCnt+"' name='clasTuesSchdul/"+scCnt+"' value='' title='화요일시간표 입력란'/></td>";
		addSchdul += " <td><input type='text' class='clasSchdul'  id='clasWedSchdul"+scCnt+"'  name='clasWedSchdul/"+scCnt+"'  value='' title='수요일시간표 입력란'/></td>";
		addSchdul += " <td><input type='text' class='clasSchdul'  id='clasThurSchdul"+scCnt+"' name='clasThurSchdul/"+scCnt+"' value='' title='목요일시간표 입력란'/></td>";
		addSchdul += " <td><input type='text' class='clasSchdul'  id='clasFriSchdul"+scCnt+"'  name='clasFriSchdul/"+scCnt+"'  value='' title='금요일시간표 입력란'/></td>";
		addSchdul += " <input type='hidden' class='clasSchdul'  id='clasSatSchdul"+scCnt+"'  name='clasSatSchdul/"+scCnt+"'  value='' title='토요일시간표 입력란'/>";
		addSchdul += " <input type='hidden' class='clasSchdul'  id='clasSunSchdul"+scCnt+"'  name='clasSunSchdul/"+scCnt+"'  value='' title='일요일시간표 입력란'/>";
		addSchdul += " <td><button type='button' onClick = 'javascript:' class='btn_S btn_red' id='cancelBtn'>취소</button></td>";
		addSchdul +=" </tr>";
		$(".addSchdulTbody").append(addSchdul);
	 
});


function updateSchdulAll() {
	
	var cnt =$(".chsTbody tr").length;
	$("#chCnt").val(cnt);
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data : $("#chSchdulForm").serialize(),
	     url : "/<c:out value="${ctx}"/>/cv/clashmpg/updateChSchdulInfo.do",	
	 success : function(result){
		 if(result == 0){
			 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		 		
		 }else{
		 		alert("완료되었습니다.");
		 		$("#chSchdulForm").attr("action","/<c:out value="${ctx}"/>/cv/clashmpg/selectChSchdulInfo.do").submit();
		 }
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
}



//시간표 수정 ( Update,Delete )
function updateClasSchdul(type,schdulSn){
	var url = "";
	if(type == "U"){//수정
		var scCnt = $(".addSchdulTbody tr").length;
		var schdulPd = $("#clasSchdulPd"+schdulSn).val();
		if(schdulPd == ""){
			alert("교시를 입력해주세요.");
			$("#clasSchdulPd"+sc).focus();
			return;
		}else{
			url = "/<c:out value="${ctx}"/>/cv/clashmpg/updateChSchdulInfo.do";	
		}
		
	}else{ //삭제
		if(!confirm("삭제하시겠습니까?"))return;
		url = "/<c:out value="${ctx}"/>/cv/clashmpg/deleteChSchdulInfo.do";
	}	
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data : {  clasSchdulPd   : $("#clasSchdulPd"+schdulSn).val()
				 ,clasMonSchdul  : $("#clasMonSchdul"+schdulSn).val()
				 ,clasTuesSchdul : $("#clasTuesSchdul"+schdulSn).val()
				 ,clasWedSchdul  : $("#clasWedSchdul"+schdulSn).val()
				 ,clasThurSchdul : $("#clasThurSchdul"+schdulSn).val()
				 ,clasFriSchdul  : $("#clasFriSchdul"+schdulSn).val()
				 ,clasSatSchdul  : $("#clasSatSchdul"+schdulSn).val()
				 ,clasSunSchdul  : $("#clasSunSchdul"+schdulSn).val()
				 ,clasBeginTime  : $("#clasBeginTime"+schdulSn).val()
				 ,clasBeginMnt   : $("#clasBeginMnt"+schdulSn).val()
				 ,clasEndTime    : $("#clasEndTime"+schdulSn).val()
				 ,clasEndMnt     : $("#clasEndMnt"+schdulSn).val()
				 ,clasSchdulSn   : schdulSn
				 ,clasHmpgId : $("#clasHmpgId").val()
		  },
	     url : url,
	 success : function(result){
		 if(result == 0){
			 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		 		
		 }else{
		 		alert("완료되었습니다.");
		 		$("#chSchdulForm").attr("action","/<c:out value="${ctx}"/>/cv/clashmpg/selectChSchdulInfo.do").submit();
		 }
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};

//시간표 추가 취소 
$(document).on('click','#cancelBtn',function(){
	$(this).closest("tr").remove();
});

//시간표 추가 저장하기 
$(document).on('click','#insertSchdulBtn',function(){
	
	//data에 정렬된 순서 별로 저장
	var scCntData = "";
	$('.addSchdulTbody tr').each(function(idx){
		if(idx == 0){
			scCntData = $(this).attr('data-sn');
		} else {
			scCntData += ":"+$(this).attr('data-sn');
		}
	});
	$("#scCnt").val(scCntData);
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  $("#addChSchdulForm").serialize(),
	     url : "/<c:out value="${ctx}"/>/cv/clashmpg/insertChSchdulInfo.do",
	 success : function(result){
		 if(result == 0){
			 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		 		
		 }else{
			 alert("완료되었습니다.");
		 	$("#chSchdulForm").attr("action","/<c:out value="${ctx}"/>/cv/clashmpg/selectChSchdulInfo.do").submit();	
		 }
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
});

</script>