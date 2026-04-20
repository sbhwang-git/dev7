<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>




<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <script type="text/javascript" src="/js/sch/jquery.min.js"></script>
	<script src="https://www.open.go.kr/api/openAPI.down?apiKey=NaUKDLFC0tF4HefcJiZ/6A==&nstList=Y"></script>
	<script src="https://www.open.go.kr/api/openAPI_dec.down?apiKey=NaUKDLFC0tF4HefcJiZ%2F6A%3D%3D&nstList=Y"></script>

	<link href="/css/sch/web/common/common.css" rel="stylesheet">
	<link href="/css/sch/web/common/con_common.css" rel="stylesheet">
	<link href="/css/sch/web/common/sub.css" rel="stylesheet">  
	<link href="/css/sch/co/na/ntt.css" rel="stylesheet">
	  	
  
  
  	

  	
  	
    <script>
    /*페이지 로드시*/
    $( document ).ready(function() {
        var prdnDt = $("#prdnDt", opener.document).val();
        var prdnNstRgstNo = $("#prdnNstRgstNo", opener.document).val();

        dataLoad(prdnDt, prdnNstRgstNo);
    });
	
    

    function dataLoad(prdnDt, prdnNstRgstNo){
        //로딩
        loadingStart();

        // 상세 데이터 로드
        openAPI.getDetail(prdnDt, prdnNstRgstNo, function(result, error){
            if(error){
                alert(error.error);
            }else{
                $("#infoSj").html(result.infoSj);
                $("#prcsNstNm").html(result.prcsNstNm);
                $("#chrgDeptNm").html(result.chrgDeptNm);
                $("#chgrNmpn").html(result.chgrNmpn);
                $("#prdnDtView").html(result.prdnDtView);
                $("#docNo").html(result.docNo);
                $("#prsrvPdCd").html(result.prsrvPdCd);
                $("#unitJobNm").html(result.unitJobNm);
                $("#dlsrCdNm").html(result.dlsrCdNm);
                $("#nstClNm").html(result.nstClNm);
                // 청구하기 버튼 추가
                $("#bill").append('<button class="api_info_blue" title ="새 창으로 열림" onclick="goBilling(\''+result.prdnDt+'\',\''+result.prdnNstRgstNo+'\')">청구하기</button>');
                
                // 원문확인 url주소 가져오기
                openAPI.getWonmunUrl(prdnDt, prdnNstRgstNo, function(url, err){
                    if(err){
                        // 에러가 있거나 원문이 아닐 경우 에러 발생
                    }else{
                        // 원문 파일일 경우 버튼 생성
                        $("#detail").append('<button class=\"api_info_blue\" title ="새 창으로 열림" onclick="goDetail(\''+url+'\')">원문상세</button>');
                    }
                });
            }

            //로딩 끝
            loadingEnd();
        });
    }

    function goBilling(prdnDt, prdnNstRgstNo){
        // 청구하기 url 주소 반환
        openAPI.getBillingUrl(prdnDt, prdnNstRgstNo, function(url, err){
            // 청구하기 주소로 이동
            window.open(url);
            window.close();
        });
    }
	function goDetail(url) {
		 window.open(url);
         window.close();
	}
    function loadingStart(){
        $("#loadingBg").css('display','inline');
    };

    function loadingEnd(){
        $("#loadingBg").css('display','none');
    };
    
    
    </script>
    <link rel="stylesheet" href="api.css" type="text/css">
    <title>API TEST 정보목록 상세</title>
</head>
<body>
   
    
    
    
    
<table border="0" id="infoContent" class="api_info">
        <caption>정보목록 상세</caption>
        <colgroup> 
	        <col width="20%"> 
	        <col width="30%"> 
	        <col width="20%"> 
	        <col width="30%">
        </colgroup>
        <tbody>
        <tr class="first">
            <th scope="col">제목</th> <td colspan="3" id="infoSj" class="tlt"></td>
        </tr>
        <tr>
            <th scope="col">기관명</th> <td id="prcsNstNm"></td>
            <th scope="col">담당부서명</th> <td id="chrgDeptNm"></td>
        </tr>
        <tr>
            <th class="bl_w" scope="col">담당자명</th> <td class="lft" id="chgrNmpn"></td>
            <th scope="col">생산일자</th> <td class="lft br_w" id="prdnDtView"></td>
        </tr>
        <tr>
            <th class="bl_w" scope="col">문서번호</th> <td class="lft" id="docNo"></td>
            <th scope="col">보존기간</th> <td class="lft br_w" id="prsrvPdCd"></td>
        </tr>
        <tr>
            <th class="bl_w" scope="col">단위업무</th>
            <td class="lft" id="unitJobNm"></td>
            <th scope="col">공개여부</th>
            <td class="lft br_w blue2 strong" id="dlsrCdNm"></td>
        </tr>
        <tr>
            <th class="bl_w" scope="col">분류체계</th>
            <td class="lft br_w" colspan="3" id="nstClNm"></td>
        </tr>
        </tbody>
    </table>
    <div style="float:right; margin-right: 5px;" id="close"><button class="api_info_line" onclick="javascript:window.close();">닫기</button></div>
    <div style="float:right; margin-right: 5px;" id="bill"></div>
    <div style="float:right; margin-right: 5px;" id="detail"></div>
    <div id="loadingBg"></div>

</body>
</html>