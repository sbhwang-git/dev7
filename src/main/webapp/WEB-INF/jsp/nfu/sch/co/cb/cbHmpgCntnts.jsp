<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.clubIntrcnDiv{margin-top:20px}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("동아리소개 관리");
	$('#subContent h1').text("동아리소개 관리");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>
                	<!-- 오른쪽 -->
                    
                  <!-- 오른쪽 -->
                    
                    <form method="post" name="cvChIrViewForm" id ="cvChIrViewForm" method="post">            
                   	<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />            
                   	<input type="hidden" name ="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    <input type="hidden" name ="clubHmpgId" id = "clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />
					  
					<div class ="clubIntrcnDiv">
					<h6 class="tit2 mgt20">동아리소개</h6>  
                       	 <textarea name="clubIntrcn" class="write_txt" id="clubIntrcn" title="내용 입력"><c:out value="${clubIntrcn }"/></textarea>
                 	 	  <script type="text/javascript">
						     var intrcnEdit = new cheditor();              
						     	 intrcnEdit.config.editorHeight = '200px';     
							     intrcnEdit.config.editorWidth = '100%';       
							     intrcnEdit.inputForm = 'clubIntrcn';            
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
	   $("#clubIntrcn").val(intrcnEdit.outputBodyHTML());	
	   
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#cvChIrViewForm").serialize(),
		     url : "/${ctx}/cb/clubHmpg/updateChIrInfo.do",
		 success : function(result){
				   alert("완료되었습니다.");
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
});
</script>
	               
