package egovframework.nfu.co.qr.service;

import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("qrQrspnsSchService")
public class QrQrspnsSchServiceImpl implements QrQrspnsSchService{

	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    /**
     * 설문 응답 리스트 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectQrspnsList(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	//페이지 목록 설정
//    	if(commonmap.get("pageIndex") == null || commonmap.get("pageIndex").equals(null) || commonmap.get("pageIndex").equals("") || commonmap.get("pageIndex")==""){
//		   commonmap.put("pageIndex" , "20");
//		}
    	
    	//시스템 아이디 설정
		commonmap.put("sysId", sysID);
		
		//월 첫째날
		//if(commonmap.get("beginDt") == null){   
		//   commonmap.put("beginDt", CommonUtil.getMonthFirst());
		//}
		
		//월말날짜
		//if(commonmap.get("endDt") == null){ 
		//   commonmap.put("endDt", CommonUtil.getMonthEnmt());
		//}
		
		//오늘날짜 가져오기
		commonmap.put("today", CommonUtil.getDate());
		commonmap.put("homePage","Y");
		   
    	try { 
    		
		   //설문 리스트 조회
		   Map qnrListPaging = commonService.selectPageList("sch_qs_qustnr.selectQustnrList", commonmap.getMap(), 20, request);
		   model.addAttribute("qnrListPaging", qnrListPaging);
		   
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectQrspnsList");
		}
    	model.addAttribute("qrpMap", commonmap.getMap());	
    	model.addAttribute("content", "nfu/sch/co/qr/qustnrRspnsList.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 설문 응답  페이지 (사용자 화면)
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectQrspnsPage(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	int qestChk = 0;
    	try {
    		
    		//사용자정보
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		//시스템 정보
    	    Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
    	    //설문대상조회
    	    String quAuth = commonmap.get("qrspnsAuth").toString();
    	    
    	    if(userInfo == null){
                //본인인증 안내페이지
                if(quAuth.indexOf("common=1")>-1){
                	return  "redirect:/"+sysID+"/common/certification.do";
                }
    	    } else {
    	    	//설문대상 권한 체크
	    	    if(!CommonAuth.hasAuthForBbs(userInfo, quAuth, sysInfo)){
	    			return CommonUtil.alertException(response, "설문대상이 아닙니다.");
	    		} else {
    				if (commonmap.get("qustnrFlag").equals("무기명")) {
    					commonmap.put("userId", CommonUtil.encryptSha(userInfo.get("mberId").toString()));
					} else {
						commonmap.put("userId", userInfo.get("mberId"));
					}
    				
    				//설문 이력 체크(중복 제거)
    				qestChk = (int)commonService.selectObject("sch_qr_qrspns.selectQestChk", commonmap.getMap());
    				if (qestChk > 0) {
    					return CommonUtil.alertException(response, "이미 설문참여를 하셨습니다.");
    				}
	    		}
	    	    
	    		//설문지 조회
				Map qestnrInfo = commonService.selectMap("sch_qs_qestnr.selectQestnrInfo", commonmap.getMap());
				model.addAttribute("qestnrMap", qestnrInfo);
				
				//설문관리 조회
				Map qustnrInfo = commonService.selectMap("sch_qs_qustnr.selectQustnrInfo", commonmap.getMap());
				model.addAttribute("qustnrMap", qustnrInfo);
			
				//설문지 번호 설정
			    commonmap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
			    model.addAttribute("qerMap", commonmap.getMap());	
			    
			    HashMap paramMap = new HashMap();		    
			    List qesList = new ArrayList();
			    
			    //설문문항조회
			    List<Map<String,Object>> qesitmList = commonService.selectList("sch_qs_qestnr.selectQesitmList", commonmap.getMap());
			    for ( int i = 0 ; i < qesitmList.size() ; i++){
		    	  //설문 문항 번호 설정
			      paramMap.put("qesitmSn", qesitmList.get(i).get("qesitmSn"));
			      
			      //설문 항목 조회
			      List qiemList = commonService.selectList("sch_qs_qestnr.selectQiemList", paramMap);
			      
			      //설문 문항 리스트 추가
		          qesList.add(qesitmList.get(i));	
		          for ( int j = 0 ; j < qiemList.size() ; j ++){
		        	  //설문 항목 리스트 추가
		        	  qesList.add(qiemList.get(j));	
		          }
			    }
			    model.addAttribute("qesListSize",qesList.size());
			    model.addAttribute("qesList",qesList);
    	    }
    	    
    	    
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectQrspnsPage");
		}
    	model.addAttribute("content", "nfu/sch/co/qr/qustnrRspnsView.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
  	 * 설문응답 등록
  	 *
  	 * @param request
  	 * @param commonmap
  	 * @param model
  	 * @return
  	 * @
  	 */
  	public void insertQrspnsInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model) {
	  
	    //사용자 정보 호출
	    Map mberInfo =(Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    
	    /** 설문자 정보 설정 */
	    String mberId = "";
	    String mberNm = "";
	    if( mberInfo == null ){
	    	commonmap.put("qmrUsId", "All");
		 	commonmap.put("qmrUsNm", "All");
			commonmap.put("qmrUsIp", CommonUtil.getPublicIpByUser(request));
	       
	    } else {
	    	mberId = (String) mberInfo.get("mberId");
	    	mberNm = (String) mberInfo.get("mberNm");
			
			//기명인지 무기명인 지 판별
		    if (commonmap.get("qustnrFlag").equals("무기명")) {
		    	//응답자 아이디
			    commonmap.put("qmrUsId", CommonUtil.encryptSha(mberId));
			    //응답자 명
			    commonmap.put("qmrUsNm", "");
			    //응답자 아이피
			    commonmap.put("qmrUsIp", "");
		    
		    } else {
		    	//응답자 아이디
			    commonmap.put("qmrUsId", mberId);
			    //응답자 명
			    commonmap.put("qmrUsNm", mberNm);
			    //응답자 아이피
			    commonmap.put("qmrUsIp", CommonUtil.getPublicIpByUser(request));

		    }
	    }
	    
	    
	    /** 설문자 정보 설정 종료 */   
	    
  		int ret = 0;
  		
 		try {
 			
 			/** qSingle (단건선택) */
 			if ( commonmap.get("qSingleAt").toString().equals("qSingle") ){ 
 			    HashMap qSingleMap  = new HashMap();
 			    //설문 번호
 			    qSingleMap.put("qustnrSn", commonmap.get("qustnrSn"));
 			    //설문지 번호
 				qSingleMap.put("qestnrSn", commonmap.get("qestnrSn"));
 				
				//설문자 아이디
				qSingleMap.put("qmrUsId", ""+commonmap.get("qmrUsId"));
				//설문자 명
				qSingleMap.put("qmrUsNm", ""+commonmap.get("qmrUsNm"));
				//설문자 아이피
				qSingleMap.put("qmrUsIp", ""+commonmap.get("qmrUsIp"));

 				
 				 //설문 응답 전화 번호 설정
 			     if ( commonmap.get("qmrUsPnum") != null ) {
 			    	 qSingleMap.put("qmrUsPnum", ""+commonmap.get("qmrUsPnum"));
 			     }
 			     String   qesitmQSingleObj = commonmap.get("qesitmQSingle_val").toString();
 			     String     qiemQSingleObj = commonmap.get("qiemQSingle_val").toString();
 			     String qSingleQesitmArr[] = qesitmQSingleObj.split("/");
 			     
 			     //항목 모음 설정
 			     String qSingleQiemArr[] = qiemQSingleObj.split("/");
 			     
 			     //결과 등록
 			     for ( int si = 0 ; si < qSingleQesitmArr.length ; si++){
 			    	
 			    	 if ( commonmap.get("qSingle"+qSingleQesitmArr[si]) != null ){
	 			    	 
	 			    	if( commonmap.get("qSingle"+qSingleQesitmArr[si]).toString().equals(qSingleQiemArr[si]) ){
	 			    		//문항 번호 설정
	 		 			    qSingleMap.put("qesitmSn",qSingleQesitmArr[si]);
	 		 			    //항목 번호 설정
	 		 			    qSingleMap.put("qiemSn",qSingleQiemArr[si]);
	 		 			   
	 		 			   //기타여부 체크
	 		 			   if(commonmap.get("qEtc"+qSingleQiemArr[si]) != null){
	 		 			      qSingleMap.put("qustnrEtc",commonmap.get("qEtc"+qSingleQiemArr[si]).toString());
	 		 			   }
	 		 			   
	 		 			   //설문 결과 등록
	 					   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsInfo", qSingleMap);
	 					   //설문 응답자 등록
	 					   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsMberInfo", qSingleMap);
	 					   qSingleMap.put("qustnrEtc", null);
	 			    	}
	 			    	
 			    	 }
 			     }
 			}
 			/** qSingle (단건선택) 종료 */
 			 
 			/** qMulti (다건선택) 시작 */
 			if( !commonmap.get("qMultiArr").toString().equals("N") ){
		    	  HashMap qMultiMap  = new HashMap();
		    	  //설문 번호
				  qMultiMap.put("qustnrSn", commonmap.get("qustnrSn"));
				  //설문지 번호
				  qMultiMap.put("qestnrSn", commonmap.get("qestnrSn"));
				  //설문자 아이디
				  qMultiMap.put("qmrUsId", ""+commonmap.get("qmrUsId"));
				  //설문자 명
				  qMultiMap.put("qmrUsNm", ""+commonmap.get("qmrUsNm"));
				  //설문자 아이피
	 			  qMultiMap.put("qmrUsIp", ""+commonmap.get("qmrUsIp"));
	 			  
	 			  //설문자 전화번호
	 			  if( commonmap.get("qmrUsPnum") != null ){
	 				  qMultiMap.put("qmrUsPnum", ""+commonmap.get("qmrUsPnum"));
	 			  }
	 			  
	 			  //다건 모음
			      String qMultiAt = commonmap.get("qMultiArr").toString();
			      String[] qMultiArr = qMultiAt.split(",");
			      
			      //결과 등록
			      for ( int m = 0 ; m < qMultiArr.length ; m++){
			    	  
				      if ( commonmap.get("qMulti"+qMultiArr[m]) != null ){
				    	   
				    	   //다건 선택 모음
					       String qMultiVal = commonmap.get("qMulti"+qMultiArr[m]).toString();
						   int mdx = qMultiVal.indexOf("/");
						   
						   //문항번호
						   String qesitmSn = qMultiVal.substring(0, mdx);
						   qMultiMap.put("qesitmSn",qesitmSn);
						   
						   //항목번호
						   String qiemSn = qMultiVal.substring(mdx+1);
						   qMultiMap.put("qiemSn",qiemSn);
						   
						   //기타여부 체크
						   if(commonmap.get("qEtc"+qiemSn) != null){
							   qMultiMap.put("qustnrEtc",commonmap.get("qEtc"+qiemSn).toString());
			 			   }
						   
						   //설문 결과 등록
						   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsInfo", qMultiMap);
						   //설문 응답자 등록
						   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsMberInfo", qMultiMap);
						   qMultiMap.put("qustnrEtc", null);
				     }
				}
 			}
 			/** qMulti (다건선택) 종료 */
		     
 			/** qScore (점수부여) 시작 */	
 			if ( commonmap.get("qScoreAt").toString().equals("qScore") ){
				   HashMap qScoreMap  = new HashMap();
				   //설문번호
				   qScoreMap.put("qustnrSn", commonmap.get("qustnrSn"));
				   //설문지번호
				   qScoreMap.put("qestnrSn", commonmap.get("qestnrSn"));
				   //설문자 아이디
				   qScoreMap.put("qmrUsId", ""+commonmap.get("qmrUsId"));
				   //설문자 명
				   qScoreMap.put("qmrUsNm", ""+commonmap.get("qmrUsNm"));
				   //설문자 아이피
				   qScoreMap.put("qmrUsIp", ""+commonmap.get("qmrUsIp"));
				  
				   //설문자 전화번호
				   if ( commonmap.get("qmrUsPnum") != null ){
					    qScoreMap.put("qmrUsPnum", ""+commonmap.get("qmrUsPnum")); 
		 	       }
				  
				  //문항 설정
				  String qesitmQScoreObj = commonmap.get("qesitmQScore_val").toString();
				  String qScoreQesitmArr[] = qesitmQScoreObj.split("/");
				  
				  //항목 설정
				  String qiemQScoreObj = commonmap.get("qiemQScore_val").toString();
				  String qScoreQiemArr[] = qiemQScoreObj.split("/");
				  
				  //결과등록
				  for ( int so = 0 ; so < qScoreQesitmArr.length ; so++ ){
					  
					  if ( commonmap.get("qScore"+qScoreQiemArr[so]) != null){
						   
						  //점수 설정
						  String scoreStr = Objects.toString(commonmap.get("qScore"+qScoreQiemArr[so]),"0");
						  if(scoreStr.equals("N")){
							  scoreStr = "0";
						  }
						   qScoreMap.put("qustnrScore", scoreStr);
						   //문항 설정
						   qScoreMap.put("qesitmSn", qScoreQesitmArr[so]);
						   //항목 설정
						   qScoreMap.put("qiemSn", qScoreQiemArr[so]);
						   
						   //기타여부 체크
						   if ( commonmap.get("qEtc"+qScoreQiemArr[so]) != null ) {
							   qScoreMap.put("qustnrEtc",commonmap.get("qEtc"+qScoreQiemArr[so]).toString());
			 			   }
						   
						   //설문 결과 등록
						   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsInfo", qScoreMap);
						   //설문 응답자 등록
						   ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsMberInfo", qScoreMap);
						   qScoreMap.put("qustnrEtc", null);
					   }
				  }
 			}
 			/** qScore (점수부여) 종료 */
				 
 			/** qSubjective (주관식) 시작 */
 			if (commonmap.get("qSubjectiveAt").toString().equals("qSubjective")) {
				HashMap qSubjectiveMap = new HashMap();
				//설문번호
				qSubjectiveMap.put("qustnrSn", commonmap.get("qustnrSn"));
				//설문지번호
				qSubjectiveMap.put("qestnrSn", commonmap.get("qestnrSn"));
			    //설문자 아이디
				qSubjectiveMap.put("qmrUsId", ""+commonmap.get("qmrUsId"));
			    //설문자 명
				qSubjectiveMap.put("qmrUsNm", ""+commonmap.get("qmrUsNm"));
			    //설문자 아이피
				qSubjectiveMap.put("qmrUsIp", ""+commonmap.get("qmrUsIp"));
				
			    //설문자 전화번호
			    if ( commonmap.get("qmrUsPnum") != null ){
					qSubjectiveMap.put("qmrUsPnum", ""+commonmap.get("qmrUsPnum")); 
	 	        }

			    //문항 설정
				String qesitmQSubjectiveObj = commonmap.get("qesitmQSubjective_val").toString();
				String qSubjectiveQesitmArr[] = qesitmQSubjectiveObj.split("/");
				
				//항목 설정
				String qiemQSubjectiveObj = commonmap.get("qiemQSubjective_val").toString();
				String qSubjectiveQiemArr[] = qiemQSubjectiveObj.split("/");
				
				//결과등록
				for (int sb = 0; sb < qSubjectiveQesitmArr.length; sb++) {
					
					if (commonmap.get("qSubjective" + qSubjectiveQesitmArr[sb]) != null) {
						
						//문항 설정
						qSubjectiveMap.put("qesitmSn", qSubjectiveQesitmArr[sb]);
						//항목 설정
						qSubjectiveMap.put("qiemSn", qSubjectiveQiemArr[sb]);
						//내용 설정
						qSubjectiveMap.put("qustnrEtc", commonmap.get("qSubjective" + qSubjectiveQesitmArr[sb]).toString());
						
						//설문 결과 등록
						ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsInfo", qSubjectiveMap);
						//설문 응답자 등록
						ret += commonService.insertQuery("sch_qr_qrspns.insertQrspnsMberInfo", qSubjectiveMap);
						qSubjectiveMap.put("qustnrEtc", null);
					}
				}
			}
 			/** qSubjective (주관식) 종료 */
 			
  		} catch (IOException e) {
  			 log.debug(" QrQrspnsController[insertQrspnsInfo] IOException : " + e.getMessage());
  		} catch (SQLException e) {
  			 log.debug(" QrQrspnsController[insertQrspnsInfo] SQLException : " + e.getMessage());
  		}	
  		PrintWriter out = null;
  		Gson gson = new Gson();
  		String json = gson.toJson(ret);
  		try {
  			response.setCharacterEncoding("utf-8");
  			out = response.getWriter();
  			out.print(json);
  		} catch (IOException e) {
  			CommonLog.debug(e, this.getClass(), "insertQrspnsInfo");
  		} finally {
  			if ( out != null ) {
	             out.flush();
			     out.close();
			}
  		}
  		return;
  }
  
    /**
     * 설문 응답 결과 보기
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectQrspnsResult(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	try { 
    		
    		//설문지 조회
			Map qestnrInfo = commonService.selectMap("sch_qs_qestnr.selectQestnrInfo", commonmap.getMap());
			model.addAttribute("qestnrMap", qestnrInfo);
			
			//문항번호  설정
		    commonmap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
		    model.addAttribute("qerMap", commonmap.getMap());

		    HashMap paramMap = new HashMap();
		    //설문 번호 설정
		    paramMap.put("qustnrSn", commonmap.get("qustnrSn"));
		    //설문지 번호 설정
		    paramMap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
		    
		    List qesList = new ArrayList();
		    
		    //설문문항조회
		    List<Map<String,Object>> qesitmList = commonService.selectList("sch_qs_qestnr.selectQesitmList", commonmap.getMap());
		    for ( int i = 0 ; i < qesitmList.size() ; i++){
		    	
		    	  //설문 항목 번호 설정
			      paramMap.put("qesitmSn", qesitmList.get(i).get("qesitmSn"));
			      qesList.add(qesitmList.get(i));
			      
			      //설문 결과(응답) 리스트
			      List qiemList = commonService.selectList("sch_qr_qrspns.selectQrspnsList", paramMap);
		          for ( int j = 0 ; j < qiemList.size() ; j ++){
		        	  	qesList.add(qiemList.get(j));	
		          }
		    }
		    model.addAttribute("qesListSize",qesList.size());
		    model.addAttribute("qesList",qesList);
		    
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectQrspnsResult");
		}
    	
    	model.addAttribute("qrpMap", commonmap.getMap());	
    	model.addAttribute("content", "nfu/sch/co/qr/qustnrRspnsResult.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
	 *  결과 엑셀 다운로드
	 *
	 * @param response
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public void downloadResult(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		//시스템 리스트 조회
  		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
  		// 관리 시스템 호출
  		List SSmanageList = (List) SystemSchSessionInfo.getSessionInfo(request, AddonUtil.nvlEmpty(""+userInfo.get("mberId"))+"_manageSysList");
  		
  		String sysId = "";
		if (commonMap.get("sysId") != null) {
			sysId = (String)commonMap.get("sysId");
		} else {
			sysId = "";
		}
		
		//권한체크	
		if (CommonAuth.hasAuthForCrud(userInfo, sysId, SSmanageList)) {
			// 워크북 생성
  			HSSFWorkbook workbook = new HSSFWorkbook();
  			// 워크시트 생성
  			HSSFSheet sheet = workbook.createSheet();
  			// 행 생성
  			HSSFRow row = sheet.createRow(0);
  			// 쎌 생성
  			HSSFCell cell;
  			
  			// 스타일
  			CellStyle cellStyle0 = workbook.createCellStyle();
  			cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
  			cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
  			Font font0 = workbook.createFont(); // 글꼴
  			font0.setFontName("맑은고딕");
  			cellStyle0.setFont(font0);
  			cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
  			cellStyle0.setBorderLeft(BorderStyle.THIN);
  			cellStyle0.setBorderRight(BorderStyle.THIN);
  			cellStyle0.setBorderBottom(BorderStyle.THIN);
  			// cellStyle0.setWrapText(true); 개행
  			
  			row = sheet.createRow(0);
				
			cell = row.createCell(0);
			cell.setCellValue("문항");
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(1);
			cell.setCellValue("항목");
			cell.setCellStyle(cellStyle0);
			
			cell = row.createCell(2);
			cell.setCellValue("결과");
			cell.setCellStyle(cellStyle0);
  			
			try {
				//설문지 조회
				Map qestnrInfo = commonService.selectMap("sch_qs_qestnr.selectQestnrInfo", commonMap.getMap());
				
				//문항번호  설정
				commonMap.put("qestnrSn", qestnrInfo.get("qestnrSn"));

			    HashMap paramMap = new HashMap();
			    //설문 번호 설정
			    paramMap.put("qustnrSn", commonMap.get("qustnrSn"));
			    //설문지 번호 설정
			    paramMap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
			    
			    List qesList = new ArrayList();
			    
			    int chk = 1;
			    
			    //설문문항조회
			    List<Map<String,Object>> qesitmList = commonService.selectList("sch_qs_qestnr.selectQesitmList", commonMap.getMap());
			    for ( int i = 0 ; i < qesitmList.size() ; i++){
			    	
			    	  //설문 항목 번호 설정
				      paramMap.put("qesitmSn", qesitmList.get(i).get("qesitmSn"));
				      qesList.add(qesitmList.get(i));
				      
				      //설문 결과(응답) 리스트
				      List<Map<String,Object>> qiemList = commonService.selectList("sch_qr_qrspns.selectQrspnsList", paramMap);
			          for ( int j = 0 ; j < qiemList.size() ; j ++){
			        	  row = sheet.createRow(chk);
			        	  chk++;
			        	  
			        	  if (j == 0) {
						      cell = row.createCell(0);
						      cell.setCellValue(qesitmList.get(i).get("qesitmTitle").toString());
						      cell.setCellStyle(cellStyle0);
			        	  }
			        	  
					      cell = row.createCell(1);
					      cell.setCellValue(qiemList.get(j).get("qiemTitle").toString());
					      cell.setCellStyle(cellStyle0);
					      
					      if (qiemList.get(j).get("qrspnsTy").equals("qScore")) {
					    	  cell = row.createCell(2);
					    	  cell.setCellValue(qiemList.get(j).get("score").toString());
					    	  cell.setCellStyle(cellStyle0);
							
					      } else {
					    	  cell = row.createCell(2);
					    	  cell.setCellValue(qiemList.get(j).get("cnt").toString());
					    	  cell.setCellStyle(cellStyle0);
							
					      }
			  				
			          }
			    }
	  			
			} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "downloadResult");
			}
			
  			String fileName = "설문 결과";
  			
  			try {
  				String header = request.getHeader("User-Agent");
  				String web = "MSIE";
  				
  				if (header.contains("Chrome"))
  					web = "Chrome";
  				else if (header.contains("Opera"))
  					web = "Opera";
  				else if (header.contains("Firefox"))
  					web = "Firefox";
  				
  				String docName = fileName;
  				response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(docName + ".xls", "UTF-8").replaceAll("\\+", "%20") + ";");
  				
  				if (web.contains("Firefox")) {
  					docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
  					response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + ".xls" + "\"");
  				} else if (web.contains("Opera")) {
  					docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
  					response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + ".xls" + "\"");
  				} else if (header.contains("Chrome")) {
  					docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
  					response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + ".xls" + "\"");
  				}
  				
  				String mimetype = "application/vnd.ms-excel";
  				
  				response.setContentType(mimetype);
  				
  				OutputStream outputStream = response.getOutputStream();
  				
  				workbook.write(outputStream);
  				workbook.close();
  				
  				outputStream.flush();
  				outputStream.close();
  			} catch (IOException e) {
  				CommonLog.debug(e, this.getClass(), "visitExcelDownload");
  			}
  			
  		}

	}
	
	/**
	 * 설문 응답 결과 보기(사용자화면)
	 */
	@SuppressWarnings({ "rawtypes", "unchecked" })
	public String selectQrspnsResultUser(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model) {    	
    	String returnPage = null; //리턴페이지 설정
    	
    	try {
    		
    		//사용자정보
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		//시스템 정보
    	    Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
    	    
    		//설문대상조회
    	    String reAuth = commonmap.get("qrspnsAuth").toString();
    	    if(!CommonAuth.hasAuthForBbs(userInfo, reAuth, sysInfo)){
    	    	return CommonUtil.alertException(response, "결과보기 대상이 아닙니다.","/"+sysID+"/qr/qrspns/selectQrspnsList.do");
    		}
    	    
    		//설문지 조회
			Map qestnrInfo = commonService.selectMap("sch_qs_qestnr.selectQestnrInfo", commonmap.getMap());
			model.addAttribute("qestnrMap", qestnrInfo);	
		    commonmap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
		    commonmap.put("userYn", "Y");
		    model.addAttribute("qerMap", commonmap.getMap());	
		    HashMap paramMap = new HashMap();
		    paramMap.put("qustnrSn", commonmap.get("qustnrSn"));
		    paramMap.put("qestnrSn", qestnrInfo.get("qestnrSn"));
		    
		    List qesList = new ArrayList();
		    //설문문항조회
		    List<Map<String,Object>> qesitmList = commonService.selectList("sch_qs_qestnr.selectQesitmList", commonmap.getMap());
		    for ( int i = 0 ; i < qesitmList.size() ; i++){
			      paramMap.put("qesitmSn", qesitmList.get(i).get("qesitmSn"));
			      qesList.add(qesitmList.get(i));	
			      List qiemList = commonService.selectList("sch_qr_qrspns.selectQrspnsList", paramMap);
		          for ( int j = 0 ; j < qiemList.size() ; j ++){
		        	  qesList.add(qiemList.get(j));
		        	  if(j == qiemList.size()-1 && !"qSubjective".equals(((Map)qiemList.get(j)).get("qrspnsTy"))) {
		        		  HashMap totalMap = new HashMap();
		        		  totalMap.put("qiemTitle", "계");
		        		  totalMap.put("qrspnsTy", ((Map)qiemList.get(j)).get("qrspnsTy"));
		        		  totalMap.put("totalcnt", ((Map)qiemList.get(j)).get("totalcnt"));
		        		  totalMap.put("totalscore", ((Map)qiemList.get(j)).get("totalscore"));
		        		  qesList.add(totalMap);
		        		  
		        	  }
		          }
		    }
		    model.addAttribute("qesListSize",qesList.size());
		    model.addAttribute("qesList",qesList);
    	}  catch (IOException e) {
    		log.debug(" QrQrspnsController[selectQrspnsResultUser] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" QrQrspnsController[selectQrspnsResultUser] SQLException : " + e.getMessage());
    	}
    	model.addAttribute("qrpMap", commonmap.getMap());	
    	model.addAttribute("content", "nfu/sch/co/qr/qustnrRspnsResultUser.jsp");
    	returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
    	
    	return returnPage;
    }
	
	//설문 결과 기타내용 확인
    public void selectQetcList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	
    	List list = null;
    	try {
    		list = commonService.selectList("sch_qr_qrspns.selectQetcList", commonMap.getMap());
    	} catch (IOException e) {
    		log.debug(" QrQrspnsController[selectQetcList] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" QrQrspnsController[selectQetcList] SQLException : " + e.getMessage());
    	}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(list);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" QrQrspnsController[selectQetcList] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }
	
}