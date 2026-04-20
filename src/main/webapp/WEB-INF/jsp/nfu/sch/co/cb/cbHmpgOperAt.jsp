<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clubSysIdDrop{width: 165px !important;}
.addClubBtnDiv{float:right;}
.addClubTbody{text-align:center;}
.clubTbody{text-align:center;}
.clubNm{text-align:center;}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("운영관리");
	$('#subContent h1').text("운영관리");
	$('#subContent p strong ').text("동아리 관리");
});
</script>
	
                	<!-- 오른쪽 -->
                    <form method="post" name="cbChOperAtForm" id ="cbChOperAtForm" method="post">
                    	<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />            
                   		<input type="hidden" name ="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                        <input type="hidden" name ="clubHmpgId" id = "clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />
                        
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
                            		<th scope="col">동아리 게시물 초기화</th>
                            		<td scope="col" >
                            		<a href = "javascript:" onClick = "javascript:goOperAt('I')" class="btn btn_yellow"><span>초기화</span></a>	
		                            </td>
                            	</tr>
                            	<tr>
		                            <th scope="col">동아리 백업</th>
                            		<td scope="col" >
                            		<a href = "javascript:" onClick = "javascript:backUpClubHmpg()" class="btn btn_green"><span>백업</span></a>
		                            </td>
		                        </tr>
<!--                             	<tr>
		                            <th scope="col">동아리 삭제</th>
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
	
	if(act == 'I'){//동아리 초기화
		if(!confirm("해당 동아리의 게시물이 전부 삭제됩니다\n동아리를 초기화 하시겠습니까?")) return;
		url = "/${ctx}/cb/clubHmpg/updateChOperAt.do";
		
	}else if(act == 'S'){
		if(!confirm("동아리를 운영정지 하시겠습니까?")) return;
		url = "/${ctx}/cb/clubHmpg/updateChOperAt.do";
		
	}else{
		if(!confirm("동아리 삭제시, 동아리는 영구 삭제됩니다\n동아리를 삭제하시겠습니까?")) return;		
		url = "/${ctx}/cb/club/deleteViewClubHmpgsInfo.do";
 	}
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clubHmpgId : $("#clubHmpgId").val()
	 	,clubOperAt : act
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

//동아리 백업 
function backUpClubHmpg() {
	if(!confirm("동아리를 백업하시겠습니까?")) return;		
	$("#cbChOperAtForm").attr("action", "/<c:out value="${ctx}"/>/cb/club/downViewClubHmpgInfo.do").submit();
};

</script>