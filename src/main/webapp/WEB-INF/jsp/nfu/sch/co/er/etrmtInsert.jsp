<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/co/er/page_view.css" media="all">
<link rel="stylesheet" type="text/css" href="/ad/sch/ce/css/con_common.css">
<script src="/js/sch/fileUpload.js"></script>
<script src="/js/sch/calendar.js"></script>
<style>
.joinCont .box_agree .agrScroll {height:205px;}
</style>


<script>
$(function () {
	addClsfList();
	calendar.addCalendar("#brthdy");
	$("#insertReport").click(function () {
		if($("#stdntNm").val() == ""){
			alert("학생성명을 입력해주세요.");
			$("#stdntNm").focus();
			return;
		}
		var reg = /^[a-zA-Z가-힣]+$/;
		var stdntNm = $("#stdntNm").val();
		if (!reg.test(stdntNm)) {
		    alert("학생성명에는 문자만 입력해주세요.");
		    $("#stdntNm").focus();
		    return false;
		}
		var beginDt = $("#beginDt").val();
		var endDt = $("#endDt").val();
		if(beginDt == null || endDt == null ){
			alert("현장체험기간을 입력해주세요.");
			return;
		}else{
			if(beginDt > endDt){
				alert("현장체험기간을 잘못 입력하였습니다.");
				return;
			}
		}
		
		
		if($("#clsf").val()=="" || $("#dept").val()==""){
			alert("학년반을 선택해주세요.");
			$("#clsf").focus();
			return;
		}
		
		if($("#brthdy").val()==""){
			alert("생년월일을 입력해주세요.");
			$("#brthdy").focus();
			return;
		}
		if($("#prtctorNm").val()==""){
			alert("보호자 성명을 입력해주세요.");
			$("#prtctorNm").focus();
			return;
		}
		var prtctorNm = $("#prtctorNm").val();
		if (!reg.test(prtctorNm)) {
		    alert("보호자 성명에는 문자만 입력해주세요.");
		    $("#prtctorNm").focus();
		    return false;
		}
		if($("#relate").val()==""){
			alert("관계를 입력해주세요.");
			$("#relate").focus();
			return;
		}

		//핸드폰 번호 설정
		if($("#phone1").val() == ""){
			alert("연락처(휴대폰) 앞번호를 입력해주세요.");
			$("#phone1").focus();
			 return;
		}else if($("#phone2").val() == ""){
			alert("연락처(휴대폰) 가운데 번호를 입력해주세요.");
			$("#phone2").focus();
			return;
		}else if($("#phone3").val() == ""){
			alert("연락처(휴대폰) 끝자리 번호를 입력해주세요.");
			$("#phone3").focus();
			return;
		}else{
			
			var mbtlChk = /^\d{3}-\d{3,4}-\d{4}$/;
			var mbtlnum = $("#phone1").val() + "-" + $("#phone2").val() + "-" + $("#phone3").val();			
			
			if ( !mbtlChk.test( mbtlnum ) ) {
				 alert("잘못된 전화번호입니다.");
				 $("#phone1").focus();
				 return;
			} else {
				$("#phone").val(mbtlnum);
			}
			
		}
		
		if($("#etrmtCn").val()==""){
			alert("체험목적을 입력해주세요.");
			$("#etrmtCn").focus();
			return;
		}
		
		if($("#etrmtPlace").val()==""){
			alert("체험장소를 입력해주세요.");
			$("#etrmtPlace").focus();
			return;
		}

		if(!$("#agr1").prop("checked")){
			alert("개인정보 동의해주셔야 신청이 가능합니다.");
			$("#agr1").focus();
			return;
		}
		
		if(!confirm("등록하시겠습니까?")) return;
		
		
	    $("#reportInsertForm").ajaxSubmit({
			//data     : $("#reportInsertForm").serialize(),
	        url      : "/${ctx}/er/etrmt/etrmtInsert.do",
	        dataType : "json",
	        async    : true,
	        success  : function(result){
	        		if ( result > 0) {
	        				alert("완료되었습니다.");
	        				$("#reportInsertForm").attr("action","/${ctx}/er/etrmt/selectErView.do").submit();
	        		} else {
	        			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	        		}
	        },
	    	error    : function(data){   
	    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
			 }
	    }); 
		
	});
	
	$("#clsf").change(function name() {
		addClasList();
	})
})

