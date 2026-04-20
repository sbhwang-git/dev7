package egovframework.nfu.co.cv.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.InetAddress;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.ibatis.javassist.NotFoundException;
import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import com.google.gson.Gson;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;
import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("CvChMberSchService")
public class CvChMberSchServiceImpl extends EgovAbstractServiceImpl implements CvChMberSchService {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "commonFileService")
	CommonFileService commonFileService;
    
    @Resource(name = "globalsProperties")
	private Properties globalsProperties;
    
    public String selectChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
	       	 	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", userInfo.get("mberId"));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
	            }
    			//목록수 설정
    			if( commonMap.get("pageIndex") == null ){
    				commonMap.put("pageIndex", 20);
    			}
        		
        		//시스템 아이디 설정
        		commonMap.put("sysId", sysID);
        		
        		//기관정보호출
        		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
        		model.addAttribute("sysInfo", sysInfo);
        		
        		//학급홈페이지 정보 조회
        		//Map chInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		Map chInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		
        		// 템플릿 아이디 체크
        		if ( chInfo.get("clasTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        				
        		} else {
        			tmplatId = (String) chInfo.get("clasTmplatId");	
        		}
        		
        		//학급코드 설정
        		commonMap.put("clasCode", chInfo.get("clasCode"));
        		
        		//학급 학생 조회 설정 ( dept: 반, clsf : 학년 )
        		commonMap.put("dept", chInfo.get("clasHmpgNm"));
        		commonMap.put("clsf", chInfo.get("clasGradeCode"));
        		
        		//학급홈페이지 회원 리스트 or 학급 회원 리스트  조회
    			Map chMberListPaging  = commonService.selectPageList("sch_cv_clashmpg.selectClasMberList", commonMap.getMap(), 
    										Integer.parseInt(commonMap.get("pageIndex").toString()), request);
    			
    		    model.addAttribute("chMberListPaging", chMberListPaging);
    		    model.addAttribute("cvMap", commonMap.getMap());
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
		    
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChMberList");
		}
    	
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgMberList.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String selectNoChPaMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			//학급홈페이지 아이디 검증 및 입력
    			String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
    			if(!nvlClasHmpgId.equals("")){
    				commonMap.put("clasHmpgId", nvlClasHmpgId);
    				request.setAttribute("clasHmpgId", nvlClasHmpgId);
    			}else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    			CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    			
    			//목록수 설정
    			if( commonMap.get("pageIndex") == null ){
    				commonMap.put("pageIndex", 20);
    			}
    			
    			//시스템 아이디 설정
    			commonMap.put("sysId", sysID);
    			
    			//기관정보호출
        		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
        		model.addAttribute("sysInfo", sysInfo);
    			
    			//학급홈페이지 정보 조회
    			//Map chInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map chInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			
    			// 템플릿 아이디 체크
    			if ( chInfo.get("clasTmplatId") == null) {
    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    				
    			} else {
    				tmplatId = (String) chInfo.get("clasTmplatId");	
    			}
    			
    			//학급코드 설정
        		commonMap.put("clasCode", chInfo.get("clasCode"));
    			
    			//학급 학생 조회 설정 ( dept: 반, clsf : 학년 )
    			commonMap.put("dept", chInfo.get("clasHmpgNm"));
    			
    			//학급홈페이지 회원 리스트 or 학급 회원 리스트  조회
    			Map chPaMberListPaging  = commonService.selectPageList("sch_cv_clashmpg.selectNoChPaMberList", commonMap.getMap(), 
    					Integer.parseInt(commonMap.get("pageIndex").toString()), request);
    			
    			model.addAttribute("chPaMberListPaging", chPaMberListPaging);
    			
    			//학년코드 조회
        		commonMap.put("cmmnCode", "clasGradeCode");
