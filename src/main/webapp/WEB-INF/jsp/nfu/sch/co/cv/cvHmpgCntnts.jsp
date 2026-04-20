<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.clasIntrcnDiv{margin-top:20px}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("급훈/학급소개 관리");
	$('#subContent h1').text("급훈/학급소개 관리");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>
                	<!-- 오른쪽 -->
                    
                  <!-- 오른쪽 -->
                    
                    <form method="post" name="cvChIrViewForm" id ="cvChIrViewForm" method="post">            
                   	<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />            
                   	<input type="hidden" name ="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                   	<input type="hidden" name ="srchClasYear" id = "srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                    <input type="hidden" name ="clasHmpgId" id = "clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                    	
                       <div id ="clasReprsntDiv">
                        <h6 class="tit2 mgt20">급훈</h6>
                       	 <textarea name="clasReprsnt" class="write_txt" id="clasReprsnt" title="내용 입력"><c:out value="${clasReprsnt}"/></textarea>
                 	 	  <script type="text/javascript">
						     var reprsntEdit = new cheditor();              
							     reprsntEdit.config.editorHeight = '150px';     
							     reprsntEdit.config.editorWidth = '100%';       
							     reprsntEdit.inputForm = 'clasReprsnt';            
							     reprsntEdit.run();                             
						  </script>
					  </div>
					  
					<div class ="clasIntrcnDiv">
					<h6 class="tit2 mgt20">학급소개</h6>  
                       	 <textarea name="clasIntrcn" class="write_txt" id="clasIntrcn" title="내용 입력"><c:out value="${clasIntrcn}"/></textarea>
                 	 	  <script type="text/javascript">
						     var intrcnEdit = new cheditor();              
						     	 intrcnEdit.config.editorHeight = '200px';     
							     intrcnEdit.config.editorWidth = '100%';       
							     intrcnEdit.inputForm = 'clasIntrcn';            
							     intrcnEdit.run();                             
						  </script>
					  </div>
	               </form>
	               
	               <div class="ar mgt10">
					  <button class="btn btn_yellow" id="insertChIrInfo" type="button">저장</button>
                   </div>  
<script>
//수정
$(document).on('click','#insertChIrInfo',function(){
	  if(!confirm("저장하시겠습니까?"))return;
	  /*  
	  if( reprsntEdit.outputBodyHTML() == ""){
			alert("급훈을입력해주세요.");
			$("#clasReprsnt").focus();
			return;
		}else{
			$("#clasReprsnt").val(reprsntEdit.outputBodyHTML());	
		}
	  
	  if( intrcnEdit.outputBodyHTML() == ""){
			alert("학급소개를 입력해주세요.");
			$("#clasIntrcn").focus();
			return;
		}else{
			$("#clasIntrcn").val(intrcnEdit.outputBodyHTML());	
		}
	   */
	   $("#clasReprsnt").val(reprsntEdit.outputBodyHTML());	
	   $("#clasIntrcn").val(intrcnEdit.outputBodyHTML());	
	   
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#cvChIrViewForm").serialize(),
		     url : "/${ctx}/cv/clashmpg/updateChIrInfo.do",
		 success : function(result){
			 if ( result == 0 ) {
			 		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			 	} else {
				   alert("완료되었습니다.");
			 	}
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
});
</script>
	               
