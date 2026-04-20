<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clasSysIdDrop{width: 165px !important;}
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
.clasNm{text-align:center;}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("운영관리");
	$('#subContent h1').text("운영관리");
	$('#subContent p strong ').text("학급홈페이지 관리");
});
</script>
	
                	<!-- 오른쪽 -->
                    <form method="post" name="cvChOperAtForm" id ="cvChOperAtForm" method="post">
                    	<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />            
                   		<input type="hidden" name ="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                   		<input type="hidden" name ="srchClasYear" id = "srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                        <input type="hidden" name ="clasHmpgId" id = "clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                        
                        <div class="BD_list">
                        <table>
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">학급홈페이지 게시물 초기화</th>
                            		<td scope="col" >
                            		<a href = "javascript:" onClick = "javascript:goOperAt('I')" class="btn btn_yellow"><span>초기화</span></a>	
		                            </td>
                            	</tr>
                            	<tr>
		                            <th scope="col">학급홈페이지 백업</th>
                            		<td scope="col" >
                            		<a href = "javascript:" onClick = "javascript:backUpClasHmpg()" class="btn btn_green"><span>백업</span></a>
		                            </td>
		                        </tr>
<!--                             	<tr>
		                            <th scope="col">학급홈페이지 삭제</th>
                            		<td scope="col" >
                            		<a href = "javascript:" onClick = "javascript:goOperAt('C')" class="btn btn_red"><span>삭제</span></a>
		                            </td>
		                        </tr> -->
                            </tbody>
                        </table>
                        </div>
	               </form>
                    
<script>
//운영여부 설정 : ( Stop: 운영정지, intl : 초기화, Close : 폐쇄)
function goOperAt(act){
	var url = "";
	
	if(act == 'I'){//학급홈페이지 초기화
		if(!confirm("해당 학급홈페이지의 게시물이 전부 삭제됩니다\n학급홈페이지를 초기화 하시겠습니까?")) return;
		url = "/${ctx}/cv/clashmpg/updateChOperAt.do";
		
	}else if(act == 'S'){
		if(!confirm("학급홈페이지를 운영정지 하시겠습니까?")) return;
		url = "/${ctx}/cv/clashmpg/updateChOperAt.do";
		
	}else{
		if(!confirm("학급홈페이지 삭제시, 학급홈페이지는 영구 삭제됩니다\n학급홈페이지를 삭제하시겠습니까?")) return;		
		url = "/${ctx}/cl/clas/deleteViewClasHmpgsInfo.do";
 	}
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clasHmpgId : $("#clasHmpgId").val()
	 	,clasOperAt : act
	    },
	     url : url,
	 success : function(result){
		var result = JSON.parse(result);		 
		if ( result.resultAt == 'Y') {
			if ( act == 'C' ) {
				alert("폐쇄가 완료되었습니다.");
				location.href="/<c:out value="${ctx }"/>/main.do";
				
			} else {
				alert("완료되었습니다.");
			}
			
		} else {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	  },
	   error : function(data) {   
		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};

//학급홈페이지 백업 
function backUpClasHmpg() {
	if(!confirm("학급홈페이지를 백업하시겠습니까?")) return;		
	$("#cvChOperAtForm").attr("action", "/<c:out value="${ctx}"/>/cl/clas/downViewClasHmpgInfo.do").submit();
};

</script>