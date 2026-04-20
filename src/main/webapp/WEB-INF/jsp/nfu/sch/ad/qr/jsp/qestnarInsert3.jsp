<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		
        <link href="/css/sch/ad/qr/common.css" rel="stylesheet">
        <link href="/css/sch/ad/qr/style.css" rel="stylesheet">
        <link href="/css/sch/web/common/common_style.css" rel="stylesheet">
        <link href="/css/sch/web/common/common.css" rel="stylesheet">
        <link href="/css/sch/web/common/webfont.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/jquery.min.js"></script>
        <script type="text/javascript">
        
        function qestnarInsert (){
        	var valueCheck1 = "";
    		var valueCheck2 = "";
    		var success = true;
    		var successCheck = false;
    		var value10 = true;
        	$(".answerDl").each(function(index, item){ 
        		
        		var num = index+1;
        		if(num == 1){
        			valueCheck1 = $(this).find($("input[name='answer']:checked")).val();
        			if(valueCheck1 == "txt"){
        				valueCheck1 = $("input[name='answer']").siblings($(".etc")).find($(".etcTxt")).val();
        				$(this).find($("input[name='answer']:checked")).val(valueCheck1);
        				
        			}
        		}else{
        			valueCheck2 = $(this).find($("input:radio[name='answer"+num+"']:checked")).val();
         			if(typeof valueCheck2 == "undefined"){
        				
        				$(this).find($("input[name='answer"+num+"']:checked")).each(function() {
							if($(this).val() == "txt"){
								$(this).val($("input[name='answer"+num+"']").siblings($(".etc")).find($(".etcTxt")).val());
								valueCheck2 +=$("input[name='answer"+num+"']").siblings($(".etc")).find($(".etcTxt")).val();
							}else{
								valueCheck2 +=$(this).find($("input:radio[name='answer"+num+"']:checked")).val();
							}
       					})
        			} 
        			
        			if(valueCheck2 == "txt"){
        				valueCheck2 = $("input[name='answer"+num+"']").siblings($(".etc")).find($(".etcTxt")).val();
        				$(this).find($("input[name='answer"+num+"']:checked")).val(valueCheck2);
        				
        			}
        		}
         		if(valueCheck1 == null){
        			alert("1번 문항을 선택해주세요.");
        			$(this).find($("input[name='answer']").eq(0)).focus();
        			success = false;
        			return false;
        		}else if(valueCheck2 == null){
         			if(num == 2){
        				alert("2번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 3){
        				alert("3번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 4){
        				alert("4번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 5){
        				alert("5번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 6){
        				alert("6번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 7){
        				alert("6-2번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 8){
        				alert("6-3번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 9){
        				alert("6-4번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 10){
        				alert("6-5번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 11){
        				alert("6-6번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 12){
        				alert("7번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 13){
        				alert("8번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 14){
        				alert("9번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 15){
        				alert("10번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 16){
        				alert("11번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 17){
        				alert("12번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 18){
        				alert("13번 문항을 선택해주세요.");
        				successCheck = true;
        			}else if(num == 19){
        				alert("14번 문항을 선택해주세요.");
        				successCheck = true;
        			}
        			if(successCheck){
	        			$(this).find($("input[name='answer"+num+"']").eq(0)).focus();
	        			success = false;
	        			return false;
        			}
        		}else if(valueCheck2 != null){
        			if(num == 10 || num == 11 || num == 12 || num == 13 || num == 14 || num == 15 || num == 16 || num == 17 || num == 18  || num == 19){
        				value10 = false;
        			}
        		} 
        	})
        	if(success){
        		var write_txt = $(".write_txt").val(); 
        		if(write_txt == null || write_txt == " " ){
        			
        			if(!confirm("7번 문항이 입력되지 않았습니다. 그대로 제출하시겠습니까?")){
        				return;
        			}
        			
        		}else{
        			if(!confirm("설문 제출하시겠습니까?")){
        				return;
        			}
        		}
       			$("#qrInsForm").attr("action","/help/surveyResult2.do").submit();
        	}
        }
        $(function(){
        	
	        $(".answerDl input:radio[name*='answer']").click(function(){
	        	if($(this).val() == "txt"){
	        		$(this).parent().parent().find(".etcTxt").addClass("common_display_block");
	        	}else{
					$(this).parent().parent().find(".etcTxt").removeClass("common_display_block");
	        	}
			});
	        
	        $(".answerDl input:checkbox[name*='answer']").click(function(){
	        	var valueCheck = false;
	        	$(this).closest(".answerDl").find("li").each(function(index, item){ 
	        		if($(this).find($("input[name*='answer']:checked")).val() == "txt"){
	        			$(this).find(".etcTxt").addClass("common_display_block");
	        			valueCheck = true;
	        		}
	        	})
	        	if(!valueCheck){
	        		$(this).parent().parent().find(".etcTxt").removeClass("common_display_block");
	        	}
			});
	        
        })
        
        </script>
        <Style>
        .info p {font-size:15px; line-height:1.7; font-family:"NotoR"; color:#222;}
        .tit1 {padding-left:32px; font-size:16px; line-height:1.6; font-family:"NotoR"; color:#111; background:url("/images/sch/co/na/tit_2.png") no-repeat left 7px; }
        .list_st2 li {padding:4px 0 4px 12px; font-size:14px; line-height:1.4; font-family:"NotoR"; color:#222; background:url("/images/sch/ad/qr/bu2.png") no-repeat left 9px;}
        .answerDl dt span {font-size: 15px; font-weight:bold;}
        .fontemphasis {font-size: 18px !important; font-weight:bold; color: #0080FF;}
        .etcTxt { display: none;}
        .etc {min-width: 160px; display: inline-block;}
        </Style>
	</head>
	<body>
	<!-- sub Content -->
	<!-- 서브 페이지 내용 -->
		<div id="wrap">
	    	<div id="header">
		    	<h1><img src="/images/sch/ad/qr/logo.png" alt="경상남도교육청 교육연구정보원"></h1>
		        <ul class="utill">
		        </ul>
		    </div>
		    <h2 class="title2"><img src="/images/sch/ad/qr/title2.png"></h2>
		    <div class="container">
		    <form id="qrInsForm" name="qrInsForm" method="post">
		    	<div class="info">
		             <p>본조사는 각급 학교에 실질적 도움이 되는 교육을 위해 교육 만족도 및 개선사항을 조사하며, 답변 사항은 비밀을 보장하오니 성실히 답변해 주시기 바랍니다.
						<br/>
<!-- 						<ul class="list_st2"> -->
<!-- 					      <li>설문대상:  학교홈페이지 관리자(업무담당자) </li> -->
<!-- 					      <li>설문기간: 2019. 11. 13.(수) ~ 11. 22.(금),  10일간 </li> -->
<!-- 					      <li>설문문항 및 소요시간:  15문항(3분 소요) </li> -->
<!-- 					   </ul> -->
		            </p>
		        </div>
<!-- 		        <h3 class="tit1 mgt30">기본 사항</h3> -->
		        <!--설문조사-->
		        <div class="question_wrap">
		        	
		            <dl class="question answerDl">
		            	<dt>1. 귀하의 직종은? </dt>
		                <dd>
		                	<ul>
		                    	<li><input name="answer" type="radio" value="1"/><label>교사</label></li>
		                    	<li><input name="answer" type="radio" value="2" /><label>교육공무직</label></li>
		                    	<li><input name="answer" type="radio" value="3" /><label>교육행정직    </label></li>
		                    	<li><input name="answer" type="radio" value="txt" /><label>기타 (<span class="etc"><input type="text" class="etcTxt"/></span>)</label></li>
		                    </ul>
		                </dd>
		            </dl>
		            
		            <dl class="question answerDl">
		            	<dt>2. 소속 학교 홈페이지 운영 업무 수행 기간은?</dt>
		                <dd>
		                	<ul>
		                    	<li><input name="answer2" type="radio" value="1"/><label>신규 업무담당(2020년) </label></li>
		                    	<li><input name="answer2" type="radio" value="2" /><label>기존 업무담당(2019년에도 수행 함)</label></li>
		                    	<li><input name="answer2" type="radio" value="3" /><label>예전에 홈페이지 운영 업무를 수행한적 있음(2018년 이전)</label></li>
		                    </ul>
		                </dd>
		            </dl>
		        	
		            <dl class="question answerDl">
		            	<dt>3. 교육시기는 적절하다고 생각하십니까?</dt>
		                <dd>
		                	<ul>
		                    <li><input name="answer3" type="radio" value="1"/><label>적절함(현재 2월 중 교육 실시)※ 3월은 실시할 수 없음(교육감 지시사항)</label></li>
		                    	<li><input name="answer3" type="radio" value="txt" /><label>부적절함&nbsp;(사유 및 희망시기:<span class="etc"><input type="text" class="etcTxt"/></span>)</label></li>
                				
		                    </ul>
		                </dd>
		            </dl>
		        	
		            <dl class="question answerDl">
		            	<dt>4. 교육 내용 및 시간, 강사의 태도는 적절하다고 생각하십니까?</dt>
		                <dd>
		                	<ul>
		                    	<li><input name="answer4" type="radio" value="1" /><label>만족함 </label></li>
		                    	<li><input name="answer4" type="radio" value="txt" /><label>미흡함&nbsp;(미흡한 부분:<span class="etc"><input type="text" class="etcTxt"/></span>)</label></li>
		                    </ul>
		                </dd>
		            </dl>
		        	
<!-- 		        	 <h3 class="tit1 mgt30">통합운영 만족도</h3> -->
		        	
		            <dl class="question answerDl">
		            	<dt>5. 교육 장소 선정 및 교육환경은 적절하다고 생각하십니까?</dt>
		                <dd>
		                	<ul>
		                    	<li><input name="answer5" type="radio" value="1" /><label>만족함 </label></li>
		                    	<li><input name="answer5" type="radio" value="txt" /><label>미흡함&nbsp;(미흡한 부분:<span class="etc"><input type="text" class="etcTxt"/></span>)</label></li>
		                    	</ul>
		                </dd>
		            </dl>
		             <dl class="question answerDl">
		            	<dt>6. 학교홈페이지 관리 업무에 도움이 되었습니까?</dt>
		                <dd>
		                	<ul>
		                    	<li><input name="answer6" type="radio" value="1" /><label>만족함 </label></li>
		                    	<li><input name="answer6" type="radio" value="txt" /><label>미흡함&nbsp;(미흡한 부분:<span class="etc"><input type="text" class="etcTxt"/></span>)</label></li>
		                    	</ul>
		                </dd>
		            </dl>
		     		            
		             <dl class="question">
		            	<dt>7. 기타 의견 있으시면 기재해 주시기 바랍니다.</dt>
		                <dd>
		                	<ul>
		                    	<li><textarea name="etc" class="write_txt"></textarea> </li>
		                    </ul>
		                </dd>
		            </dl>
		        </div>
		        <!--//설문조사-->
		        
		        </form>
		        <!--버튼-->
		        <div class="btn_area">
		            <span class="btn_answer"><a href="javascript:qestnarInsert();">설문 제출</a></span>
<!-- 		            <span class="btn_result"><a href="">결과보기</a></span> -->
		        </div>
		        <!--//버튼-->
		    </div>
		</div>
	</body>
</html>