//직급, 학년 리스트 호출
		function addClsfList (){
			
			//공통상세코드 리스트 호출
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			     	cmmnCode : 'clasCode',
			    },
			     url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectClsfList.do",
			 success : function(result){
				 
					   var resultMap  = JSON.parse(result);
					   var clasGradeCode = "";
					   var clasGroupClass = "";
					   if ( resultMap.resultAt == 'Y') {
						    var codeList = resultMap.clsfList;
						    var addOption = "";
						    if ( codeList.length > 0 ) {
						    	addOption += "<option value='' title='선택'>선택</option>";
						    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
						    		 	clasGradeCode = codeList[cd].clasGradeCode;
						    		 	clasGroupClass = codeList[cd].clasGroupClass;
						    		 	
						    		 	if(clasGroupClass == null){
						    		 		clasGroupClass="";
						    		 	}
						    		 	if(clasGradeCode.indexOf("c")>-1){
						    		 		if(clasGradeCode.indexOf("00")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("07")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("c07","특수학급");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("08")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("c08","");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			clasGradeCode = clasGroupClass +" - " + clasGradeCode;
						    		 		}
						    		 		if(clasGradeCode.indexOf("202")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("202c","초등학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("203")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("203c","중학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			
						    		 		}
						    		 		if(clasGradeCode.indexOf("204")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("204c","고등학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			
						    		 		}
						    		 		if(clasGradeCode.indexOf("205")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("205c","전공과 -"+clasGroupClass);
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		
						    		 		clasGradeCode  = clasGradeCode.replace(/c/g,",");
						    		 		clasGradeCode  = clasGradeCode.replace(/0/g,"")+"학년"; 
						    		 		
						    		 	}else{
						    		 		if(clasGradeCode.indexOf("00")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
						    		 		}else if(clasGradeCode.indexOf("07")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("07","특수학급");
						    		 		}else if(clasGradeCode.indexOf("201")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("201","유치원");
						    		 		}else if(clasGradeCode.indexOf("202")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("202","초등학교");
						    		 		}else if(clasGradeCode.indexOf("203")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("203","중학교");
						    		 		}else if(clasGradeCode.indexOf("204")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("204","고등학교");
						    		 		}else if(clasGradeCode.indexOf("205")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("205","전공과");
						    		 		}else{
							    		 		clasGradeCode  = clasGradeCode.replace("0","")+"학년"; 
						    		 		}
						    		 		
						    		 	}
					    		 		addOption += "<option value = '"+codeList[cd].clasGradeCode+"' data='"+clasGroupClass+"' title='"+clasGradeCode+"'>"+clasGradeCode+"</option>";	
							  	} 
						    } else {
						    	addOption = "<option value='' title='선택'>선택</option>";
						    }
						    
						   	$("#clsf").html(addOption);
						   	
					   } 
			  },
			  error  : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
	  };
	  
	//학급 리스트 호출
		function addClasList() {
			var addOption = "";
				addOption += "<option value='' title='선택'>선택</option>";
			var optionPtrn = "<option value='%V'>%T</option>";
			
	 		$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectClasCodeList.do",
				data : $("#reportInsertForm").serialize(),
				success : function(result){
					if(result.length>0){
						for(var i=0;i<result.length;i++){
							var clasDivNm = "";
							var clasNm = result[i].clasNm;
							if(clasNm.length>0){
								if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
									clasDivNm = "반";
								}
							}
							addOption += optionPtrn.replace('%V',clasNm ).replace('%T',clasNm+clasDivNm);
						}
					}
					/* if(result.length < 1){
						addOption += "<option value='etc' title='직접입력'>직접입력</option>";
					} */
					$("#dept").html(addOption);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		};

</script>	     




	    <form id="reportInsertForm" name="reportInsertForm" method="post" enctype="multipart/form-data">
    		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
      	  	<div class="box_st5">
   		 		<div class="box_st_ico">
               		<div class="ico_boxImg"><img src="/images/sch/co/er/ico_boxImg.png" alt="아이콘 이미지"></div>
		               <c:choose>
		                <c:when test="${ctx eq  'saetbyeol-p'}">
						<p>* 개별체험학습 신청은<span class="font_red">체험학습 시작일로부터 5일 이전까지 신청</span> 할 수 있습니다.</p>
						</c:when>
						<c:otherwise>
						<p>* 개별체험학습 신청은<span class="font_red">체험학습 시작일로부터 3일 이전까지 신청</span> 할 수 있습니다.</p>
						</c:otherwise>	
						</c:choose>
		               <p>* <span class="font_red">신청한 내용은 담임승인 전까지 수정 및 삭제(취소)가 가능</span>합니다.</p> 
	           </div>
	        </div>
	        <div class="joinCont">
				<div class="box_agree">
					<div class="agrScroll">
						<br>
						<span>학교통합홈페이지를 통한 현장체험학습 신청을 위하여 아래와 같이 개인정보를 수집‧이용하고 있습니다. 내용을 자세히 읽으신 후 동의 여부를 결정하여 주십시오.</span>
						<ul>
							<li style="font-size:13px;"><span>1.수집 목적 : 현장체험학습 신청 	</span></li>
							<li style="font-size:13px;" ><span>2.수집 항목 : 학생성명, 학년/반, 생년월일, 보호자성명, 전화번호</span>
							<li style="font-size:16px;" ><span><b>3.보유 및 이용기간 : 체험학습 기간					</b></span>
							<li style="font-size:13px;" ><span>4. 동의를 거부할 권리가 있으나 동의 거부 시 체험학습 신청에 제한을 받을 수 있습니다.</span></li>
						</ul>
					</div>
					<p class="ta_r"><input type="checkbox" name="agr1" id="agr1" class="agr_chk"> <label for="agr1">개인정보 수집·이용에 동의합니다.</label></p>
				</div>
			</div>
        	<p class="bu_atte mgt10">모든항목은 필수 입력 사항입니다. </p>
            	<div class="table_st mgt20">
                	<table class="data">
	                    <caption>입력 테이블</caption>
	                    <colgroup>
	                        <col style="width:28%">
	                        <col style="width:*">
	                    </colgroup>
                        <tbody>
                        	<tr>
                            	<th scope="row">학생성명</th>
                             	<td><input type="text" name="stdntNm" id="stdntNm"  value="" style="width:90%;" ></td>
                            </tr>
                            <tr>
                               	<th scope="row">현장체험학습기간</th>
                                <td><input type="text" name="etrmtBgnde" id="beginDt" value=""  style="width:30%; margin-right: 5px;" readonly="readonly"> ~
                               	    <input type="text" name="etrmtEndde" id="endDt" value=""  style="width:30%; margin-right: 5px;" readonly="readonly">
                                </td>
                             </tr>
                             <tr>
                                 <th scope="row">학년/ 반</th>
                                 <td>
                                   	  학년 &nbsp;<select name="clsf"  id="clsf" style="width:100px; margin-right:10px;" >
                                         			<option value="">선택</option>
                                  			   </select>
                                   	  반  &nbsp; <select name="dept" id="dept" style="width:100px; margin-right:10px;" >
                                         		<option value="">선택</option>
                                   			   </select>
                                 </td>
                             </tr>
                             <tr>
                                 <th scope="row">생년월일</th>
                                 <td> <input type="text" name="brthdy" id="brthdy" value=""  style="width:90%;" readonly="readonly"></td>
                             </tr>
                             <tr>
                                 <th scope="row">보호자 성명</th>
                                 <td><input type="text" id="prtctorNm" name="prtctorNm" style="width:90%;" value=""> </td>
                             </tr>
                             <tr>
                                 <th scope="row">관계</th>                                    
                                 <td><input type="text" id="relate" name="relate" style="width:90%;" value=""></td>
                             </tr>
                             <tr>
                                 <th scope="row">전화번호</th>                                    
                                 <td>
	                                 <input type="hidden" id="phone" name="phone" >
	                                 <input type="text" id="phone1" name="phone1"  value="" style="width:30%; margin-right: 5px;">-
	                                 <input type="text" id="phone2" name="phone2" value="" style="width:30%; margin-right: 5px;">-
	                                 <input type="text" id="phone3" name="phone3" value=""  style="width:30%; margin-right: 5px;">
                                 </td>
                             </tr>
                             <tr>
                                 <th scope="row">체험 목적 및 <br/>날짜별 학생 지도 계획</th>                                    
                                 <td><textarea name="etrmtCn" id="etrmtCn"  style="width:90%;"></textarea></td>
                             </tr>
                             <tr>
                                 <th scope="row">체험장소</th>                                    
                                 <td><input type="text" name="etrmtPlace" id="etrmtPlace" style="width:90%;"></td>
                             </tr>
                         </tbody>
                     </table>
                 </div>
                                
      	<div class="ar mgt30">
   			<button class="btn btn_green" type="button" id="insertReport">등록</button>
            <a class="btn btn_dark" href="/<c:out value="${ctx}"/>/er/etrmt/selectErView.do" >목록</a>
        </div>
   	</form>