//        		List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		List gradeList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap());
        		model.addAttribute("gradeList", gradeList);
    			model.addAttribute("cvMap", commonMap.getMap());
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectNoChPaMberList");
    	}
    	
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgNoPaMberList.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String selectChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			 
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }

       	 	    
    			//학급홈페이지 정보 호출
        		//Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		// 템플릿 아이디 체크
         		if ( clasHmpgInfo.get("clasTmplatId") == null) {
         				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
         		} else {
         			tmplatId = (String) clasHmpgInfo.get("clasTmplatId");	
         		}
         		CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
				 Map chMberInfo = new HashMap();
				 Map mberInfo = new HashMap();
				 if (commonMap.get("clasConfmAt") != null) {
					 String clasConfmAt = (String) commonMap.get("clasConfmAt");
					 if ( clasConfmAt.equals("N") ) {
						
						  if ( commonMap.get("clasMberSn") == null ) {
							  return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");	
							  
						  } else {
							  
							  String clasMberSn = (String) commonMap.get("clasMberSn");
							  if ( clasMberSn.equals("N")) {
								  	// 학생 회원 조회
									commonMap.put("mberId", commonMap.get("clasMberId"));
									chMberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
									model.addAttribute("nonClasMber", "Y");
								  
							  } else {
								  	// 학급홈페이지 회원 조회 ( 승인대기 )
								  	chMberInfo = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
									commonMap.put("mberId", chMberInfo.get("mberId")); 
									if(AddonUtil.nvlEmpty(chMberInfo.get("mberTy")+"").equals("6")){
										List chldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", commonMap.getMap());
										if(chldrnList !=null &&chldrnList.size()>0){
											model.addAttribute("chldrnList", chldrnList);
										}
									}
							  }
						  }
						 
					 } else {
						// 학급홈페이지 회원 조회 ( 승인완료 )
						 chMberInfo = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
						 
						if(AddonUtil.nvlEmpty(chMberInfo.get("mberTy")+"").equals("6")){
						List chldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", chMberInfo);
							if(chldrnList !=null &&chldrnList.size()>0){
								model.addAttribute("chldrnList", chldrnList);
							}
						}
					 }
					model.addAttribute("mberInfo", chMberInfo);

				 } else {
					 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");	
				 }
				 
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChMberInfo");
    	} 
    	
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgMberInfo.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void insertChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//회원정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			if ( userInfo == null ) {
				//ajax 결과 값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				
				commonMap.put("clasMberId", userInfo.get("mberId"));
				commonMap.put("sysId", sysID);
				//학급홈페이지 회원 가입 여부 조회
				Map chMberInfo = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
				
				if( chMberInfo != null) {
					
					//학급홈페이지 회원가입 승인여부 조회
					commonMap.put("clasConfmAt", chMberInfo.get("clasConfmAt"));
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
					
					//가입 여부 결과 값 설정 ( 신규 가입 : N , 가입 정보 유무 시 : Y )
					commonMap.put("insertAt", "Y");
					
				} else {
					String year = CommonUtil.getYear();
					commonMap.put("year", year);
					List otherClas = commonService.selectList("sch_cv_clashmpg.selectOtherClasMber",commonMap.getMap());
					String mberTy = (String) userInfo.get("mberTy");
					if(otherClas.size()>0 && mberTy.equals("5")){
				      commonService.deleteQuery("sch_cv_clashmpg.deleteOtherClasMber", commonMap.getMap());
					}
					//학급홈페이지 회원 가입 신청
					commonMap.put("clasConfmAt", "N"); // 승인여부 : N ( 관리자 혹은 학급홈페이지 관리자 승인 필요  )
					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
					
					//가입 여부 결과 값 설정 ( 신규 가입 : N , 가입 정보 유무 시 : Y ) 
					commonMap.put("insertAt", "N");
				}
				
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertChMberInfo");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void insertClasMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//회원정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(userInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			userInfo = SSmberInfo_apple;
        		}
            }
			if ( userInfo == null ) {
				//ajax 결과 값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				
				//해당 사용자정보 변경
				commonMap.put("mberId", commonMap.get("clasMberId"));  
				commonMap.put("sysId", sysID);  
				
				/** 		타학년/반 학급홈페이지 탈퇴 시작 		**/
				// 타학년/반 학급홈페이지 가입 여부 체크 결과값 설정
				int chMberDelAt = 0;
				
				// 타학년/반 학급홈페이지 가입 여부 조회
				List chMberSnList = commonService.selectList("sch_cv_clashmpg.selectOtherClasMberList", commonMap.getMap());
				String clasMberId = AddonUtil.nvlEmpty(commonMap.get("clasMberId")+"");
				String clasConfmAt = "";
				
				// 타학년/반 학급홈페이지 가입 여부 조회
				if ( !chMberSnList.isEmpty() ) {
					 HashMap delMap = new HashMap();
					 //학부모에 대한정보 조회후 탈퇴 처리
					 if(!clasMberId.equals("")){
						Map mberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
						if(mberInfo !=null && AddonUtil.nvlEmpty(mberInfo.get("mberTy")+"").equals("5")){
							
							//학부모 조회후 해당 학급홈페이지 탈퇴
							Map parentsInfo = commonService.selectMap("sch_mm_mber.selectParentsInfo", commonMap.getMap());
							if(parentsInfo !=null){
								String  parentsMberId = (String) parentsInfo.get("mberId");
								commonMap.put("parentsMberId", parentsMberId);
								Map parentClasInfo = commonService.selectMap("sch_cv_clashmpg.selectParentsMberInfo", commonMap.getMap());
								if(parentClasInfo !=null){
									//가입정보
									clasConfmAt = AddonUtil.nvlEmpty(parentClasInfo.get("clasConfmAt")+"");
									commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", parentClasInfo);
								}
								commonMap.put("parentsMberId", "");
							}
						}
					 }
					 
					 delMap.put("chMberSnList", chMberSnList);
					 delMap.put("insertChMberAt", "Y");
					 
					 // 타학년/반 학급홈페이지 탈퇴 처리.
					 chMberDelAt += commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", delMap);
					 
				} else {
					chMberDelAt = 1;
				}
				/** 		타학년/반 학급홈페이지 탈퇴 종료		 **/
				
				/** 반학생 학급 홈페이지 회원가입 시작 **/
				if ( chMberDelAt == 0 ) {
					//ajax 결과 값 설정
					commonMap.put("resultAt", "N");
					
				} else {
					
					String chldrnNm = "";
					String stdnprntSn = "";
					
					//승인자 정보 입력 ( 관리자가 홈페이지 개설 시, 자동 승인)
					commonMap.put("clasConfmUsid", ""+userInfo.get("mberId"));
					commonMap.put("clasConfmUsnm", ""+userInfo.get("mberNm"));
					commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
					
					//승인날짜 입력 (입력 날짜 )
					commonMap.put("clasConfmDt", CommonUtil.getDate());
					
					//학급홈페이지 회원 자동 승인
					commonMap.put("clasConfmAt", "Y");
					
					//학급홈페이지 가입여부 확인후 학급홈페이지 가입
    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
    				if(ChMberInfo == null){
    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
    				}
    				
    				//자녀 정보 변경시 해당 학부모 학급홈페이지 가입
    				if(!clasMberId.equals("")){
						Map mberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
						if(mberInfo !=null && AddonUtil.nvlEmpty(mberInfo.get("mberTy")+"").equals("5")){
							Map parentsInfo = commonService.selectMap("sch_mm_mber.selectParentsInfo", commonMap.getMap());
							if(parentsInfo !=null){
								String  parentsMberId = (String) parentsInfo.get("mberId");
								commonMap.put("parentsMberId", parentsMberId);
								Map ChParentsMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
			    				if(ChParentsMberInfo == null){
									if(!clasConfmAt.equals("")){
										commonMap.put("clasConfmAt", clasConfmAt);
									}
			    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
			    				}
			    				chldrnNm = AddonUtil.nvlEmpty(parentsInfo.get("chldrnNm")+"");
			    				stdnprntSn = AddonUtil.nvlEmpty(parentsInfo.get("stdnprntSn")+"");
			    				
			    				//자녀 정보 수정
			    				commonService.updateQuery("sch_sb_sbscrb.updateChldrnInfo", parentsInfo);
			    				
							}
						}
					 }
    				
					//학급홈페이지 조회
            		Map hmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());
            		String clsf = "";
            		String dept = "";
            		if(hmpgInfo !=null){
            			clsf = (String) hmpgInfo.get("clasGradeCode");
            			dept = (String) hmpgInfo.get("clasHmpgNm");
            		
						//사용자 정보 조회
						Map mberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
						if(mberInfo !=null){
							if(clsf.contains("c")){
								String[] clsfTemp = clsf.split("c");
								commonMap.put("srchGradeCode", clsfTemp[0]); 
				 				clsf = clsfTemp[0];
							}
							mberInfo.put("clsf", clsf);
							mberInfo.put("dept", dept);
						//회원구분 수정
			    		commonService.updateQuery("sch_sb_sbscrb.updateMberTyInfo", mberInfo);
			    		
			    		if(!chldrnNm.equals("") && !stdnprntSn.equals("")){
			    			Map parentsMap = new HashMap(); 
			    			parentsMap.put("chldrnGrade", clsf);
			    			parentsMap.put("chldrnClas", dept);
			    			parentsMap.put("chldrnNm", chldrnNm);
			    			parentsMap.put("stdnprntSn", stdnprntSn);
			    			//자녀 정보 수정
		    				commonService.updateQuery("sch_sb_sbscrb.updateChldrnInfo", parentsMap);
			    		}
						}
            		}
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
				}
				/** 반학생 학급 홈페이지 회원가입 종료 **/
			}
				
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());

			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertClasMberInfo");
		}  finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void insertClasPaMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//회원정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			
        	//총관리자 이상시 해당 정보 수정
        	if(userInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			userInfo = SSmberInfo_apple;
        		}
            }
			if ( userInfo == null ) {
				//ajax 결과 값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				boolean chk = false; // 접근 권한 체크용 변수
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
       	 	    	chk = true;
                }
	        	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", userInfo.get("mberId"));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
					// 해당 사용자정보 변경
					commonMap.put("mberId", commonMap.get("clasMberId"));
					commonMap.put("sysId", sysID);
	
					String chldrnNm = "";
					String stdnprntSn = "";
	
					// 승인자 정보 입력 ( 관리자가 홈페이지 개설 시, 자동 승인)
					commonMap.put("clasConfmUsid", "" + userInfo.get("mberId"));
					commonMap.put("clasConfmUsnm", "" + userInfo.get("mberNm"));
					commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
	
					// 승인날짜 입력 (입력 날짜 )
					commonMap.put("clasConfmDt", CommonUtil.getDate());
	
					// 학급홈페이지 회원 자동 승인
					commonMap.put("clasConfmAt", "Y");
	
					// 학급홈페이지 가입여부 확인후 학급홈페이지 가입
					Map ChMberInfo = (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
					if (ChMberInfo == null) {
						commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
					}
	
					
	
					// ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
	            }
			}
			/** 반 학부모 학급 홈페이지 회원가입 종료 **/
				
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());

			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertClasMberInfo");
		}  finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}	
    
    public void updateChmConfmAtInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			commonMap.put("sysId", sysID);
			
			//승인자 정보 입력
			Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
            boolean chk = false; // 접근 권한 체크용 변수	
   	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
   	 	    if(!nvlClasHmpgId.equals("")){
   	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
   	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
   	 	    }else {
   	 	    	commonMap.put("resultAt", "N");
   	 	    	chk = true;
            }
        	CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(mberInfo, sysID, chAuthor)) {
            	commonMap.put("resultAt", "N");
            	chk = true; ; // 담임 or 관리자가 아닐경우
            }
            if(!chk) {
	            commonMap.put("clasConfmUsid", ""+mberInfo.get("mberId"));
				commonMap.put("clasConfmUsnm", ""+mberInfo.get("mberNm"));
				commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
				commonMap.put("conectIp", commonMap.get("clasConfmUsip"));
					
				 Map selectMap = new HashMap(); 
				 selectMap.put("mberId",mberInfo.get("mberId"));
				 
				 Map LoginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", selectMap);
					
				//오늘 접속이력이 없을시 사용자접속통계조회
				if(LoginInfo == null){
					LoginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", selectMap);
				}
				
				if(LoginInfo != null){
					String conectDt = AddonUtil.nvlEmpty(LoginInfo.get("conectDate")+"");
					commonMap.put("conectDt", conectDt);
				}
				
				
				//학급홈페이지 회원 승인여부 수정
				commonService.updateQuery("sch_cv_clashmpg.updateChmConfmAtInfo", commonMap.getMap());
				
				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
				if(ChMberInfo !=null){
					
					//학교회원정보 변경 필요 학급홈페이지 삭제알림표시 
					commonMap.put("confmMberNm", mberInfo.get("mberNm"));
					commonMap.put("confmMberId", mberInfo.get("mberId"));
					commonMap.put("confmYn", "Y");
					
					commonMap.put("mberId", ChMberInfo.get("mberId"));
					commonMap.put("mberNm", ChMberInfo.get("mberNm"));
					commonMap.put("mberTy", ChMberInfo.get("mberTy"));
					
					
					commonMap.put("histUsid", mberInfo.get("mberId"));
					commonMap.put("histUsnm", mberInfo.get("mberNm"));
					commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
					String clasConfmAt = AddonUtil.nvlEmpty(commonMap.get("clasConfmAt")+"");
					if(AddonUtil.nvlEmpty(commonMap.get("clasConfmAt")+"").equals("N")){
						commonMap.put("histTy", "N");
					}else{
						commonMap.put("histTy", "Y");
					}
				
					commonService.updateQuery("sch_mm_mber.updateMberConfm", commonMap.getMap());
				
					//이력 등록
					commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
					
					/**
					 * 25.10.20 네이티브 클라우드 전환사업
					 * sch_cl_clas.selectClasInfo, sch_cv_clashmpg.selectMberInfo 미존재 쿼리;
					 * 에러 발생으로 주석 처리
					 */
//					String mberTy = (String) ChMberInfo.get("mberTy");
//					if(mberTy.equals("5") && clasConfmAt.equals("Y")){
//						Map updateMap = new HashMap<>();
//						updateMap.put("insttCode", commonMap.get("insttCode"));
//						updateMap.put("mberId", ChMberInfo.get("mberId"));
//						Map clasMap =  commonService.selectMap("sch_cl_clas.selectClasInfo", ChMberInfo);
//						Map mberTyInfo =  commonService.selectMap("sch_cv_clashmpg.selectMberInfo", updateMap);
//						if(mberTyInfo != null && clasMap != null ){
//							String clsf = (String) clasMap.get("clasGradeCode");
//							String dept = (String) clasMap.get("clasNm");
//							mberTyInfo.put("clsf", clsf);
//							mberTyInfo.put("dept", dept);
//							commonService.updateQuery("sch_sb_sbscrb.updateMberTyInfo", mberTyInfo);
//						}
//					}
					
				}
				
				commonMap.put("resultAt", "Y");
            }
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChmConfmAtInfo");
		}  finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void deleteChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			commonMap.put("sysId", sysID);
            boolean chk = false; // 접근 권한 체크용 변수	
   	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
   	 	    if(!nvlClasHmpgId.equals("")){
   	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
   	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
   	 	    }else {
   	 	    	commonMap.put("resultAt", "N");
   	 	    	chk = true;
            }
        	CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(mberInfo, sysID, chAuthor)) {
            	commonMap.put("resultAt", "N");
            	chk = true; ; // 담임 or 관리자가 아닐경우
            }
            if(!chk) {			
				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
				if(ChMberInfo !=null){
				
					//학교회원정보 변경 필요 학급홈페이지 삭제알림표시 
					commonMap.put("confmMberNm", SSuserInfo.get("mberNm"));
					commonMap.put("confmMberId", SSuserInfo.get("mberId"));
					commonMap.put("confmYn", "H");
					
					commonMap.put("mberId", ChMberInfo.get("mberId"));
					commonMap.put("mberNm", ChMberInfo.get("mberNm"));
					commonMap.put("mberTy", ChMberInfo.get("mberTy"));
					
					
					commonMap.put("histUsid", SSuserInfo.get("mberId"));
					commonMap.put("histUsnm", SSuserInfo.get("mberNm"));
					commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
					commonMap.put("histTy", "H");
					commonMap.put("conectIp", commonMap.get("histUsip"));
					
					 Map selectMap = new HashMap(); 
					 selectMap.put("mberId",SSuserInfo.get("mberId"));
					 
					 Map LoginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", selectMap);
						
					//오늘 접속이력이 없을시 사용자접속통계조회
					if(LoginInfo == null){
						LoginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", selectMap);
					}
					
					if(LoginInfo != null){
						String conectDt = AddonUtil.nvlEmpty(LoginInfo.get("conectDate")+"");
						commonMap.put("conectDt", conectDt);
					}
					
				
					if(ChMberInfo.get("mberTy").equals("5")){
						commonService.updateQuery("sch_mm_mber.updateMberConfm", commonMap.getMap());	
						}
					
					//이력 등록
					commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
					
				}
				
				//학급홈페이지 회원 승인거부 시, 학급홈페이지 회원 삭제
				commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", commonMap.getMap());
				commonMap.put("resultAt", "Y");
            }
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectPopupList");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public String selectChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	try {
    		
    		//학급홈페이지 아이디 세션 체크
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			 //학급홈페이지 정보 호출
        		 //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		 
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
       	 	    
        		 // 템플릿 아이디 체크
         		 if ( clasHmpgInfo.get("clasTmplatId") == null) {
         				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
         		 } else {
         			tmplatId = (String) clasHmpgInfo.get("clasTmplatId");	
         		 }
				CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", userInfo.get("mberId"));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
				//학급홈페이지 회원 여부 및 권한 체크
				
				Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
				if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
					return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
				}
    			 //학급홈페이지 회원 리스트 조회
         		 commonMap.put("sysId", sysID);
         		 commonMap.put("srchConfmAt", "Y");
    			 List chMberList  = commonService.selectList("sch_cv_clashmpg.selectChMberList", commonMap.getMap());
    		     model.addAttribute("chMberList", chMberList);
    		    
    		     //공통코드 조회 ( 학급홈페이지 권한 )
    		     commonMap.put("cmmnCode", "clasAuthorTy");
    			 List authorList  = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
    		     model.addAttribute("authorList", authorList);
    		    
    		     //학급홈페이지 게시판 관리자 권한 조회
    		     commonMap.put("authorNm", "[게시판] 학급홈페이지 ("+commonMap.get("clasHmpgId")+")");
    		     List chBbsAuthorList  = commonService.selectList("sch_cv_clashmpg.selectChbbsAuthorList", commonMap.getMap());
    		     model.addAttribute("chBbsAuthorList", chBbsAuthorList);
    			
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");   			
    			
    		}
    		 
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChAuthorInfo");
    	} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgAuthor.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		PrintWriter out = null;
		
		try {
			
			//권한 수정자 정보 입력
			Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);	
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			List tempMber = commonService.selectList("sch_cv_clashmpg.selectTempMber", commonMap.getMap());
        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
        	
			if ( mberInfo == null ) {
				 commonMap.put("resultAt", "N");
				 
			} else {
				
	        	boolean chk = false; // 접근 권한 체크용 변수
	            //학급홈페이지 아이디 검증 및 입력
	            String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
	            if(!nvlClasHmpgId.equals("")){
	                commonMap.put("clasHmpgId", nvlClasHmpgId);
	            }
	            else {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // clasHmpgId 파라미터가 없는 경우
	            }
				
	        	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", mberInfo.get("mberId"));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(mberInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) { // chk가 false일 때만 정상 로직 실행
					commonMap.put("clasConfmUsid", ""+mberInfo.get("mberId"));
					commonMap.put("clasConfmUsnm", ""+mberInfo.get("mberNm"));
					commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
					if(commonMap.get("clasAuthorTy").toString().equals("")){//삭제
						commonService.deleteQuery("sch_cv_clashmpg.deleteChAuthorInfo",commonMap.getMap());
					}
					else if(!commonService.selectList("sch_cv_clashmpg.selectTempMber", commonMap.getMap()).isEmpty()){//학급홈페이지에 가입이 되있으면 update
						commonMap.put("clasMberSn", commonService.selectMap("sch_cv_clashmpg.selectTempMber", commonMap.getMap()).get("clasMberSn"));
 						commonService.updateQuery("sch_cv_clashmpg.updateChAuthorInfo", commonMap.getMap());
					}else{//학급홈페이지에 가입이 안되있는경우 insert
						commonService.insertQuery("sch_cv_clashmpg.insertChAuthorInfo", commonMap.getMap());
					}
					//학급홈페이지 권한 부여 (수정)
					commonMap.put("resultAt", "Y");
	            }
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChAuthorInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public String selectSrchMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		
    		//학급홈페이지 아이디 세션 체크
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }
       	 	    
    			//학급홈페이지 회원 리스트 조회
    			Map chMberListPaging  = commonService.selectPageList("sch_cv_clashmpg.selectTcherList", commonMap.getMap(), 10, request);//교사만 검색
    			//Map chMberListPaging  = commonService.selectPageList("sch_cv_clashmpg.selectChMberList", commonMap.getMap(), 10, request);
    			model.addAttribute("chMberListPaging", chMberListPaging);
    			 
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");   			
    			
    		}
		    
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "CvChMberController");
		} 
     
    	model.addAttribute("cvMap", commonMap.getMap());
    	return "nfu/sch/co/cv/viewChMberList";
    }
    
    public void selectChAdminInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//학급홈페이지 관리자 유무 검색
			List adminInfo = commonService.selectList("sch_cv_clashmpg.selectChMberList", commonMap.getMap());
			
			if( adminInfo.size() > 0 ){ //관리자가 이미 있는 경우
				commonMap.put("adminAt", "Y");
				
			}else{
				commonMap.put("adminAt", "N"); //관리자가 없는 경우
				
			}
			commonMap.put("resultAt", "Y"); //ajax 결과값 설정
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChAdminInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    @Override
	public String selectNoChMberList(String sysID, HttpServletRequest request, HttpServletResponse response,
			CommonMap commonMap, ModelMap model) {
    	String tmplatId = "";
    	try { 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			//학급홈페이지 아이디 검증 및 입력
    			String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
    			if(!nvlClasHmpgId.equals("")){
    				commonMap.put("clasHmpgId", nvlClasHmpgId);
    				request.setAttribute("clasHmpgId", nvlClasHmpgId);
    			}else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    			CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    			//목록수 설정
    			if( commonMap.get("pageIndex") == null ){
    				commonMap.put("pageIndex", 20);
    			}
    			
    			//시스템 아이디 설정
    			commonMap.put("sysId", sysID);
    			
    			//기관정보호출
        		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
        		model.addAttribute("sysInfo", sysInfo);
    			
    			//학급홈페이지 정보 조회
    			//Map chInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map chInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			
    			// 템플릿 아이디 체크
    			if ( chInfo.get("clasTmplatId") == null) {
    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    				
    			} else {
    				tmplatId = (String) chInfo.get("clasTmplatId");	
    			}
    			
    			//학급코드 설정
        		commonMap.put("clasCode", chInfo.get("clasCode"));
    			
    			//학급 학생 조회 설정 ( dept: 반, clsf : 학년 )
    			commonMap.put("dept", chInfo.get("clasHmpgNm"));
    			
    			//학급홈페이지 회원 리스트 or 학급 회원 리스트  조회
    			Map chMberListPaging  = commonService.selectPageList("sch_cv_clashmpg.selectNoChMberList", commonMap.getMap(), 
    					Integer.parseInt(commonMap.get("pageIndex").toString()), request);
    			
    			model.addAttribute("chMberListPaging", chMberListPaging);
    			
    			//학년코드 조회
        		commonMap.put("cmmnCode", "clasGradeCode");
//        		List gradeList = commonService.selectList("cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		List gradeList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap());
        		model.addAttribute("gradeList", gradeList);
    			model.addAttribute("cvMap", commonMap.getMap());
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectNoChMberList");
    	}
    	
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgNoMberList.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
	}
    
    @Override
	public void initPwd(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		
		String user_Id = (String) commonMap.get("mberId");
   		String sysId = (String) commonMap.get("sysId");
   		
   		Map<String, Object> resultMap = new HashMap<>();
   		
   		try {
   			Map<String, Object> sessUserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
   			
   			if ((sessUserInfo == null || sessUserInfo.isEmpty())) {
   				throw new IllegalArgumentException("[cvpl_err] 접근 권한이 없습니다.");
   			}
   			
   			Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
   			
   			// 초등학교 여부 체크
   			if (SSmanageSysInfo == null) {
   				throw new NotFoundException("[insttGrad_err] 기관 정보가 없습니다. ");
   				
   			} else {
   				String insttGrad = (String) SSmanageSysInfo.get("insttGrad");
   				
   				if ( !"elesch".equals(insttGrad) ) {
					throw new IllegalArgumentException("[elesch_err] 초등학교 회원만 비밀번호 초기화가 가능합니다.");
   				}
   				
   			}
   			
   			if (!"apple".equalsIgnoreCase(sysId)) {
   				HttpSession session = request.getSession();
   				Map<String, Object> SSchMberInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
   				
   				if(SSchMberInfo == null) {
   					throw new IllegalArgumentException("[SSchMberInfo is null] 접근 권한이 없습니다.");
   				}
   				
   				if(EgovStringUtil.isEmpty((String) SSchMberInfo.get("clasAuthorTy"))){
   					throw new IllegalArgumentException("[clasAuthorTy is empty] 접근 권한이 없습니다.");
   				}else {
   					String clasAuthorTy = (String) SSchMberInfo.get("clasAuthorTy"); 	
   					
   					if(!"0".equals(clasAuthorTy) && !"1".equals(clasAuthorTy)){
   						throw new IllegalArgumentException("[isignplus_err] 접근 권한이 없습니다.");
   					}
   				}
   			}
   			
   			if (EgovStringUtil.isEmpty(user_Id)) {
   				throw new NotFoundException("[cvpl_err] 사용자 아이디가 없습니다.");
   	   		}
   			
   			Map<String, Object> userInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
   			if (userInfo == null || userInfo.isEmpty()) {
   				throw new NotFoundException("[cvpl_err] 해당 사용자 정보가 없습니다.");
   			}else {
   				// 회원 타입 체크 ( 초등학생만 초기화 가능 )
   				String mberTy = (String) userInfo.get("mberTy");
   				
				if ( !"5".equals(mberTy) ) {
					throw new IllegalArgumentException("[mberTy_err] 학생 회원만 비밀번호 초기화가 가능합니다.");
				}
   			}
   			
   			String SSO_OPENAPI_BASE_URL = Globals.SSO_POD_URL + "api/v1/openapi/member";
   			String APIURL = SSO_OPENAPI_BASE_URL + "/initPassword.do?userId=" + user_Id;
   			System.out.println("* API URL : " + APIURL);
   			
   			String API_PASSWORD = GlobalsConfigMap.getISignSecretKey();
   			String API_USER_ID = Globals.ISIGN_API_KEY;
   			String signature = AddonUtil.makeSignature(API_PASSWORD, user_Id);
            
            HttpHeaders headers = new HttpHeaders();
            headers.set("X-API-Key", API_USER_ID);
            headers.set("X-Signature", signature);
   			
   			RestTemplate restTemplate = new RestTemplate();
   			ResponseEntity<String> res = restTemplate.exchange(APIURL, HttpMethod.POST, new HttpEntity<>(headers), String.class);
   			
   			JSONParser parser = new JSONParser();
            JSONObject jsonResponse = (JSONObject) parser.parse(res.getBody());
            String resultCode = jsonResponse.get("resultCode").toString();
            String resultMessage = jsonResponse.get("resultMessage").toString();
            
            System.out.println("------------------------------------");
            System.out.println("[ Result Data ]");
            System.out.println("------------------------------------");
            System.out.println(" > resultCode : " + resultCode);
            System.out.println(" > resultMessage : " + resultMessage);
            
            if ("000000".equals(resultCode)) {
	        	resultMap.put("result_code", "1");
	        	//비밀번호 초기화 이력 등록(181123)
				InetAddress ip = InetAddress.getLocalHost();  
				commonMap.put("histUsid", sessUserInfo.get("mberId"));
				commonMap.put("histUsnm", sessUserInfo.get("mberNm"));
				commonMap.put("histUsip", ip.getHostAddress());
				commonMap.put("histTy", "R");
				commonMap.put("conectIp", CommonUtil.getPublicIpByUser(request));
				
				 Map<String, Object> selectMap = new HashMap(); 
				 selectMap.put("mberId",sessUserInfo.get("mberId"));
				 
				 Map<String, Object> LoginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", selectMap);
    				
				 //오늘 접속이력이 없을시 사용자접속통계조회
				 if(LoginInfo == null){
					 LoginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", selectMap);
				 }
				
				 if(LoginInfo != null){
					 String conectDt = AddonUtil.nvlEmpty(LoginInfo.get("conectDate")+"");
					 commonMap.put("conectDt", conectDt);
				 }
    			
				 commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
	        }else{
            	resultMap.put("result_code", "0");
            }
   		
        } catch (HttpClientErrorException e) {
            log.error("SSO API 요청 오류 4xx", e);
        } catch (HttpServerErrorException e) {
            log.error("SSO API 서버 오류 5xx", e);
        } catch (ResourceAccessException e) {
            log.error("SSO API 연결 실패", e);
        } catch (RestClientException e) {
            log.error("SSO API 호출 중 기타 오류", e);
        } catch (Exception e) {
        	log.error("기타 오류", e);
        } finally {
        	PrintWriter out = null;
			out = response.getWriter();
			
			Gson json = new Gson();
			out.print(json.toJson(resultMap));
			
			out.flush();
			out.close();
        }
		
	}
}
