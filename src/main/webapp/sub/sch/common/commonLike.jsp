<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<script src="/js/sch/jquery-confirm.min.js"></script>
<script type="text/javascript">


   //좋아요 눌른경우
   function boardLike(type){
      
      //분류하고 체크되어있나 보기
      if(type=='1'){
         var LikeSta= $('#LikePushAt').val();
         
         if(LikeSta=='Y'){
            alert("이미 '좋아요'를 눌렀습니다.");
         }else{
//             $('#LikePushAt').val('Y');
            $('#likeHateSta').val('L');
            ajaxStart();
         }

      } else if (type == '2') {
         var HateSta = $('#HatePushAt').val();
         if (HateSta == 'Y') {
            alert("이미 '싫어요'를 눌렀습니다.");
         } else {
//             $('#HatePushAt').val('Y');
            $('#likeHateSta').val('H');
            
            ajaxStart();
         }
      }
   }
   
   
   function ajaxStart(){
      
      var formData = $('#LikeHatePushForm').serialize();
      
      $.ajax({
         data : formData,
         type:"post",
         url : "/${ctx}/na/ntt/likePush.do",
         dataType : "json",
         success : function(resp) {
            var count="";
            var push="";
            $.each(resp,function(res, count){ 
                  if(res=="L"){ //좋아요눌른경우
//                      alert("'좋아요' 클릭");
                     $('#likeCount').html(count);
                  }else if(res=='H'){
//                      alert("'싫어요' 클릭"); //싫어요 눌른경우
                     $('#hateCount').html(count);
                  }else if(res=='LC'){
//                      alert("'좋아요' 취소"); //좋아요 취소한경우
                     $('#likeCount').html(count);
                  }else if(res=='HC'){ //싫어요 취소한경우
//                      alert("'싫어요' 취소");
                     $('#hateCount').html(count);
                  }else if(res=='LHC'){ //좋아요 눌르고, 싫어요 취소된경우
//                      alert("'싫어요' 취소 / '좋아요' 클릭");
                     $('#likeCount').html(count);
                     var hateC= $("#hateCount").text();
                     var hateC_N= Number(hateC)-1;
                     $('#hateCount').html(hateC_N);
                  }else if(res=='HLC'){ //싫어요 눌르고, 좋아요 취소된경우
//                      alert("'좋아요' 취소 / '싫어요' 클릭"); 
                     $('#hateCount').html(count);
                     var LikeC= $("#likeCount").text();
                     var LikeC_N= Number(LikeC)-1;
                     $('#likeCount').html(LikeC_N);
                  }
                  else{
                     alert("로그인하셔야 클릭할수 있습니다.")
                  }
            });
            
            
         },
         error : function(errorResp) {
            alert("관리자에게 문의 하여주세요.");
         }
      })
   }
   

//    //좋아요유저보기
//    function likeList(){
   
//       var formData = $('#LikeHatePushForm').serialize();
      
//       $.ajax({
//          type : "post",
//          url : "/${ctx}/na/ntt/likeList.do",
//          data : formData,
//          success : function(content) {
//             $.confirm({
//                title : "<span class='tit2'>'좋아요' 리스트</span>",                                  
//                boxWidth : '40%',
//                useBootstrap : false,
//                content : content,
//                 buttons : {
//                   close : {
//                      text: '닫기',
//                      btnClass: 'btn-dark popClose'
//                   }
//                },
//             })
//          },
//          error : function(data) {
//             alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
//          }      
//       });   
//    }
   
//    //싫어요 유저보기
//    function hateList(){
   
//       var formData = $('#LikeHatePushForm').serialize();
      
//       $.ajax({
//          type : "post",
//          url : "/${ctx}/na/ntt/hateList.do",
//          data : formData,
//          success : function(content) {
//             $.confirm({
//                title : "<span class='tit2'>'싫어요' 리스트</span>",                                  
//                boxWidth : '40%',
//                useBootstrap : false,
//                content : content,
//                 buttons : {
//                   close : {
//                      text: '닫기',
//                      btnClass: 'btn-dark popClose'
//                   }
//                },
//             })
//          },
//          error : function(data) {
//             alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
//          }      
//       });   
//    }

   
</script>


   <div>
     <button type="button" class="btn_default" id="btnLike" title="좋아요" onClick="javascript:boardLike(1)"><img src="/images/sch/co/na/like1.png" width="25px" alt="좋아요"></img></button>&nbsp;
     <button type="button" class="btn_default" id="likeHateList2">&nbsp;<span id="likeCount" style="color:red;" > <c:out value="${RQnttInfo.nttApprvlCo}"/> </span>&nbsp;</button>
     &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
     
     <button type="button" class="btn_default" id="btnHate" title="싫어요" onClick="javascript:boardLike(2)"><img src="/images/sch/co/na/hate2.png" width="25px" alt="좋아요"></button>&nbsp;
     <button type="button" class="btn_default" id="HateList" >&nbsp;<span id="hateCount"> <c:out value="${RQnttInfo.nttOppsCo}"/> </span>&nbsp;</button>
     
   </div>
   
   <form name="LikeHatePushForm" id="LikeHatePushForm">
      <!-- 인터넷지연시 중복값 넣지않기위함 -->
<!--       <input type="hidden" id="LikePushAt" value="N" /> -->
<!--       <input type="hidden" id="HatePushAt" value="N" /> -->
      <input type="hidden" id="likeHateSta" name="likeHateSta" value="V" />
      <input type="hidden" id="bbsId" name="bbsId" value="<c:out value='${RQnttInfo.bbsId}'/>" />
      <input type="hidden" id="nttSn" name="nttSn" value="<c:out value='${RQnttInfo.nttSn}'/>" />
   </form>
   
   
 <br/>