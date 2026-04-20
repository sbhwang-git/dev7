<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script>
	$(document).on('click','.csnstBbsSubmit',function(){
		
		if($("input[name=dgstfnScr]:checked").length == 0){
			alert("게시글 만족도 평가 체크를 해주세요.");
			return false;
		}
		
		if(!confirm('게시글 만족도 조사에 참여하시겠습니까?')){
			return;
		} else { 
			var data = $("#csnstNttForm").serialize();
			
			$.ajax({
				type: "POST",
				datatype:"json",
				data: data,
				url: "/<c:out value='${ctx }'/>/na/ntt/insertCsnstNttInfo.do",
				success:function(result){
					var retValue = result;
					if(retValue == 1){
						alert("만족도 참여를 완료하였습니다.");
					} else if(retValue == 2){
						alert("하루에 1회만 참여할 수 있습니다.");
					}else if(retValue == 3){
						alert("로그인 정보가 없습니다");
					}else {
						alert("만족도 참여에 실패하였습니다.");
					}
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
	});
</script>

<!-- 만족도조사 -->
<div class="satisfaction">
	<h3 class="hid">게시글 만족도 조사</h3>
	<p class="question">  게시글에서 제공하는 정보에 대하여 어느 정도 만족하셨습니까? </p>
	<div class="satisfaction_list clearfix"> 
		<form name="csnstNttForm" id="csnstNttForm" method="post" >
	    	<fieldset class="clearfix">
	        	<input type="hidden" name="sysId" id="csnstSysId" value='<c:out value="${ctx }"/>'>
				<input type="hidden" name="mberId" id="csnstMberId" value="<c:out value="${RQbbsId }"/>">
				<input type="hidden" name="bbsId" id="csnstBbsId" value="<c:out value="${RQbbsId }"/>">
				<input type="hidden" name="nttSn" id="csnstNttSn" value="<c:out value="${RQnttInfo.nttSn }"/>">
	    		<div class="input_radio">
	    		<span class="input_line">
	        		<input name="dgstfnScr" value="5" id="dgstfnScr1" type="radio" checked><label for="dgstfnScr1">매우만족</label>
	       		</span>
	       		<span class="input_line">
	        		<input name="dgstfnScr" value="4" id="dgstfnScr2" type="radio"><label for="dgstfnScr2">만족</label>
	       		</span>
	       		<span class="input_line">
	        		<input name="dgstfnScr" value="3" id="dgstfnScr3" type="radio"><label for="dgstfnScr3">보통</label>
	       		</span>
	       		<span class="input_line">
	        		<input name="dgstfnScr" value="2" id="dgstfnScr4" type="radio"><label for="dgstfnScr4">불만족</label>
	       		</span>
	       		<span class="input_line">
	        		<input name="dgstfnScr" value="1" id="dgstfnScr5" type="radio"><label for="dgstfnScr5">매우불만족</label>
	       		</span>
			    </div>
			   	<div class="opinion">
			    	<input type="text" name="dgstfnCn" id="dgstfnCn" title="의견을 입력해주세요" placeholder="의견을 입력해 주세요" style="height:30px">    
	                <input type="button" value="평가하기" class="csnstBbsSubmit">
		       </div>
	        </fieldset>
	    </form>
	</div>
</div>
<!-- //만족도조사 -->