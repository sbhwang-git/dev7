package egovframework.nfu.co.sb.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import com.google.gson.Gson;

import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.GetAccesAddrsInfo;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("sbSbscrbSchService")
public class sbSbscrbSchServiceImpl implements sbSbscrbSchService{

	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;
    
    /**
     * 회원가입 페이지 01
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertSbscrbInfo01(HttpServletRequest request, String sysID, ModelMap model)  {
    	model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert01.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 회원가입 페이지 02 - 미사용
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    /*
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo02.do")
    public String insertSbscrbInfo02( @PathVariable("ctx") String sysID, ModelMap model)  {
    	model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert02.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    */
    
    /**
     * 통합로그인 회원가입시 시스템 정보 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectSysList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	List sysList = new ArrayList<>();
		try {
			
			//사용자 정보 조회
			sysList = commonService.selectList("sch_sb_sbscrb.selectSysList", commonMap.getMap());
			//결과값 설정
				
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSysList");
		}
		

		if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("localhost") > -1  
	        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
	        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1 	){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
		
		Gson gson = new Gson();	
    	String json = gson.toJson(sysList);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectMbClasHmpgInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }	
    
    
    
    /**
     * 통합로그인 회원가입시 중복검사
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectSysMberCk(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	String resultAt ="";
		try {
			
			if(commonMap.get("mberId") != null && commonMap.get("sysId") != null){
			//사용자 정보 조회
			int mberCnt = (int) commonService.selectObject("sch_sb_sbscrb.selectSysMberCk", commonMap.getMap());
				if(mberCnt > 0){
					resultAt = "N";
				}else{
					resultAt = "Y"; 
				}
			}else{
				resultAt ="X";
			}
				
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSysList");
		}
		
		Gson gson = new Gson();	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(resultAt);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectMbClasHmpgInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }	
    
    
    
    /**
     * 회원가입 페이지 02
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertSbscrbInfo02(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		if(mberInfo != null) {
    			commonMap.put("sysId", sysID);
    			commonMap.put("mberId", mberInfo.get("mberId"));
    			Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfo",commonMap.getMap());
    			
    			if(mberTyInfo !=null) {
    				return CommonUtil.alertException(response, "이미 회원가입이 완료된 회원입니다.");
    			}
    		}
    		
    		//공통코드 조회 : 사용자구분
    		commonMap.put("cmmnCode", "memberType");
    		List mberTyList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap() );
    		model.addAttribute("mberTyList", mberTyList);
    		
    		//기관코드, 기관정보 조회
    		commonMap.put("sysId", sysID);
    		
    		//시스템 정보 호출
    		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
    		model.addAttribute("sysInfo", sysInfo);
    		
    		

    		
    		
		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertSbscrbInfo02");
		}
    	
    	model.addAttribute("sbscrbInfo", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert02.jsp");
    	
    	/*
    	// 이미 등록된 사용자 인지 확인
    	if(commonmap.get("ci_Key")!=null && !commonmap.get("ci_Key").equals("")){
    		try {
				int retInt = (int)commonService.selectObject("sch_sb_sbscrb.selectMberCiKeyIsDupAt", commonMap.getMap());
				if(retInt > 0){
					CommonUtil.alertException(response, "이미 등록된 회원입니다.", "/"+sysID+"/lo/login/loginPage.do");
					return null;
				} 
    		} catch (IOException e) {
        		log.debug(" sbSbscrbController[insertSbscrbInfo02] IOException : " + e.getMessage());
        	} catch (SQLException e) {
        		log.debug(" sbSbscrbController[insertSbscrbInfo02] SQLException : " + e.getMessage());
        	}
    	}
    	
    	// 교직원일 경우 교직원인증
    	if(commonmap.get("sklstf_ty")!=null && commonmap.get("sklstf_ty").equals("1")){
    		if(commonmap.get("certiKey")==null || commonmap.get("certiKey").equals("")){
    			model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert02_pki.jsp");
    		} else {
    			model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert03.jsp");
    		}
    	} else {
    		model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert03.jsp");
    	}*/
    	
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 중복검사
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectMberIdInfo(String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	
		try {
			
			//사용자 정보 조회
			Map mberInfo = commonService.selectMap("sch_sb_sbscrb.selectMberIdInfo", commonMap.getMap());
			//결과값 설정
			commonMap.put("mberCnt", mberInfo.get("mberCnt"));
				
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMberIdInfo");
		}
		
		Gson gson = new Gson();	
		String json = gson.toJson(commonMap.getMap());
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMberIdInfo");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
		return;
    }
    
    /**
     * 나의 학급 바로가기
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectMbClasHmpgInfo(String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	
    	
    	Map resultMap = new HashMap();
    	
    	try {
    		
    		 //학급 코드 설정
    		 String clasCode = sysID+"_"+commonMap.get("clasGradeCode")+"_";
    		 commonMap.put("sysId", sysID);
    		 commonMap.put("clasCode", clasCode);
    		 
    		 //학급홈페이지 년도 설정
    		 commonMap.put("srchClasYear", CommonUtil.getYear());
    		 
    		 //학급홈페이지 조회
    		 Map chInfo = commonService.selectMap("sch_cl_clas.selectMbClasHmpgInfo", commonMap.getMap());
    		 if ( chInfo == null ) {
    			  //결과값 설정 
    			  resultMap.put("resultAt", "None");
    			  
    		 } else {
    			  //결과값 설정
    			  resultMap.put("resultAt", "Y");
    			  //년도 설정
    			  resultMap.put("srchClasYear", CommonUtil.getYear());
    			  //학급홈페이지 아이디 설정
    			  resultMap.put("clasHmpgId", chInfo.get("clasHmpgId"));
    		 }
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMbClasHmpgInfo");
		}
    	
    	Gson gson = new Gson();	
    	String json = gson.toJson(resultMap);
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectMbClasHmpgInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }	
    
    /**
     * 회원가입 페이지 03
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertSbscrbInfo03(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsert03.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
	/**
	 * 회원가입
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public void insertSbscrbInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
		int ret = 0;
		try {
			
			/** 회원 등록 시작 */
			//로그인 회원 정보 
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String paramMberId = Objects.toString(commonMap.get("mberId"), "");
			String userId = Objects.toString(userInfo.get("mberId"), "");
			if(paramMberId.isEmpty() || userId.isEmpty() || !(paramMberId.equals(userId))) { // 파라미터 아이디 변조에 대한 체크가 없어 웹취약점 발생, 파라미터 아이디가 없거나, 세션내 아이디가 없거나, 파라미터아이디와 세션 내 아이디가 다를경우 가입 불가
				commonMap.put("resultAt", "N");
			}
			else {	
				CommonMap chkMap = new CommonMap();
				chkMap.put("banId", userInfo.get("mberId"));
				chkMap.put("sysId", sysID);
				int banMberCo = (int)commonService.selectObject( "sch_mm_mber.selectBanMberCo", chkMap.getMap());
					
				if(banMberCo < 1) {
					Map<String,Object> mberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap());
					//비밀번호 암호화
					commonMap.put("mberPassword", CommonUtil.encryptSha((String)commonMap.get("mberPassword")));
					
					//사용자 관리 등록
					commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
					
					if(mberInfo == null){
						ret += commonService.insertQuery("sch_sb_sbscrb.insertMberInfo", commonMap.getMap());
					}
					
					//개인정보 제공동의 설정
					commonMap.put("agreAt", "Y");
					
					//자동승인대상인지 확인  
					commonMap.put("mberConfmTy", commonMap.get("mberTy"));
					List mberConfmList = commonService.selectList("sch_mm_mber.selectMberConfm", commonMap.getMap());
					if (mberConfmList.size() > 0) {
						//회원 승인 여부 설정 : 관리자 승인 필요
						commonMap.put("confmYn", "Y");
						commonMap.put("confmMberNm", "system");
						commonMap.put("confmMberId", "system");
					} else {
						commonMap.put("confmYn", "N");
					}
					
					//직급 : 직접입력 체크
					if ( commonMap.get("clsf") != null && commonMap.get("clsf").equals("etc") ) {
						 commonMap.put("clsf", commonMap.get("etcClsf"));
					}
					
					//직급 : 직접입력 체크
					if ( commonMap.get("dept") != null && commonMap.get("dept").equals("etc") ) {
						commonMap.put("dept", commonMap.get("etcDept"));
					}
					
			//		if ( commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
			//			commonMap.put("confmYn", "N");
			//		}
					
					Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfo",commonMap.getMap());
					
					if ( mberTyInfo == null ){
						
						//사용자 구분 등록
						ret += commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
					
					
						//학급홈페이지 가입(학생)
						if(commonMap.get("mberTy").equals("5") ){
							
							/*현재 선택한 학급홈페이지 회원가입*/
							Map ClasHmpgInfo = new HashMap<>();
							
							String  srchClasYear = CommonUtil.getYear();
							String srchGradeCode = "";
							String clasHmpgNm = "";
							if(userInfo != null) {
								srchGradeCode = (String) userInfo.get("clsf");
								clasHmpgNm = (String) userInfo.get("dept");
							}
							String date = CommonUtil.getDate();
							
							commonMap.put("srchClasYear", srchClasYear);
							
							
							srchGradeCode = (String) commonMap.get("clsf");
							clasHmpgNm = (String) commonMap.get("dept");
							
							commonMap.put("srchGradeCode", srchGradeCode);
							commonMap.put("clasHmpgNm", clasHmpgNm);
							
							commonMap.put("clasMberId", commonMap.get("mberId"));
							/*기존 정보로 가입된 학급홈페이지 체크*/
							// 타학년/반 학급홈페이지 가입 여부 조회
							List chMberSnList = commonService.selectList("sch_cv_clashmpg.selectOtherClasMberList", commonMap.getMap());
							
							// 타학년/반 학급홈페이지 가입 여부 조회
							if ( !chMberSnList.isEmpty() ) {
								HashMap delMap = new HashMap();
								delMap.put("chMberSnList", chMberSnList);
								delMap.put("insertChMberAt", "Y");
								
								// 타학년/반 학급홈페이지 탈퇴 처리.
								commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", delMap);
							}
							
							/*학급정보*/
							ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", commonMap.getMap());
							if(ClasHmpgInfo != null){
								
								commonMap.put("clasConfmAt", "N");
								commonMap.put("clasMberId", userInfo.get("mberId"));
								commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
								commonMap.put("clasAuthorTy", "");
								
								//학급홈페이지 가입여부 확인후 학급홈페이지 가입
								Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
								if(ChMberInfo == null){
									commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
								}
								
							}
						}
						else if(commonMap.get("mberTy").equals("6")){
							if ( !Objects.toString(commonMap.get("childInfo"),"").equals("")) {
								CommonMap tmpMap = new CommonMap();
								tmpMap.put("sysId", sysID);
								tmpMap.put("mberId", Objects.toString(commonMap.get("mberId"),""));
								Map tmpMberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo",tmpMap.getMap());
								
								String mberTySeq =  Objects.toString(tmpMberInfo.get("mberTySeq"),"0");
								HashMap insertMap = new HashMap();
								
								insertMap.put("mberTySeq", mberTySeq);
								insertMap.put("childInfo", commonMap.get("childInfo"));
								//최초 생성자 정보 입력
								insertMap.put("mberId", ""+commonMap.get("mberId"));
								insertMap.put("creatUsid", ""+commonMap.get("mberId"));
								insertMap.put("creatUsnm", ""+commonMap.get("mberNm"));
								insertMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
								insertMap.put("sysId", sysID);
								
								commonService.insertQuery("sch_sb_sbscrb.insertChildInfo", insertMap);
							}
							/**학부모 자녀 관리 */
							if ( commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
								
								HashMap insertMap = new HashMap();
								
								//최초 생성자 정보 입력
								insertMap.put("mberId", ""+commonMap.get("mberId"));
								insertMap.put("creatUsid", ""+commonMap.get("mberId"));
								insertMap.put("creatUsnm", ""+commonMap.get("mberNm"));
								insertMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
								insertMap.put("sysId", sysID);
								
								String chldrnCnt[] = commonMap.get("chldrnCnt").toString().split(":");
								for ( int ch = 0 ; ch < chldrnCnt.length ; ch++ ) {
									//자녀 학년
									insertMap.put("chldrnGrade", commonMap.get("chldrnGrade/"+chldrnCnt[ch]));
									//자녀 학급
									insertMap.put("chldrnClas", commonMap.get("chldrnClas/"+chldrnCnt[ch]));
									//자녀 명
									insertMap.put("chldrnNm", commonMap.get("chldrnNm/"+chldrnCnt[ch]));
									//자녀 ID
									insertMap.put("stdnprntChldrnId", commonMap.get("stdnprntChldrnId/"+chldrnCnt[ch]));
									//학부모 자녀관리 등록
									ret += commonService.insertQuery("sch_sb_sbscrb.insertChldrnInfo", insertMap);
								}
							}
							
							
							Map classInfoMap = new HashMap<>();
							Map clasHmpgInfo = new HashMap<>();
							Map chldrnClasHmpgInfo = new HashMap<>();
							String  srchClasYear = CommonUtil.getYear();
							String date = CommonUtil.getDate();
							
							// 자녀 조회
							List ChldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", commonMap.getMap());
							if(ChldrnList.size() > 0){
								String srchGradeCode = "";
								String clasHmpgNm = "";
								for(int i=0;i<ChldrnList.size();i++){
									chldrnClasHmpgInfo =  (Map) ChldrnList.get(i);
									srchGradeCode = AddonUtil.nvlEmpty(chldrnClasHmpgInfo.get("chldrnGrade")+"");
									clasHmpgNm = AddonUtil.nvlEmpty(chldrnClasHmpgInfo.get("chldrnClas")+"");
									commonMap.put("srchGradeCode", srchGradeCode);
									commonMap.put("clasHmpgNm", clasHmpgNm);
									commonMap.put("srchClasYear", srchClasYear);
									
									Map MyClassCheck = commonService.selectMap("sch_cl_clas.selectMyClassInfo", commonMap.getMap());
									/*기존 정보로 가입된 학급홈페이지 체크*/
									if(MyClassCheck == null){
										/*기존 정보로 가입된 학급홈페이지 체크*/
										/**학부모 자녀 관리 */
										//자녀 학년
										classInfoMap.put("srchGradeCode", srchGradeCode);
										//자녀 학급
										classInfoMap.put("clasHmpgNm", clasHmpgNm);
										//시스템ID
										classInfoMap.put("sysId", commonMap.get("sysId"));
										//현재년도
										classInfoMap.put("srchClasYear", srchClasYear);
										/*학급정보*/
										clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", classInfoMap);
										if(clasHmpgInfo != null){
											commonMap.put("clasConfmAt", "N");
											commonMap.put("clasMberId", commonMap.get("mberId"));
											commonMap.put("clasHmpgId", clasHmpgInfo.get("clasHmpgId"));
											commonMap.put("clasAuthorTy", "");
											
											//학급홈페이지 가입여부 확인후 학급홈페이지 가입
											Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
											if(ChMberInfo == null){
												commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
											}
										}
									}
								}
							}
							
						}
	
						/** 회원 등록 종료 */
						
						/** 이력등록 시작 */
						//이력정보 설정
						commonMap.put("histUsid", commonMap.get("mberId"));
						commonMap.put("histUsnm", commonMap.get("mberNm"));
						commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
						commonMap.put("agreAt", "Y");
						commonMap.put("histTy", "I");
						commonMap.put("conectIp", commonMap.get("histUsip"));
						
						//회원 접속이력 ip 조회
						//오늘날짜로 조회
						Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
						
						//오늘 접속이력이 없을시 사용자접속통계조회
						if(loginInfo == null){
							loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
						}
						
						if(loginInfo != null){
							String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
							commonMap.put("conectDt", conectDt);
						}
						
						
						//사용자 관리 이력 등록
						ret += commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
						
						//개인정보동의 내역 이력 등록
						ret += commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
						
						/** 이력 등록 종료*/
						
						//ajax 결과 값 설정
						if ( ret != 4  &&  ret != 3 ) {
							 commonMap.put("resultAt", "N");
							 
						}
						else {
							 commonMap.put("resultAt", "Y");
						}
					}
					else{ //중복회원가입
						 commonMap.put("resultAt", "C");
					}
				}
				else { //가입차단된 아이디일때
					Map banMberInfo = commonService.selectMap("sch_mm_mber.selectBanMber", chkMap.getMap());
					String banRsn = Objects.toString(banMberInfo.get("banRsn"),"");
					 commonMap.put("resultAt", "B");
					 commonMap.put("rsn",banRsn);
				}
				
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertSbscrbInfo");
		}
		
		PrintWriter out = null;
		response.setCharacterEncoding("utf-8");
		Gson gson = new Gson();
		
		try {
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "insertSbscrbInfo");
		} finally { 
			if ( out != null ) {
				out.flush();
				out.close();
			}
		}	
		return;
	}
	
    
    
    /**
     * 통합로그인 회원가입
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    
    public void ssoInsertSbscrbInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	Map resultMap = new HashMap<>();
    	try {
    		String mberId = AddonUtil.nvlEmpty(""+commonMap.get("mberId"));
    		String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
    		
    		if(mberId.equals("") || sysId.equals("")){
    			resultMap.put("resultAt", "X");
    		}else{
    		
    		/** 회원 등록 시작 */
			Map<String,Object> mberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap());
    		//비밀번호 암호화
        	commonMap.put("mberPassword", CommonUtil.encryptSha(""));
    		
    		//사용자 관리 등록
        	commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
        	
        	if(mberInfo !=null){
        		ret += commonService.updateQuery("sch_sb_sbscrb.updateMberInfo", commonMap.getMap());
        	}else{
        		ret += commonService.insertQuery("sch_sb_sbscrb.insertMberInfo", commonMap.getMap());
        	}
    		
    		//개인정보 제공동의 설정
    		commonMap.put("agreAt", "Y");
    		
    		//자동승인대상인지 확인  
    		commonMap.put("mberConfmTy", commonMap.get("mberTy"));
    		List mberConfmList = commonService.selectList("sch_mm_mber.selectMberConfm", commonMap.getMap());
    		if (mberConfmList.size() > 0) {
    			//회원 승인 여부 설정 : 관리자 승인 필요
    			commonMap.put("confmYn", "Y");
    			commonMap.put("confmMberNm", "system");
    			commonMap.put("confmMberId", "system");
			} else {
				commonMap.put("confmYn", "N");
			}
    		
    		//직급 : 직접입력 체크
    		if ( commonMap.get("clsf") != null && commonMap.get("clsf").equals("etc") ) {
    			 commonMap.put("clsf", commonMap.get("etcClsf"));
    		}
    		
    		//직급 : 직접입력 체크
    		if ( commonMap.get("dept") != null && commonMap.get("dept").equals("etc") ) {
    			commonMap.put("dept", commonMap.get("etcDept"));
    		}
    		
//    		if ( commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
//    			commonMap.put("confmYn", "N");
//    		}
    		
    			int mberCnt = (int) commonService.selectObject("sch_sb_sbscrb.selectSysMberCk", commonMap.getMap());
    			if(mberCnt > 0){
    				resultMap.put("resultAt", "S");
    			}else{
    				ret += commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
    				
    			
    		
    		//학급홈페이지 가입(학생)
    		if(commonMap.get("mberTy").equals("5") ){
    			
    			/*현재 선택한 학급홈페이지 회원가입*/
    			Map ClasHmpgInfo = new HashMap<>();
    			
    			String  srchClasYear = CommonUtil.getYear();
    			String srchGradeCode = (String) commonMap.get("clsf");
    			String clasHmpgNm = (String) commonMap.get("dept");
    			String date = CommonUtil.getDate();
    			
    			commonMap.put("srchClasYear", srchClasYear);
    			
    			commonMap.put("srchGradeCode", srchGradeCode);
    			commonMap.put("clasHmpgNm", clasHmpgNm);
    			
    			commonMap.put("clasMberId", commonMap.get("mberId"));
    			/*기존 정보로 가입된 학급홈페이지 체크*/
				// 타학년/반 학급홈페이지 가입 여부 조회
				List chMberSnList = commonService.selectList("sch_cv_clashmpg.selectOtherClasMberList", commonMap.getMap());
				
				// 타학년/반 학급홈페이지 가입 여부 조회
				if ( !chMberSnList.isEmpty() ) {
					 HashMap delMap = new HashMap();
					 delMap.put("chMberSnList", chMberSnList);
					 delMap.put("insertChMberAt", "Y");
					 
					 // 타학년/반 학급홈페이지 탈퇴 처리.
					 commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", delMap);
					
				}
				
    			/*학급정보*/
    			ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", commonMap.getMap());
    			if(ClasHmpgInfo != null){
    				
    					commonMap.put("clasConfmAt", "N");
    				commonMap.put("clasMberId", commonMap.get("mberId"));
    				commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
    				commonMap.put("clasAuthorTy", "");
    				
    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
    				if(ChMberInfo == null){
    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
    				}
    				
    			}
    		}else if(commonMap.get("mberTy").equals("6")){
    			
        		/**학부모 자녀 관리 */
        		if ( commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
        			
        			 HashMap insertMap = new HashMap();
    				
    				 //최초 생성자 정보 입력
    				 insertMap.put("mberId", ""+commonMap.get("mberId"));
    				 insertMap.put("creatUsid", ""+commonMap.get("mberId"));
    				 insertMap.put("creatUsnm", ""+commonMap.get("mberNm"));
    				 insertMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
    				 insertMap.put("sysId", sysId);
    				 
    		    	 int chldrnCnt = Integer.parseInt((String) commonMap.get("chldrnCnt"));
    		    	 for ( int ch = 0 ; ch < chldrnCnt ; ch++ ) {
    		    		 
    		    		 	String chldInfoCheck = AddonUtil.nvlEmpty(""+commonMap.get("chldInfoCheck/"+ch));
    		    		 	if(chldInfoCheck.equals("Y")){
	    		    		   //자녀 학년
	    		    		   insertMap.put("chldrnGrade", commonMap.get("chldrnGrade/"+ch));
	    		    		   //자녀 학급
	    		    		   insertMap.put("chldrnClas", commonMap.get("chldrnClas/"+ch));
	    		    		   //자녀 명
	    		    		   insertMap.put("chldrnNm", commonMap.get("chldrnNm/"+ch));
	    		    		   //자녀 ID
	    		    		   insertMap.put("stdnprntChldrnId", commonMap.get("stdnprntChldrnId/"+ch));
	    		    		   //학부모 자녀관리 등록
	    		    		   ret += commonService.insertQuery("sch_sb_sbscrb.insertChldrnInfo", insertMap);
    		    		 	}
    		    	 } 
        				 
        		}
    			
    			
    			Map classInfoMap = new HashMap<>();
				Map clasHmpgInfo = new HashMap<>();
				Map chldrnClasHmpgInfo = new HashMap<>();
				String  srchClasYear = CommonUtil.getYear();
				String date = CommonUtil.getDate();
    			
					// 자녀 조회
					List ChldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", commonMap.getMap());
					if(ChldrnList.size() > 0){
						String srchGradeCode = "";
		    			String clasHmpgNm = "";
		    			for(int i=0;i<ChldrnList.size();i++){
	    				chldrnClasHmpgInfo =  (Map) ChldrnList.get(i);
		    			srchGradeCode = AddonUtil.nvlEmpty(chldrnClasHmpgInfo.get("chldrnGrade")+"");
		    			clasHmpgNm = AddonUtil.nvlEmpty(chldrnClasHmpgInfo.get("chldrnClas")+"");
						commonMap.put("srchGradeCode", srchGradeCode);
						commonMap.put("clasHmpgNm", clasHmpgNm);
						commonMap.put("srchClasYear", srchClasYear);
						
			    		Map MyClassCheck = commonService.selectMap("sch_cl_clas.selectMyClassInfo", commonMap.getMap());
		    			/*기존 정보로 가입된 학급홈페이지 체크*/
		    			if(MyClassCheck == null){
			    			/*기존 정보로 가입된 학급홈페이지 체크*/
			    				/**학부모 자녀 관리 */
				    		   //자녀 학년
				    		   classInfoMap.put("srchGradeCode", srchGradeCode);
				    		   //자녀 학급
				    		   classInfoMap.put("clasHmpgNm", clasHmpgNm);
				    		   //시스템ID
				    		   classInfoMap.put("sysId", commonMap.get("sysId"));
				    		   //현재년도
				    		   classInfoMap.put("srchClasYear", srchClasYear);
				    		   /*학급정보*/
				    		   clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", classInfoMap);
				    		   if(clasHmpgInfo != null){
			    				    commonMap.put("clasConfmAt", "N");
				    			    commonMap.put("clasMberId", commonMap.get("mberId"));
				    				commonMap.put("clasHmpgId", clasHmpgInfo.get("clasHmpgId"));
				    				commonMap.put("clasAuthorTy", "");
				    				
				    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
				    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
				    				if(ChMberInfo == null){
				    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
				    				}
				    			}
		    			}
	    			}
				}
    			
    			
    		}
			

    		
    		/** 회원 등록 종료 */
    		
    		/** 이력등록 시작 */
   		 
    		//이력정보 설정
			commonMap.put("histUsid", commonMap.get("mberId"));
			commonMap.put("histUsnm", commonMap.get("mberNm"));
			commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
			commonMap.put("agreAt", "Y");
			commonMap.put("histTy", "I");
			commonMap.put("conectIp", commonMap.get("histUsip"));
			
			//회원 접속이력 ip 조회
			//오늘날짜로 조회
			Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
			
			//오늘 접속이력이 없을시 사용자접속통계조회
			if(loginInfo == null){
				loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
			}
			
			if(loginInfo != null){
				String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
				commonMap.put("conectDt", conectDt);
			}
			
			
			//사용자 관리 이력 등록
			ret += commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
			
			//개인정보동의 내역 이력 등록
    		ret += commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
    		
    		/** 이력 등록 종료*/
    		}
    		
	    		//ajax 결과 값 설정
	    		if ( ret == 4 ) {
	    			resultMap.put("resultAt", "Y");
	    		}
    		}
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertSbscrbInfo");
		}
    	
    	
    	if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("help") > -1  
	        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
	        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1 	){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
    	
    	PrintWriter out = null;
    	response.setCharacterEncoding("utf-8");
		Gson gson = new Gson();
    	
		try {
			  out = response.getWriter();
			  String result = gson.toJson(resultMap); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "insertSbscrbInfo");
		} finally { 
			if ( out != null ) {
		             out.flush();
				     out.close();
			}
		}	
    	return;
    }
    
    /**
     * 회원정보 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectSbscrbInfo(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	String returnUrl = "";
    	
    	try {
    		//접속 회원 정보 호출
    		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( mberInfo == null ) {
    			 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			
    		} else {
    			commonMap.put("sysId", sysID);
    			model.addAttribute("sysId", sysID);
    			//회원정보에 시스템아이디 입력(꿈이온 제외)
    			if(sysID != null && !sysID.equals("dreameon")) {
    				mberInfo.put("sysId", sysID);
    			}
    			//회원정보 전달
    			model.addAttribute("mberInfo", mberInfo);
    			
    			//회원 구분 리스트  조회 : 공통코드
        		commonMap.put("cmmnCode", "memberType");
        		List mberTyList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("mberTyList", mberTyList);
    			
    			//회원 구분 조회
    			if ( mberInfo.get("mberTy") == null ) {
    				 commonMap.put("mberTy", null);
    				
    			} else {
    				
    				Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
    				String insttGrad = "";
    		    	if(sysInfo != null){
    		    		insttGrad = AddonUtil.nvlEmpty(sysInfo.get("insttGrad")+"");
    		    		if(insttGrad.equals("spclschl")){
            		    model.addAttribute("insttGrad", insttGrad);
    		    		}
    		    	}
    				
    				//회원 구분 설정
    				int mberTy = Integer.parseInt(mberInfo.get("mberTy").toString());
    				List chldrn_ClsfList  = null;
    				List chldrn_DeptList  = null;
    				/** 회원구분 교직원(3), 기타회원(4), 학부모(6), 졸업생(7) 종료*/
    				
    				//자녀 조회 ( 학부모 )
    				List chldrnList = commonService.selectList("sch_mm_mber.selectChldrnListP", mberInfo);
    				
    				/** 회원구분 학생(5), 학부모(6) */  
    				if ( mberTy == 5 || mberTy == 6) {
    					if (mberTy == 6) {
    	    				commonMap.put("mberId", mberInfo.get("mberId").toString());
    						Map childInfo_ = commonService.selectMap("sch_sb_sbscrb.selectChildInfo", commonMap.getMap());
                		    model.addAttribute("childInfo_", childInfo_);
    					}
    	        		//기관조회
    					 Map insttMap = commonService.selectMap("sch_sm_sys.selectInstSmInfo", mberInfo);
    					 if ( insttMap != null ) {
    						 
    						 //학년 조회
    						 List clsfList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap() );
    						 
    						 //반 조회
    						 commonMap.put("srchGradeCode", mberInfo.get("clsf"));
    						 List deptList = commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap() );
    						 
    						 model.addAttribute("clsfList",  clsfList);
    						 model.addAttribute("deptList",  deptList);
//    						 List clasList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
    						 // 자녀 학년/반 셀렉트박스
    						 if(chldrnList !=null &&chldrnList.size() > 0){
	        						Map<String, Object> chldrnInfo = new HashMap<>();
		        					for(int i=0; i<chldrnList.size();i++){
		        						chldrnInfo = (Map<String, Object>) chldrnList.get(i);
		        						commonMap.put("srchGradeCode",chldrnInfo.get("chldrnGrade"));
		        						commonMap.put("sysId", chldrnInfo.get("sysId"));
		        						chldrn_ClsfList = commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap());
		        						chldrn_DeptList = chldrn_ClsfList ;
//		        						clasCodeList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
		        						model.addAttribute("clsfList"+(i), chldrn_ClsfList);
		        						model.addAttribute("deptList"+(i), chldrn_DeptList);
		        					}
	        					}
    						 
/*   						 
    						 //학년 코드 조회
	    					 commonMap.put("cmmnCode", "clasGradeCode");
	    	        		 List clsfList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
    						 
    						  //기관등급 조회
    						  if ( insttMap.get("insttGrad") != null && !insttMap.get("insttGrad").equals("") ) {
    							   		
    							   String insttGrad = (String) insttMap.get("insttGrad");
    							     
    							   //중,고등학교
    	        				   if ( insttGrad.equals("mskul") || insttGrad.equals("hgschl") ) {
    	        				  	    List newGradeList = new ArrayList();
    	        				  		newGradeList.add(clsfList.get(1)); //1학년
    	        				  		newGradeList.add(clsfList.get(2)); //2학년
    	        				  		newGradeList.add(clsfList.get(3)); //3학년
    	        				  		newGradeList.add(clsfList.get(7)); //특수학급
    	        				  		model.addAttribute("clsfList",  clsfList);
    	        				  				
    	        				  		//초등학교  : 유치원, 특수학급 1 ~ 6학년
    	        				  	} else {
    	        				  		model.addAttribute("clsfList",  clsfList);
    	        				  	}
    							   	
    		        				Map clasMap = new HashMap();
    		        				//학급리스트 생성
    		        				commonMap.put("srchClasYear", CommonUtil.getYear());
    		        				commonMap.put("clasTy","school");

    		        				List clasList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
		        					
		        					if(chldrnList.size() > 0){
		        						Map<String, Object> chldrnInfo = new HashMap<>();
    		        					for(int i=0; i<chldrnList.size();i++){
    		        						chldrnInfo = (Map<String, Object>) chldrnList.get(i);
    		        						commonMap.put("srchGradeCode",chldrnInfo.get("chldrnGrade"));
    		        						clasCodeList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
    		        						model.addAttribute("clasCodeList"+(i), clasCodeList);
    		        					}
		        					}
		        					commonMap.put("srchGradeCode",mberInfo.get("clsf"));
		        					clasCodeList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
    		        				
    		        				model.addAttribute("clasCodeList", clasCodeList);
    		        				model.addAttribute("clasList", clasList);
    		        				 
    						   } else {
    							   return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");  
    						   }*/
    						   
    					 } else {
    						 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");    					 
    					 }
    					 /** 회원구분 학생(5), 담임교사(8) 종료 */  
    				
    				} else if(mberTy==3 || mberTy == 8){
    					
    					String year = CommonUtil.getYear();
        		    	String clasYear = getSrchClasYear(year);
        		    	mberInfo.put("clasYear",clasYear);
    					List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", mberInfo);
    					if(clasAuthor != null){
    						model.addAttribute("clasAuthor",clasAuthor);
    					}
    					
    					
    				/** 회원구분 교직원(3), 기타회원(4), 졸업생(7)  */
    				} else {
    					//사용 안함 (.jsp 해당기능 x)
    					
    					//직급코드 조회 : 공통코드
						commonMap.put("cmmnCode","memberClsf");
						List clsfList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
						model.addAttribute("clsfList", clsfList);
						
						//부서코드 조회 : 공통코드
						commonMap.put("cmmnCode","mberDept");
						List deptList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
						model.addAttribute("deptList", deptList);
    					
    				}
    				
    				
    				if(chldrnList.size() >0){
    					model.addAttribute("chldrnList", chldrnList);
    				}else{
    					model.addAttribute("chldrnList", null);
    				}
    				
    				/** 소속 홈페이지 조회*/
    				List usrSysList = commonService.selectList("sch_sb_sbscrb.selectMberSysList", mberInfo);
    				if ( usrSysList.size() > 0 ) {
    						model.addAttribute("usrSysList", usrSysList);
    				} else {
    					model.addAttribute("usrSysList", null);
    				}
    				/** 소속 홈페이지 조회 종료*/
    				
    				//멤버타입이 학부모 일경우 자식들 꺼들도 조회
    				/** 나의 학급홈페이지 목록*/
    				model.addAttribute("srchClasYear", CommonUtil.getYear());
    				mberInfo.put("srchClasYear", CommonUtil.getYear());
    				List myClasList = commonService.selectList("sch_cl_clas.selectmyClasList", mberInfo);
    				if(myClasList.size() >0){
    					model.addAttribute("myClasList",myClasList);
    				}
    				
    				/* 최근 접속 시간 조회 시작 */
    				CommonMap tempMap = new CommonMap();
    				tempMap.put("mberId", mberInfo.get("mberId"));
    				Map lastAccesTimeMap = commonService.selectMap("sch_st_mberacces.selectLastAccesDate", tempMap.getMap());
    				String lastAccesTime = Objects.toString(lastAccesTimeMap.get("lastDate"),"");
    				model.addAttribute("lastAccesTime",lastAccesTime);
    				/* 최근 접속 시간 조회 종료 */
    			}
    		}
    		
    		// 학교홈페이지 와 꿈이온 홈페이지 리턴페이지 분기
    		if(sysID.equals("dreameon")) {
    			returnUrl = "nfu/sch/co/sb/sbscrbInfoH.jsp";
    		} else {
    			returnUrl = "nfu/sch/co/sb/sbscrbInfo.jsp";
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSbscrbInfo");
		}
    	
    	model.addAttribute("content", returnUrl);
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    // 학교조회년도 보정 *AddonCommon*
    public String getSrchClasYear(String srchClasYear)  {
        // 현재 년도 입력
            String year = CommonUtil.getYear();
            // 매해 1,2월의 경우 지난년도의 학급이 유지됨으로 자동변경
            if(AddonUtil.find(CommonUtil.getMonth(),"/01") || AddonUtil.find(CommonUtil.getMonth(),"/02")){
                year = ""+(Integer.parseInt(year)-1);
            }
            srchClasYear =  year;
            
        return srchClasYear;
    }
    
    /**
     * 회원정보수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void updateSbscrbInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0; 
    	// 시스템아이디입력
    	commonMap.put("sysId",sysID);
    	boolean chk = true;
    	String sttusCd = "";
    	try {
    		
    		//로그인 회원 정보 
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if ( userInfo == null ) {
				 CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				 return;
				
			} else {
				String userSeq = Objects.toString(userInfo.get("mberSeq"), "");
				String chkMberSeq = Objects.toString(commonMap.get("mberSeq"), "");
				if(userSeq.isEmpty() || !userSeq.equals(chkMberSeq)) {
					sttusCd = "0x0001";
					chk = false;
				}
				String userTySeq = Objects.toString(userInfo.get("mberTySeq"), "");
				String chkMberTySeq = Objects.toString(commonMap.get("mberTySeq"), "");
				if(userTySeq.isEmpty() || !userTySeq.equals(chkMberTySeq)) {
					sttusCd = "0x0002";
					chk = false;
				}

				String userId = Objects.toString(userInfo.get("mberId"), "");
				if(userId.isEmpty()) {
					sttusCd = "0x0003";
					chk = false;
				}else {
					commonMap.put("mberId", userId);
				}
				
				String userNm = Objects.toString(userInfo.get("mberNm"), "");
				if(userNm.isEmpty()) {
					sttusCd = "0x0004";
					chk = false;
				}else {
					commonMap.put("mberNm", userNm);
				}
				String userInsttNm = Objects.toString(userInfo.get("insttNm"), "");
				if(userInsttNm.isEmpty()) {
					sttusCd = "0x0005";
					chk = false;
				}else {
					commonMap.put("insttNm", userInsttNm);
				}
				
				String userTy = Objects.toString(userInfo.get("mberTy"), ""); // 마이페이지에서 수정할 수 없는 4가지 값은 파라미터 변조를 막기위해 세션 userInfo를 그대로 사용
				if(userTy.isEmpty()) {
					sttusCd = "0x0006";
					chk = false;
				}else {
					commonMap.put("mberTy", userTy);
				}
				
				if(!chk) {
					commonMap.put("sttusCd", sttusCd);
					commonMap.put("resultAt", "N");
				}
				else{
					String  srchClasYear = CommonUtil.getYear();
					String date = CommonUtil.getDate();
					
		    		//직급 : 직접입력 체크
		    		if ( commonMap.get("clsf") != null && commonMap.get("clsf").equals("etc") ) {
		    			 commonMap.put("clsf", commonMap.get("etcClsf"));
		    		}
		    		
		    		//직급 : 직접입력 체크
		    		if ( commonMap.get("dept") != null && commonMap.get("dept").equals("etc") ) {
		    			commonMap.put("dept", commonMap.get("etcDept"));
		    		}
		    		
		    		// 자동승인일경우 학급홈페이지 가입(학생 )
		    		if(commonMap.get("mberTy").equals("5")){
		    			
		    			/*현재 선택한 학급홈페이지 회원가입*/
		    			Map ClasHmpgInfo = new HashMap<>();
		    			
		    			
		    			String userSrchGradeCode = (String) userInfo.get("clsf");
		    			String userClasHmpgNm = (String) userInfo.get("dept");
		    			
		    			commonMap.put("srchClasYear", srchClasYear);
		    			
		    			String commonSrchGradeCode = (String) commonMap.get("clsf");
		    			String commonClasHmpgNm = (String) commonMap.get("dept");
		    			
		    			commonMap.put("srchGradeCode", commonSrchGradeCode);
		    			commonMap.put("clasHmpgNm", commonClasHmpgNm);
		    			if(!((userSrchGradeCode.equals(commonSrchGradeCode)) || (userClasHmpgNm.equals(commonClasHmpgNm)))){
		    				
		    				commonMap.put("clasMberId", commonMap.get("mberId"));
		    				/*기존 정보로 가입된 학급홈페이지 체크*/
		    				// 타학년/반 학급홈페이지 가입 여부 조회
		    				List chMberSnList = commonService.selectList("sch_cv_clashmpg.selectOtherClasMberList", commonMap.getMap());
		    				String clasMberId = AddonUtil.nvlEmpty(commonMap.get("clasMberId")+"");
		    				String clasConfmAt = "";
		    				
		    				// 타학년/반 학급홈페이지 가입 여부 조회
		    				if ( !chMberSnList.isEmpty() ) {
		    					 HashMap delMap = new HashMap();
		    					 
		    					 //학부모에 대한정보 조회후 탈퇴 처리
		    					 if(!clasMberId.equals("")){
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
		    					 
		    					 delMap.put("chMberSnList", chMberSnList);
		    					 delMap.put("insertChMberAt", "Y");
		    					 
		    					 // 타학년/반 학급홈페이지 탈퇴 처리.
		    					 commonService.deleteQuery("sch_cv_clashmpg.deleteChMberInfo", delMap);
		    					
		    				}
			    			
			    			/*학급정보*/
			    			ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", commonMap.getMap());
			    			if(ClasHmpgInfo != null){
			    				
			    				//승인자 정보 입력
			    				commonMap.put("clasConfmUsid", "");
			    				commonMap.put("clasConfmUsnm", "");
			    				commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
			    				commonMap.put("clasMberId", userInfo.get("mberId"));
			    				//승인날짜 입력 (입력 날짜 )
			    				
			    				commonMap.put("clasConfmDt", date);
			    				commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
			    				commonMap.put("clasConfmAt", "N");
			    				commonMap.put("clasAuthorTy", "");
			    				
			    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
			    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
			    				if(ChMberInfo == null){
			    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
			    				}
			    				
			    				//자녀 정보 변경시 해당 학부모 학급홈페이지 가입
			    				if(!clasMberId.equals("")){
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
					    				parentsInfo.put("chldrnGrade", commonSrchGradeCode);
					    				parentsInfo.put("chldrnClas", commonClasHmpgNm);
					    				parentsInfo.put("chldrnNm", AddonUtil.nvlEmpty(parentsInfo.get("chldrnNm")+""));
					    				
					    				//자녀 정보 수정
					    				commonService.updateQuery("sch_sb_sbscrb.updateChldrnInfo", parentsInfo);
									}
								 }
			    			}
			    			
		    			}
		    		}
		    		
		    		
		    		
		    		/**학부모 자녀 관리 */
		    		if (commonMap.get("mberTy").equals("6") && commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
		    			
		    			Map ClassInfoMap = new HashMap<>();
		    			Map ClasHmpgInfo = new HashMap<>();
		    			String userSrchGradeCode = "";
		    			String userClasHmpgNm = "";
	    				String chldrnCnt[] = commonMap.get("chldrnCnt").toString().split(":");
				    	for ( int ch = 0 ; ch < chldrnCnt.length ; ch++ ) {
					    		userSrchGradeCode = (String) commonMap.get("chldrnGrade/"+chldrnCnt[ch]);
					    		userClasHmpgNm = (String) commonMap.get("chldrnClas/"+chldrnCnt[ch]);
					    		
					    		userInfo.put("srchClasYear", srchClasYear);
					    		userInfo.put("srchGradeCode", userSrchGradeCode);
					    		userInfo.put("clasHmpgNm", userClasHmpgNm);
				    		   
				    		    Map MyClassCheck = commonService.selectMap("sch_cl_clas.selectMyClassInfo", userInfo);
				    			/*기존 정보로 가입된 학급홈페이지 체크*/
				    			if(MyClassCheck == null){
				    				
					    		   //자녀 학년
					    		   ClassInfoMap.put("srchGradeCode", userSrchGradeCode);
					    		   //자녀 학급
					    		   ClassInfoMap.put("clasHmpgNm", userClasHmpgNm);
					    		   //시스템ID
					    		   ClassInfoMap.put("sysId", sysID);
					    		   //현재년도
					    		   ClassInfoMap.put("srchClasYear", srchClasYear);
				    				
					    		   /*학급정보*/
					    		   ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", ClassInfoMap);
					    		   
					    		   if(ClasHmpgInfo != null){
					    				
					    				//승인자 정보 입력 )
					    				commonMap.put("clasConfmUsid", "");
					    				commonMap.put("clasConfmUsnm", "");
					    				commonMap.put("clasConfmUsip", "");
					    				commonMap.put("clasMberId", userInfo.get("mberId"));
					    				//승인날짜 입력 (입력 날짜 )
					    				
					    				commonMap.put("clasConfmDt", date);
					    				commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
					    				commonMap.put("clasConfmAt", "N");
					    				commonMap.put("clasAuthorTy", "");
					    				
					    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
					    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
					    				if(ChMberInfo == null){
					    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
					    				}
					    			}
				    				
				    			}
				    	 } 
		    		}
			    	 if(commonMap.get("childInfo") != null && !"".equals(commonMap.get("childInfo").toString())) {
	    				commonService.insertQuery("sch_sb_sbscrb.updateChildInfoByMberId", commonMap.getMap());
			    	 }
		    		
		    		
		    		//회원정보 수정
	//	    		commonService.updateQuery("sch_sb_sbscrb.updateMberInfo", commonMap.getMap());
		    		
		    		//회원구분 수정
		    		commonService.updateQuery("sch_sb_sbscrb.updateMberTyInfo", commonMap.getMap());
		    		
		    		/** 사용자관리 이력등록 시작*/
		    		 
		    		//이력정보 설정
					commonMap.put("histUsid", userInfo.get("mberId"));
					commonMap.put("histUsnm", userInfo.get("mberNm"));
					commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
					commonMap.put("histTy", "U");
					commonMap.put("conectIp", commonMap.get("histUsip"));
					
					//회원 접속이력 ip 조회
					//오늘날짜로 조회
					Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
					
					//오늘 접속이력이 없을시 사용자접속통계조회
					if(loginInfo == null){
						loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
					}
					
					if(loginInfo != null){
						String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
						commonMap.put("conectDt", conectDt);
					}
					
					//사용자 관리 이력 등록
					commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
					
					//ajax 결과값 설정
					commonMap.put("resultAt", "Y");
		    		
		    		/** 사용자관리 이력등록 종료*/
	
					//사용자 정보 세션에 다시 담기
					HttpSession session = request.getSession();
					
					//author 넣어주기
					if ( CommonAuth.hasCombineAuth(userInfo) ) { 
						  
						//최상위 기관 소속 정보 설정
						userInfo.put("author", "apple");
					}
					
					Map mberInfo = null;
					
					mberInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", userInfo);
					
					//회원 권한 설정
					List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
	        		if ( authList != null ){
	        			 mberInfo.put("authList", authList);
	        		} 
	    			
	    			//회원그룹세팅
	    			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
	    			if(  grpList != null ){
	    				mberInfo.put("grpList", grpList);
	    			}
	
	    			//홈페이지 관리권한 체크( 관리자 시스템 접근권한은 별개 )
	    			if ( CommonAuth.hasHomeAdminAuth( mberInfo, sysID ) ) {
	    				//관리자 접속 설정
	    				//session.setAttribute(session.getId()+"_SSmberInfo_apple_sch", mberInfo);
	    				session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
	    			}
	    			mberInfo.put("joinInfo", "Y");
	    			//세션에 사용자정보 세팅
	    			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
	    			SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
	    			
				}
			}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateSbscrbInfo");
		}
    	
    	PrintWriter out = null;
    	
		try {
			  response.setCharacterEncoding("utf-8");
			  Gson gson = new Gson();
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "updateSbscrbInfo");
		} finally { 
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}	
    	return;
    }
    
    /**
     * 자녀정보수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void updateChldrnInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} else {
    			commonMap.put("insertChMberAt", commonMap.get("stdnprntSn")); 
    			
    			commonMap.put("sysId", sysID);
    			commonMap.put("mberId", userInfo.get("mberId"));
    			// 현재 년도 입력
    			commonMap.put("srchClasYear",CommonUtil.getYear());
    			
    			Map stdnHmpgInfo = commonService.selectMap("sch_cl_clas.selectStdnHmpgInfo", commonMap.getMap());
    			if(stdnHmpgInfo !=null){
    				String clasMberSn = AddonUtil.nvlEmpty(stdnHmpgInfo.get("clasMberSn")+"");
        			if(!clasMberSn.equals("")){
        				commonMap.put("clasMberSn",clasMberSn ); 
        				commonService.deleteQuery("sch_sb_sbscrb.deleteClasMberDel", commonMap.getMap());
        			}
    			}
    			Map ClassInfoMap = new HashMap<>();
    			Map ClasHmpgInfo = new HashMap<>();
    			String userSrchGradeCode = "";
    			String userClasHmpgNm = "";
    			String  srchClasYear = CommonUtil.getYear();
    			String date = CommonUtil.getDate();
    			userSrchGradeCode = (String) commonMap.get("chldrnGrade");
	    		userClasHmpgNm = (String) commonMap.get("chldrnClas");
	    		
	    		userInfo.put("srchClasYear", srchClasYear);
	    		userInfo.put("srchGradeCode", userSrchGradeCode);
	    		userInfo.put("clasHmpgNm", userClasHmpgNm);
    		   
    		    Map MyClassCheck = commonService.selectMap("sch_cl_clas.selectMyClassInfo", userInfo);
    			/*기존 정보로 가입된 학급홈페이지 체크*/
    			if(MyClassCheck == null){
    				
	    		   //자녀 학년
	    		   ClassInfoMap.put("srchGradeCode", userSrchGradeCode);
	    		   //자녀 학급
	    		   ClassInfoMap.put("clasHmpgNm", userClasHmpgNm);
	    		   //시스템ID
	    		   ClassInfoMap.put("sysId", sysID);
	    		   //현재년도
	    		   ClassInfoMap.put("srchClasYear", srchClasYear);
    				
	    		   /*학급정보*/
	    		   ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", ClassInfoMap);
	    		   
	    		   if(ClasHmpgInfo != null){
	    				
	    				//승인자 정보 입력 )
	    				commonMap.put("clasConfmUsid", "");
	    				commonMap.put("clasConfmUsnm", "");
	    				commonMap.put("clasConfmUsip", "");
	    				commonMap.put("clasMberId", userInfo.get("mberId"));
	    				//승인날짜 입력 (입력 날짜 )
	    				
	    				commonMap.put("clasConfmDt", date);
	    				commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
	    				commonMap.put("clasConfmAt", "N");
	    				commonMap.put("clasAuthorTy", "");
	    				
	    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
	    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
	    				if(ChMberInfo == null){
	    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
	    				}
	    			}
    				
    			}
    			
    			//자녀정보 수정
    			ret += commonService.updateQuery("sch_sb_sbscrb.updateChldrnInfo", commonMap.getMap());
    			
    			//ajax 결과값 설정
    			if ( ret != 1) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChldrnInfo");
		}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "updateChldrnInfo");
    	} finally { 
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}	
    	return;
    }
    
    /**
     * 소속 홈페이지 선택 탈퇴
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void deleteMberSysInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
       	// 시스템아이디입력 -> 선택된 홈페이지의 회원정보를 삭제하기 위해서 주석처리함
    	//commonMap.put("sysId",sysID);
    	
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} else {
    			
    			// 시스템 아이디 체크
    			if ( commonMap.get("sysId") == null ) {
    				  CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        			  return;
        			  
    			} else {
    				
    				 String sessionMberId = (String) userInfo.get("mberId"); 
    				 if ( !sessionMberId.equals( commonMap.get("mberId") ) ) {
    					  CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    					  return;
    		    		  
    				 } else {
    					 
	    				/** 소속 홈페이지 조회*/
	    				List usrSysList = commonService.selectList("sch_sb_sbscrb.selectMberSysList", userInfo);
	    				if ( usrSysList.size() > 0 ) {
	    					
    					 /** 소속 회원 탈퇴 시작 */
			    	
    					 //동아리 회원 탈퇴
	    				 ret+=commonService.deleteQuery("sch_sb_sbscrb.deleteClubMberInfo", commonMap.getMap());
    					
    					 //자녀정보 전체삭제(학부모기준)
    					 ret+=commonService.deleteQuery("sch_sb_sbscrb.deleteAllChldrnInfo", commonMap.getMap());

						//자녀인적사항 삭제, 기존로직을 건드리지 않기 위해 새로운 맵 사용
						CommonMap tmpMap = new CommonMap();
						Map tmpMberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
						tmpMap.put("mberId", Objects.toString(tmpMberInfo.get("mberId"),""));
						tmpMap.put("mberTySeq", Objects.toString(tmpMberInfo.get("mberTySeq"),""));
						commonService.deleteQuery("sch_sb_sbscrb.deleteChildInfo", tmpMap.getMap());
    						
    		    		 //학급홈페이지 회원 탈퇴
    		    		 ret+=commonService.deleteQuery("sch_sb_sbscrb.deleteClasMberInfo", commonMap.getMap());
    		    		 
    		    		 //그룹회원 탈퇴
    		    		 ret+=commonService.deleteQuery("sch_sb_sbscrb.deleteMberGrpInfo", commonMap.getMap());
    		    		 
    		    		 //사용자권한 회수
    		    		 ret+=commonService.deleteQuery("sch_sb_sbscrb.deleteAuthorMbrInfo", commonMap.getMap()); 	
    		    		 
    		    		 //소속 기관 탈퇴
    		    		 ret+=commonService.deleteQuery("sch_mm_mber.deleteMberTyInfo", commonMap.getMap()); 
    		    		 
    		    		 /** 소속 회원 탈퇴 종료 */
    		    		 
    		    		 /** 사용자 관리 이력 등록 시작 */
    			   		 
    			   		 //접속 회원 정보 설정
    					 commonMap.put("histUsid", userInfo.get("mberId"));
    					 commonMap.put("histUsnm", userInfo.get("mberNm"));
    					 commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
    					 commonMap.put("histTy", "S"); 
    					 commonMap.put("conectIp", commonMap.get("histUsip"));
    						
    						//회원 접속이력 ip 조회
    						//오늘날짜로 조회
    						Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
    						
    						//오늘 접속이력이 없을시 사용자접속통계조회
    						if(loginInfo == null){
    							loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
    						}
    						
    						if(loginInfo != null){
    							String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
    							commonMap.put("conectDt", conectDt);
    						}
    					 
    					 //이력등록
    					 ret+=commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
    					 
    					 /** 사용자 관리 이력 등록 종료 */
    					 
    					 /** 세션에 회원 권한, 그룹 재설정 */ 
						 // 회원 권한 설정
						 List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
						 if (authList != null) {
							userInfo.put("authList", authList);
						 }

						 // 회원 그룹 설정
						 List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
						 if (grpList != null) {
							userInfo.put("grpList", grpList);
						 }
						 
						 //세션에 사용자정보 세팅
						 HttpSession session = request.getSession();
						 
						 // 관리자 체크
						 if ( CommonAuth.hasAppleAuth(userInfo)) {
						 	//session.setAttribute(session.getId()+"_SSmberInfo_apple_sch", userInfo);
						 	session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(userInfo));
						 }
						 
		        		 //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, userInfo);
						 userInfo.put("joinInfo", "Y");
						 SystemSchSessionInfo.setDupMemberId(request,""+userInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(userInfo));
		        		 
						 /** 세션에 회원 권한, 그룹 재설정 종료*/
		        		 
		        		//세션에 잘 담겨있는지 체크
		         		String returnResult = "";
		         		if(sysID.equals(commonMap.get("sysId"))){
		         			returnResult = "/"+sysID+"/lo/login/logout.do";
		         		}else{
		         			returnResult = "/"+sysID+"/sb/sbscrb/selectSbscrbInfo.do";
		         		}
		         		commonMap.put("returnResult", returnResult);
    				 }else {
	    					ret = 0;
	    				}
    				 } 
    			}
    			
    			//ajax 결과값 설정
    			if ( ret == 0) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChldrnInfo");
    	}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "updateChldrnInfo");
    	} finally { 
    		if ( out != null ) {
    			out.flush();
    			out.close();
    		}
    	}	
    	return;
    }
    
    /**
     * 자녀정보삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void deleteChldrnInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} else {
    			commonMap.put("sysId", sysID);
    			commonMap.put("mberId", userInfo.get("mberId"));
    			// 현재 년도 입력
    			commonMap.put("srchClasYear",CommonUtil.getYear());
    			Map stdnHmpgInfo = commonService.selectMap("sch_cl_clas.selectStdnHmpgInfo", commonMap.getMap());
    			if(stdnHmpgInfo != null){
    				String clasMberSn = AddonUtil.nvlEmpty(stdnHmpgInfo.get("clasMberSn")+"");
    				if(!clasMberSn.equals("")){
    					commonMap.put("clasMberSn",clasMberSn ); 
    					commonService.deleteQuery("sch_sb_sbscrb.deleteClasMberDel", commonMap.getMap());
    				}
    			}
    			
    			//자녀정보 삭제
    			ret += commonService.deleteQuery("sch_sb_sbscrb.deleteChldrnInfo", commonMap.getMap());
    			
    			//ajax 결과값 설정
    			if ( ret != 1) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteChldrnInfo");
		}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "deleteChldrnInfo");
    	} finally { 
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}	
    	return;
    }
    
    /**
     * 자녀정보저장
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void insertChldrnInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} else {
    			
    			//자녀정보 등록
    			commonMap.put("sysId", sysID);
    			commonMap.put("creatUsid", userInfo.get("mberId"));
    			commonMap.put("creatUsnm", userInfo.get("mberNm"));
    			commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
    			ret += commonService.insertQuery("sch_sb_sbscrb.insertChldrnInfo", commonMap.getMap());
    			
    			
    			Map ClassInfoMap = new HashMap<>();
    			Map ClasHmpgInfo = new HashMap<>();
    			String userSrchGradeCode = "";
    			String userClasHmpgNm = "";
    			String  srchClasYear = CommonUtil.getYear();
    			String date = CommonUtil.getDate();
    			userSrchGradeCode = (String) commonMap.get("chldrnGrade");
	    		userClasHmpgNm = (String) commonMap.get("chldrnClas");
	    		
	    		userInfo.put("srchClasYear", srchClasYear);
	    		userInfo.put("srchGradeCode", userSrchGradeCode);
	    		userInfo.put("clasHmpgNm", userClasHmpgNm);
    		   
    		    Map MyClassCheck = commonService.selectMap("sch_cl_clas.selectMyClassInfo", userInfo);
    			/*기존 정보로 가입된 학급홈페이지 체크*/
    			if(MyClassCheck == null){
    				
	    		   //자녀 학년
	    		   ClassInfoMap.put("srchGradeCode", userSrchGradeCode);
	    		   //자녀 학급
	    		   ClassInfoMap.put("clasHmpgNm", userClasHmpgNm);
	    		   //시스템ID
	    		   ClassInfoMap.put("sysId", sysID);
	    		   //현재년도
	    		   ClassInfoMap.put("srchClasYear", srchClasYear);
    				
	    		   /*학급정보*/
	    		   ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", ClassInfoMap);
	    		   
	    		   if(ClasHmpgInfo != null){
	    				
	    				//승인자 정보 입력 )
	    				commonMap.put("clasConfmUsid", "");
	    				commonMap.put("clasConfmUsnm", "");
	    				commonMap.put("clasConfmUsip", "");
	    				commonMap.put("clasMberId", userInfo.get("mberId"));
	    				//승인날짜 입력 (입력 날짜 )
	    				
	    				commonMap.put("clasConfmDt", date);
	    				commonMap.put("clasHmpgId", ClasHmpgInfo.get("clasHmpgId"));
	    				commonMap.put("clasConfmAt", "N");
	    				commonMap.put("clasAuthorTy", "");
	    				
	    				//학급홈페이지 가입여부 확인후 학급홈페이지 가입
	    				Map ChMberInfo =  (Map) commonService.selectObject("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
	    				if(ChMberInfo == null){
	    					commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());
	    				}
	    			}
    				
    			}
    			
    			//ajax 결과값 설정
    			if ( ret != 1 ) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectPopupList");
		}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();                                    
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		       
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "deleteChldrnInfo");
    	} finally { 
    		if ( out != null ) {
    	             out.flush();
	    		     out.close();
	    		}
    	}	
    	return;
    }
    
    /**
     * 회원탈퇴
     *      
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void secsnMberInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		
    		 //사용자 정보 세션 체크
			 Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			 
			 if ( userInfo == null ) {
				  CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				  return;
				 
			 } else {
				 
				 //사용자 아이디 체크
				 String mberId = "";
				 
				 if ( commonMap.get("mberId") == null ) {
					  CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					  return;
		    		  
				 } else {
					  mberId = (String) commonMap.get("mberId");
				 }
				 
				 //아이디 보안 체크 
				 String sessionMberId = (String) userInfo.get("mberId"); 
				 if ( !sessionMberId.equals( mberId ) ) {
					  CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					  return;
		    		  
				 } else {
					 
					 /** 회원 탈퇴 시작*/
					 
					 //시스템 아이디 설정
					 commonMap.put("sysId", sysID);
		    		
					 //동아리 회원 탈퇴
					 commonService.deleteQuery("sch_sb_sbscrb.deleteClubMberInfo", commonMap.getMap());
					 
					 //자녀정보 전체삭제(학부모기준)
					 commonService.deleteQuery("sch_sb_sbscrb.deleteAllChldrnInfo", commonMap.getMap());
					 
		    		 //학급홈페이지 회원 탈퇴
		    		 commonService.deleteQuery("sch_sb_sbscrb.deleteClasMberInfo", commonMap.getMap());
		    		 
		    		 //그룹회원 탈퇴
		    		 commonService.deleteQuery("sch_sb_sbscrb.deleteMberGrpInfo", commonMap.getMap());
		    		 
		    		 //사용자권한 회수
		    		 commonService.deleteQuery("sch_sb_sbscrb.deleteAuthorMbrInfo", commonMap.getMap()); 	
		    		 
		    		 //소속 기관 탈퇴
		    		 commonService.deleteQuery("sch_mm_mber.deleteMberTyInfo", commonMap.getMap()); 
		    		 
		    		 /** 회원 탈퇴 종료*/
		    		 
		    		 /** 사용자 관리 이력 등록 시작 */
			   		 
			   		 //접속 회원 정보 설정
					 commonMap.put("histUsid", userInfo.get("mberId"));
					 commonMap.put("histUsnm", userInfo.get("mberNm"));
					 commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
					 commonMap.put("histTy", "S"); 
					 
					 //이력등록
					 commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
					 
					 /** 사용자 관리 이력 등록 종료 */
					 
					 //세션종료
		    		 HttpSession session = request.getSession();
		    		 session.invalidate();
		    		 
		    		 //ajax결과값 설정
		    		 commonMap.put("resultAt", "Y");
					 
				 }
				 
			 }
			 
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "secsnMberInfo");
		}
    	
    	PrintWriter out = null;
    	
		try {
			  response.setCharacterEncoding("utf-8");
			  Gson gson = new Gson();
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "secsnMberInfo");
		} finally { 
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}	
    	return;
    }
    
    /**
     * 소속기관 선택 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectSbscrbInstt(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	//페이징 목록 설정
    	if( commonMap.get("pageIndex") == null){
    		commonMap.put("pageIndex", 10);
		}
    	
    	try {
    		
    		//소속기관 리스트 조회
    		Map insttListPaging = commonService.selectPageList("sch_im_instt.selectInsttList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
			model.addAttribute("insttListPaging", insttListPaging);
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSbscrbInstt");
		}
    	
		model.addAttribute("insttMap",commonMap.getMap());
    	model.addAttribute("sys_id", sysID);
        return "nfu/sch/co/sb/sbscrbInstt";
    }
    
    /**
     * 개인정보 동의 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String indvdlinfoAgerPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramap, ModelMap model) {
    	//사용자 정보 호출
        Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        if ( mberInfo != null ) {
        		 
     		 model.addAttribute("mberInfo", mberInfo);
     		 model.addAttribute("sbMap", paramap.getMap());
     		 model.addAttribute("content", "nfu/sch/co/sb/indvdlinfoAgre.jsp");
        		
        } else {
        	return CommonUtil.alertException(response, "로그인을 해주세요.");
        }
    		
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 개인정보 재동의 여부 등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void insertAgreAt(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		
    		 //사용자 정보 세션 체크
			 Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			 
			 if ( userInfo == null ) {
				 
				  //ajax결과값 설정
	    		  commonMap.put("resultAt", "N");
				 
			 } else {
				 
				 //사용자 아이디 체크
				 String mberId = "";
				 
				 if ( commonMap.get("mberId") == null ) {
					  
					  //ajax결과값 설정
		    		  commonMap.put("resultAt", "N");
		    		  
				 } else {
					 
					  mberId = (String) commonMap.get("mberId");
				 }
				 
				 //아이디 일치 여부 체크 
				 String sessionMberId = (String) userInfo.get("mberId"); 
				 if ( !sessionMberId.equals( mberId ) ) {
					  
					  //ajax결과값 설정
		    		  commonMap.put("resultAt", "N");
		    		  
				 } else {
					 
					 /**개인정보 재동의 이력 등록*/
					 commonMap.put("agreAt", "Y");
					 commonMap.putAll(userInfo);
		     		 commonMap.put("histUsid", userInfo.get("mberId"));
		     		 commonMap.put("histUsnm", userInfo.get("mberNm"));
		     		 commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
		     		 commonMap.put("histTy", "U");
		     		 commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
					 /**개인정보 재동의 이력 등록 종료*/
		    		 
		     		//ajax결과값 설정
		    		commonMap.put("resultAt", "Y");
				 }
			 }
			 
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertAgreAt");
		}
    	
    	PrintWriter out = null;
    	
		try {
			
			  response.setCharacterEncoding("utf-8");
			  Gson gson = new Gson();
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "insertAgreAt");
		} finally { 
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}	
    	return;
    }
    
    /**
     * 타기관 가입신청 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertMberTyPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramap, ModelMap model) {
    	try {
    		
    		//사용자 정보 호출
    		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( mberInfo != null ) {
    			 model.addAttribute("mberInfo", mberInfo);
    			
    			//공통코드 조회 : 사용자구분
    			paramap.put("cmmnCode", "memberType");
    			List mberTyList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", paramap.getMap() );
    			model.addAttribute("mberTyList", mberTyList);
    			
    		} else {
    			return CommonUtil.alertException(response, "로그인을 해주세요.");
    		}
    		
    		//시스템 정보 호출
    		paramap.put("sysId", sysID);
    		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", paramap.getMap() );
    		if ( sysInfo != null ) {
    			 model.addAttribute("sysInfo", sysInfo);
    			 
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertMberTyPage");
		}
    	
    	model.addAttribute("sbMap", paramap.getMap());
		model.addAttribute("content", "nfu/sch/co/sb/sbscrbOthinst.jsp");
    	
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 타기관 회원가입
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void insertMberTy(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		
    		 //사용자 정보 세션 체크
			 Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			 
			 if ( userInfo == null ) {
				  
				  //ajax결과값 설정
	    		  commonMap.put("resultAt", "N");
				 
			 } else {
				 
				 //사용자 아이디 체크
				 String mberId = "";
				 
				 if ( commonMap.get("mberId") == null ) {
					  
					  //ajax결과값 설정
		    		  commonMap.put("resultAt", "N");
		    		  
				 } else {
					  mberId = (String) commonMap.get("mberId");
				 }
				 
				 //아이디 일치 여부 체크 
				 String sessionMberId = (String) userInfo.get("mberId"); 
				 if ( !sessionMberId.equals( mberId ) ) {
					  
					  //ajax결과값 설정
		    		  commonMap.put("resultAt", "N");
		    		  
				 } else {
					 
					 /** 타기관 회원 가입*/
					 int ret = 0;
					 
					 //시스템 아이디 설정
					 commonMap.put("sysId", sysID);
					 
					 //승인여부 설정 ( 관리자 별도 승인 필요 )
					 commonMap.put("confmYn", "N");
					 
					//직급 : 직접입력 체크
			    	if ( commonMap.get("clsf") != null && commonMap.get("clsf").equals("etc") ) {
			    	 	 commonMap.put("clsf", commonMap.get("etcClsf"));
			    	}
			    		
			    	//직급 : 직접입력 체크
			    	if ( commonMap.get("dept") != null && commonMap.get("dept").equals("etc") ) {
			    		 commonMap.put("dept", commonMap.get("etcDept"));
			    	}
			    		
		    		 //회원구분 추가
		    		 ret += commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
		    		 /** 타기관 회원 가입 종료*/
		    		 
		    		/**학부모 자녀 관리 */
		     		if ( commonMap.get("chldrnCnt") != null && !commonMap.get("chldrnCnt").equals("N") ) {
		     			
		     			 HashMap insertMap = new HashMap();
		 				
		 				 //최초 생성자 정보 입력
		 				 insertMap.put("mberId", ""+commonMap.get("mberId"));
		 				 insertMap.put("creatUsid", ""+commonMap.get("mberId"));
		 				 insertMap.put("creatUsnm", ""+commonMap.get("mberNm"));
		 				 insertMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
		 				 insertMap.put("sysId", sysID);
		 				 
		 		    	 String chldrnCnt[] = commonMap.get("chldrnCnt").toString().split(":");
		 		    	 for ( int ch = 0 ; ch < chldrnCnt.length ; ch++ ) {
		 		    		   //자녀 학년
		 		    		   insertMap.put("chldrnGrade", commonMap.get("chldrnGrade/"+chldrnCnt[ch]));
		 		    		   //자녀 학급
		 		    		   insertMap.put("chldrnClas", commonMap.get("chldrnClas/"+chldrnCnt[ch]));
		 		    		   //자녀 명
		 		    		   insertMap.put("chldrnNm", commonMap.get("chldrnNm/"+chldrnCnt[ch]));
		 		    		   //자녀 ID
				    		   insertMap.put("stdnprntChldrnId", commonMap.get("stdnprntChldrnId/"+chldrnCnt[ch]));
		 		    		   //학부모 자녀관리 등록
		 		    		   ret += commonService.insertQuery("sch_sb_sbscrb.insertChldrnInfo", insertMap);
		 		    	 } 
		     				 
		     		}
		     		/**학부모 자녀 관리 종료 */
		    		 
		    		 /** 이력등록 시작 */
		    		 commonMap.put("mbtlnum", userInfo.get("mbtlnum"));
		    		 commonMap.put("email", userInfo.get("email"));
		     		 commonMap.put("histUsid", userInfo.get("mberId"));
		     		 commonMap.put("histUsnm", userInfo.get("mberNm"));
		     		 commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
		     		 commonMap.put("histTy", "I");
		     		 commonMap.put("agreAt", "Y");
		     		 
		     		 //사용자 관리 이력 등록
		 			 ret += commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
		 			 
		 			 //개인정보 제공 동의 이력 등록
		 			 ret += commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
		     		 /** 이력등록 종료 */
		     		 
		     		 //세션종료
		     		 HttpSession session = request.getSession();
		         	 session.invalidate(); 
		         	 
		         	//ajax결과값 설정
		         	if ( ret < 3 ) {
		         		 commonMap.put("resultAt", "N");
		         		 
		         	} else {
		         		 commonMap.put("resultAt", "Y");
		         	}
		         	
				 }
			 }
			 
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertMberTy");
		}
    	
    	PrintWriter out = null;
    	
		try {
			  response.setCharacterEncoding("utf-8");
			  Gson gson = new Gson();
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "insertMberTy");
		} finally { 
			if ( out != null ) {
		         out.flush();
		         out.close();
			}
		}	
    	return;
    }
    
    /**
     * 직급/학년 리스트 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectClsfList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		  //공통코드 체크
    			  
/*    			  //공통코드 조회 
    			  List clsfList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap() );
    			  if ( clsfList.size() >0 ) {
    				  
    				  //공통 코드 파악
        			  String cmmnCode = (String) commonMap.get("cmmnCode");
        			  
        			  //학년 코드 조회 여부 파악
        			  if ( cmmnCode.equals("clasGradeCode") ) {
        				  	
        				  	//기관 등급 체크
        				  	if ( commonMap.get("insttGrad") == null ) {
        				  			CommonUtil.alertException(response, "유효하지 않은 요청입니다");
        				  			return;
        				  			
        				  	} else {
        				  		
        				  		//기관 등급 파악 
        				  		String insttGrad = (String) commonMap.get("insttGrad");
        				  		
        				  		//중,고등학교
        				  		if ( insttGrad.equals("mskul") || insttGrad.equals("hgschl") ) {
        				  			 List newGradeList = new ArrayList();
        				  			 newGradeList.add(clsfList.get(1)); //1학년
        				  			 newGradeList.add(clsfList.get(2)); //2학년
        				  			 newGradeList.add(clsfList.get(3)); //3학년
        				  			 newGradeList.add(clsfList.get(7)); //특수학급
        				  			 
        				  			 commonMap.put("clsfList", newGradeList);
        	        				 commonMap.put("resultAt", "Y");
        				  				
        	        			//초등학교  : 유치원, 특수학급 1 ~ 6학년
        				  		} else {
        				  			commonMap.put("clsfList", clsfList);
        				  			commonMap.put("resultAt", "Y");
        				  			
        				  		}
        				  		
        				  	}
        				  
        			  } else {
        				  commonMap.put("clsfList", clsfList);
        				  commonMap.put("resultAt", "Y");
        			  }
    					  
    			   } else {
    				  commonMap.put("resultAt", "N");	  
    			   }*/
    			  
    			commonMap.put("sysId", sysID);
    			//학년 조회
	 			List clsfList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap() );
	 			if ( clsfList.size() >0 ) {
	 				commonMap.put("clsfList", clsfList);
  				    commonMap.put("resultAt", "Y");
	 			}else{
	 				commonMap.put("resultAt", "N");	
	 			}
	 			
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectClsfList");
		}
    	if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("localhost") > -1  
	        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
	        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1 	){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
    	PrintWriter out = null;
    	
		try {
			
			  response.setCharacterEncoding("utf-8");
			  Gson gson = new Gson();
			  out = response.getWriter();
			  String result = gson.toJson(commonMap.getMap()); 
			  out.print(result);
			  
		} catch (IOException e) { 
			CommonLog.debug(e, this.getClass(), "selectClsfList");
		} finally { 
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}	
    	return;
    }
    
    /**
     * 학급리스트 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void selectSysClasList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {	
    			//검색 학년 코드 체크
    			if ( commonMap.get("srchGradeCode") == null ) {
    				 commonMap.put("resultAt", "N");
    				 
    			} else {
    				
    				//학급리스트 조회
        			commonMap.put("sysId", sysID);
        			List clasList = commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap() );
        			if ( clasList != null ) {
        				 
        				 //학급 개수가 적은 경우, 학급 추가
        				 if ( clasList.size() < 15 ) {
        					 	Map clasMap = new HashMap();
        					 	
        					 	//학급코드 조합
        					 	String clasCode = "default"+"_"+(String) commonMap.get("srchGradeCode") + "_";
        					 	for ( int cl = clasList.size()+1 ; cl <= 15 ; cl++ ) {
        					 		  clasMap.put("clasCode", clasCode+cl);
            					 	  clasMap.put("clasNm", cl);
            					 	  clasList.add(clasMap);
            					 	  clasMap = new HashMap();  
            					 	
        					 	}
        					 	//학급리스트 설정
        					    commonMap.put("clasList", clasList);
        					 	
        				 } else {
        					 //학급리스트 설정
        					 commonMap.put("clasList", clasList);
        					 
        				 }
        				 //결과값 설정
        				 commonMap.put("resultAt", "Y");
        				
        			} else {
        				//결과값 설정
        				commonMap.put("resultAt", "N");	  
        			}
    				
    			}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSysClasList");
		}
    	
    	PrintWriter out = null;
    	
    	try {
    		
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "selectSysClasList");
    	} finally { 
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}	
    	return;
    }
    
    /**
     * 본인인증 등록페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertSbscrbPinPage(HttpServletRequest request, String sysID, ModelMap model, CommonMap paramap)  {
    	model.addAttribute("content", "nfu/sch/co/sb/sbscrbInsertPin.jsp");
    	model.addAttribute("sys_id", sysID);
    	model.addAttribute("retMap", paramap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
     * 본인인증 등록 및 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String insertSbscrbPin(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {
    	HttpSession session = request.getSession();
    	String result = "";
    	Map mberInfo = null;
       	// 시스템아이디입력
    	paramMap.put("sysId",sysID);
    	
    	try {
    		
    		if(paramMap.get("checkStr")==null || paramMap.get("checkStr").equals("")){
    			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    			return null;
    		} else {
    			
    			//본인인증 여부 업데이트
    			paramMap.put("mberId", CommonUtil.decryptAes(""+paramMap.get("checkStr")));
    			//현재 본인인증 여부 쿼리가 없음 점검 예정 2018.07.17
    			commonService.updateQuery("sch_sb_sbscrb.insertSbscrbPin", paramMap.getMap());
    			
    			//사용자 정보 조회
    			mberInfo = commonService.selectMap("sch_sb_sbscrb.selectMberInfoByMberId", paramMap.getMap());
    			
    			if(mberInfo != null){
    				
	    			//가입 승인 여부 확인
			    	String confmYn = mberInfo.get("confmYn").toString();
					if(confmYn.equals("N")){ //가입 승인 대기 
						result = "W";
					}
	    			
	    			if(confmYn.equals("Y")){ //가입 승인 
	    				result ="Y";
	    				
	        			//회원권한세팅
	        			List authList = commonService.selectList("sch_lo_login.selectAllAuthList", paramMap.getMap());
	        			if ( authList != null ){
	        				mberInfo.put("authList", authList);
	        			}
	        			
	        			//회원그룹세팅
	        			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", paramMap.getMap());
	        			if(  grpList != null ){
	        				mberInfo.put("grpList", grpList);
	        			}
	        			
	        			//세션에 사용자정보 세팅
	        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
	        			SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
	        			
	        			//홈페이지 관리권한 있을경우 관리자 회원정보 세팅( 관리자 시스템 접근권한은 별개 )
	        			if(CommonAuth.hasHomeAdminAuth(mberInfo, sysID)){
	        				//session.setAttribute(session.getId()+"_SSmberInfo_apple_sch", mberInfo);
	        				session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
	        			}
	        			//login jsp 에 보내줄 사용자 정보 세팅
	        			paramMap.put("mberId", mberInfo.get("mberId"));
	        			
	        			/**사용자 접근 통계 입력*/
	        			
	        			//공용IP7
	        			String cmnuseIp = CommonUtil.getPublicIpByUser(request);
	        			paramMap.put("cmnuseIp", cmnuseIp);
	        			
	        			GetAccesAddrsInfo acces = new GetAccesAddrsInfo(); 
	        			//MAC주소가져오기
	        			String macAdrs = acces.getMacAddrs();
	        			paramMap.put("macAdrs",macAdrs);
	        		
	        			//개인 IP 가져오기
	        			String pvtesblIp = acces.getPvtesblIp();
	        			paramMap.put("pvtesblIp",pvtesblIp);
	        			
	        			//URL 가져오기
	        			String conectUrl = request.getRequestURL().toString();
	        			paramMap.put("conectUrl",conectUrl);
	        			paramMap.put("conect_ty", "ID/PW");
	        			paramMap.putAll(mberInfo);
	        			
	        			//세션 아이디
	        			paramMap.put("sessionId", session.getId());
	        			
	        			//접속 정보 등록
	        			commonService.insertQuery("sch_st_mberacces.insertMberAccesInfo", paramMap.getMap());
	        			
	        			//결고,ㅏ
	        			request.setAttribute("result", result);
	        			
	    			} else {
	    				request.setAttribute("result", "N");
	    			}
        			
    			}
    			
    			model.addAttribute("content", "nfu/sch/co/sb/insertSbscrbPin.jsp");
    		}
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectPopupList");
		}
    	
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public List selectAutoClassViewList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	List result=null;
    	try {
    		// 현재 년도 입력
			commonMap.put("srchClasYear",CommonUtil.getYear());
			commonMap.put("sysId", sysId);
			commonMap.put("clasTy", "school");
			
			commonMap.put("srchGradeCode", commonMap.get("clsf"));
			if(!AddonUtil.nvlEmpty(commonMap.get("chldrnCnt")+"").equals("")){
				commonMap.put("srchGradeCode", commonMap.get("chldrnCnt"));
			}
			//반 조회
			result = (List)commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap() );
			// 학급홈페이지리스트(학급자동조회시사용) 획득
//			result = (List)commonService.selectList("sch_cl_clas.selectClassList", commonMap.getMap());
			
			if(request.getHeader("referer")!=null){
		    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("localhost") > -1  
		        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
		        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1 	){
		        	response.setHeader("Access-Control-Allow-Origin", "*");
		        } 
	    	}
		} catch (IOException | SQLException e) {
			CommonLog.debug(e, this.getClass(), "selectAutoClassViewList");
		}
    	return result;
    }
    
    public void selectDplctCheckInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int result= 0;
    	String resultAt ="N";
    	PrintWriter out = null;
    	try {
    		commonMap.put("sysId", sysId);
    		// 학급홈페이지리스트(학급자동조회시사용) 획득
    		result = (int) commonService.selectObject("sch_sb_sbscrb.selectDplctCheckInfo", commonMap.getMap());
    		if(result == 0){
    			resultAt = "Y";
    		}
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		out.print(resultAt);
    		
    	} catch (IOException |SQLException e) {
    		CommonLog.debug(e, this.getClass(), "selectDplctCheckInfo");
    	}
    }
    
    public void insertAddChldrn(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	PrintWriter out = null;
    	
    	String ChldrnClsf = "";
    	String ChldrnDept = "";
    	String result ="";
		
    	try {
    		//사용자 정보 조회
    		Map mberInfo = commonService.selectMap("sch_sb_sbscrb.selectMberInfo", commonMap.getMap());
    		commonMap.put("sysId", sysId);
    		// 학급홈페이지리스트(학급자동조회시사용) 획득
    		String ChldrnaddCnt = (String) commonMap.get("ChldrnaddCnt");
    		result += "<div class=\"portal_forms_line\">\n";
    		/*if(ChldrnaddCnt.equals("1")){
    			result += "<div class=\"portal_forms_line\">\n";
    			//result +="<span data-sn='"+ChldrnaddCnt+"' class='common_display_inline_block common_mt_px_30'>";
    		}else{
    			result += "<div class=\"portal_forms_line\">\n";
    			//result +="<span data-sn='"+ChldrnaddCnt+"' class='common_display_inline_block common_mt_px_5'>";
    		}*/
			//직급코드 조회 : 공통코드
/*			commonMap.put("cmmnCode", "clasGradeCode");
			Map<String, String> ChldrnClsfInfo = new HashMap<>();
			 //학년 코드 조회
			 List ChldrnClsfList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
			
			ChldrnClsf += "<select id='chldrnGrade"+ChldrnaddCnt+"' name='chldrnGrade/"+ChldrnaddCnt+"' id='chldrnGrade"+ChldrnaddCnt+"' title='직급/학년' style='width:100px;' onChange=\"javascript:addChldrnClasList('"+ChldrnaddCnt+"');\">";
			ChldrnClsf += "<option value='' title ='선택'>선택</option>";
			// for 문 돌려서 html 태그 그린후 append
			for(int i=0; i<ChldrnClsfList.size(); i++){
				ChldrnClsfInfo = (Map<String, String>) ChldrnClsfList.get(i);
				ChldrnClsf += "<option value='"+ChldrnClsfInfo.get("cmmnDetailCode")+"' title ='"+ChldrnClsfInfo.get("cmmnDetailCodeNm")+"'>"+ChldrnClsfInfo.get("cmmnDetailCodeNm")+"</option>";
			}
			ChldrnClsf += "</select>&nbsp;";

			
			
			//학급정보 조회
			commonMap.put("cmmnCode","mberDept");
			Map<String, String> ChldrnDeptInfo = new HashMap<>();
			List ChldrnDeptList = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
			
			ChldrnDept += "<select id='chldrnClas"+ChldrnaddCnt+"' name='chldrnClas/"+ChldrnaddCnt+"' title='반/부서' style='width:100px;'>";
			ChldrnDept += "<option value='' title ='선택'>선택</option>";
			ChldrnDept += "</select>";
				
    		
			result += ChldrnClsf;
			result += ChldrnDept;
			result += " 이름 &nbsp;<input type='text' size='15' class='frm_input ac' id='chldrnNm"+ChldrnaddCnt+"' name='chldrnNm/"+ChldrnaddCnt+"' value='' title='이름' placeholder='예시)김XX'>";
			if(mberInfo !=null){
				result += " <a href='javascript:' id='insertChldBtn"+ChldrnaddCnt+"' class='btn_S btn_blue insertChldBtn common_display_none' data-id='"+ChldrnaddCnt+"'>저장</a>";
			}
			result += " <a href='javascript:' id='addChldInfoCheckBtn"+ChldrnaddCnt+"' class='btn_S btn_green addChldInfoCheckBtn' data-id='"+ChldrnaddCnt+"'>자녀정보 확인</a>";
			result += " <a href='javascript:' class='btn_S btn_red addChldDelBtn' data-id='"+ChldrnaddCnt+"'>삭제</a>";
			result += "</span>";*/
    		
    		String[] clsfNumArr = null;
    		String clsfNum = "";
			//학년 조회
			List ChldrnClsfList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap() );
			Map<String, String> ChldrnClsfInfo = new HashMap<>();
			//학급정보가 있을경우
			if(ChldrnClsfList.size() >0){
				ChldrnClsf += "<select id='chldrnGrade"+ChldrnaddCnt+"' name='chldrnGrade/"+ChldrnaddCnt+"' id='chldrnGrade"+ChldrnaddCnt+"' title='자녀"+ChldrnaddCnt+" 학년' class='portal_form_sel w_01' onChange=\"javascript:addChldrnClasList('"+ChldrnaddCnt+"');\">\n";
				ChldrnClsf += "<option value='' title ='선택'>선택</option>\n";
				// for 문 돌려서 html 태그 그린후 append
				for(int i=0; i<ChldrnClsfList.size(); i++){
					ChldrnClsfInfo = (Map<String, String>) ChldrnClsfList.get(i);
					if(ChldrnClsfInfo.get("clasGradeCode").contains("c")){
						clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("c", ",");
						if(clsfNum.contains("00")){
							clsfNum = clsfNum.replace("00", "유치원");
						}else if(clsfNum.contains("07")){
							clsfNum = clsfNum.replace("07", "특수학급");
						}else if(clsfNum.contains("08")){
							String clasGroupClass= ChldrnClsfInfo.get("clasGroupClass");
							clsfNum = clsfNum.replace("08", "");
							clsfNum = clsfNum.replace("0", "");
							clsfNum = clasGroupClass+" - "+ clsfNum + "학년" ;
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("201") > -1){
							clsfNum = "유치원";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("202") > -1){
							clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("202c", "초등학교-")+"학년";
							clsfNum = clsfNum.replace("0","");
							clsfNum = clsfNum.replace("c", ",");
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("203") > -1){
							clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("203c", "중학교-")+"학년";
							clsfNum = clsfNum.replace("0","");
							clsfNum = clsfNum.replace("c", ",");
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("204") > -1){
							clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("204c", "고등학교-")+"학년";
							clsfNum = clsfNum.replace("0","");
							clsfNum = clsfNum.replace("c", ",");
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("205") > -1){
							clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("205c", "전공과 -")+"학년";
							clsfNum = clsfNum.replace("0","");
							clsfNum = clsfNum.replace("c", ",");
						}else{
							clsfNum = clsfNum.replace("0", "")+"학년";
						}
					}else{
						if(ChldrnClsfInfo.get("clasGradeCode").indexOf("00") > -1){
							clsfNum = "유치원";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("201") > -1){
							clsfNum = "유치원";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("202") > -1){
							clsfNum = "초등학교";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("203") > -1){
							clsfNum = "중학교";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("204") > -1){
							clsfNum = "고등학교";
						}else if(ChldrnClsfInfo.get("clasGradeCode").indexOf("205") > -1){
							clsfNum = "전공과 ";
						}else{
							clsfNum = ChldrnClsfInfo.get("clasGradeCode").replace("0", "")+"학년";
						}
					}
					
					ChldrnClsf += "<option value='"+ChldrnClsfInfo.get("clasGradeCode")+"' title ='"+clsfNum+"'>"+  clsfNum+"</option>\n";
				}
				ChldrnClsf += "</select>\n";
			}
			
			//반 조회
			ChldrnDept += "<select id='chldrnClas"+ChldrnaddCnt+"' name='chldrnClas/"+ChldrnaddCnt+"' title='자녀"+ChldrnaddCnt+" 반' class='portal_form_sel w_02'>\n";
			ChldrnDept += "<option value='' title ='선택'>선택</option>\n";
			ChldrnDept += "</select>\n";
				
			result += ChldrnClsf;
			result += ChldrnDept;
			result += "<span class=\"input_01\">\n";
			result += "<label for=\"child_nm\">성명</label>\n";
			result += "<input type='text' size='15' class='portal_form_input w_02' id='chldrnNm"+ChldrnaddCnt+"' name='chldrnNm/"+ChldrnaddCnt+"' value='' title='자녀"+ChldrnaddCnt+" 성명' placeholder='예시)김XX'>\n";
			result += "</span>\n";
			result += "<span class=\"form_btns\">\n";
			if(mberInfo !=null){
				result += " <a href='javascript:' id='insertChldBtn"+ChldrnaddCnt+"' class='portal_btn2 portal_grn insertChldBtn common_display_none' data-id='"+ChldrnaddCnt+"'>저장</a>\n";
			}
			result += " <a href='javascript:' id='addChldInfoCheckBtn"+ChldrnaddCnt+"' class='portal_btn2 portal_blue addChldInfoCheckBtn' data-id='"+ChldrnaddCnt+"'>자녀정보 확인</a>\n";
			result += " <a href='javascript:' class='portal_btn2 portal_red addChldDelBtn' data-id='"+ChldrnaddCnt+"'>삭제</a>\n";
			result += "</span>\n";
			result += "</div>\n";
			
			result += "<input type='hidden' name='stdnprntChldrnId/"+ChldrnaddCnt+"' id='stdnprntChldrnId"+ChldrnaddCnt+"'>";
			result += "<input type='hidden' id='chldInfoCheck"+ChldrnaddCnt+"' value='N' >";
			response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		out.print(result);
    		
    	} catch (IOException | SQLException e) {
    		CommonLog.debug(e, this.getClass(), "insertAddChldrn");
    	}
    }
    
    
	public void selectAddChldInfoCheck(String sysId,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {
		Map resultMap = new HashMap();
		Map ClasHmpgInfo = new HashMap<>();
		try {
			//시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if (commonMap.get("sysId") != null) {
				sysId = (String)commonMap.get("sysId");
			} else {
				sysId = "";
			}
			
			String  srchClasYear = CommonUtil.getYear();
			commonMap.put("srchClasYear", srchClasYear);
			/*학급정보*/
			ClasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClassInfo", commonMap.getMap());
			
			
			String srchVal = (String) commonMap.get("chldrnNm");
			//학급홈페이지 회원 리스트 or 학급 회원 리스트  조회
			commonMap.put("srchVal", srchVal);
			//학급정보로 해당 인원 조회
			List chMberList  = commonService.selectList("sch_cv_clashmpg.selectChldrnList", commonMap.getMap());
				if(chMberList.size() == 1){
					resultMap.put("resultAt", "Y");
					resultMap.put("chMberList", chMberList);
				}else if(chMberList.size() > 1){
					resultMap.put("resultAt", "S");
					resultMap.put("chMberList", chMberList);
				}else{
					resultMap.put("resultAt", "N");
				}
			
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectAddChldInfoCheck] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("localhost") > -1  
	        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
	        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1 	){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}
		Gson gson = new Gson();	
    	String json = gson.toJson(resultMap);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectAddChldInfoCheck");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
		
	}
	
	/**
	 * 회원이 작성한 게시글 통합조회 
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public String selectNttListByMber(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		
		try {
			
			//접속 회원 정보 호출
			Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if ( mberInfo == null ) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			}
			else {
				/** 소속 홈페이지 조회*/
				List<Map> usrSysList = commonService.selectList("sch_sb_sbscrb.selectMberSysList", mberInfo);
				if ( usrSysList.size() > 0 ) {
					model.addAttribute("usrSysList", usrSysList);
				} else {
					model.addAttribute("usrSysList", null);
				}
				/** 소속 홈페이지 조회 종료*/
				
				String srchSysId = "";
				if(commonMap.containsKey("srchSysId")) { // paramSysId가 ''일때 확인
					srchSysId = Objects.toString(commonMap.get("srchSysId"),"");
				}
				else{
					srchSysId = sysID;
				}
				model.addAttribute("srchSysId", srchSysId);
				
				boolean sysIdChk = false; //요청한 sysId가 사용자가 가입한 홈페이지가 맞는지 확인
				for(Map tmpMap : usrSysList) {
					if(tmpMap.get("sysId").equals(srchSysId)) {
						sysIdChk = true;
						break;
					}
				}
				
				if(sysIdChk) {
					commonMap.put("sysId", srchSysId);
					commonMap.put("mberId",mberInfo.get("mberId"));
					model.addAttribute("srchMap", commonMap.getMap());
					// 페이지당 출력 게시물 갯수
					int listCo = 10;
					if (commonMap.get("listCo") == null) {
							listCo = 10;
		
					} else {
						listCo = Integer.parseInt(commonMap.get("listCo").toString());
					}
					Map nttListPaging = new HashMap();
					nttListPaging = commonService.selectPageList("sch_sb_sbscrb.selectNttListByMber", commonMap.getMap(), listCo, request);
					model.addAttribute("nttListPaging", nttListPaging);
					
				}
				else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다");
				}
				
			}
	
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttListByMber");
		}
		
		model.addAttribute("content", "nfu/sch/co/sb/sbscrbNttList.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
    /**
     * 즐겨찾기 추가
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public synchronized void insertBookmrkList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;

 		String returnResult = "/"+sysID+"/sb/sbscrb/selectSbscrbInfo.do";
 		commonMap.put("returnResult", returnResult);
 		
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} 
    		else {
    			// 시스템 아이디 체크
    			if ( commonMap.get("sysId") == null ) {
    				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    				return;
    			}
    			else{
    				String sessionMberId = (String) userInfo.get("mberId"); 
    				if ( !sessionMberId.equals( commonMap.get("mberId") ) ) {
    					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    					return;
    		    		
    				} else {
    	    			CommonMap tmpMap = new CommonMap();
    	    			tmpMap.put("mberId", Objects.toString(userInfo.get("mberId"),""));
    	    			tmpMap.put("insttCd", Objects.toString(commonMap.get("insttCode"),""));
	    				Map bookmrkYnMap = commonService.selectMap("sch_sb_sbscrb.selectMberBookmrkYn", tmpMap.getMap());
	    				
	    				String strBookMarkYn = "Y";
	    				
	    				if(bookmrkYnMap == null) {
	    					strBookMarkYn = "Y";
	    				} else {
	    					if(Objects.toString(bookmrkYnMap.get("bookmrkYn"),"").equals("Y")) {
	    						strBookMarkYn = "N";
	    					}
	    					
	    				}
	    				
	    				tmpMap.put("bookMrkYn", strBookMarkYn);
	    				ret += commonService.updateQuery("sch_sb_sbscrb.updateMberBookmrkYn", tmpMap.getMap());
    				 } 
    			}
    			//ajax 결과값 설정
    			if ( ret == 0) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "insertBookmrkList");
    	}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "insertBookmrkList");
    	} finally { 
    		if ( out != null ) {
    			out.flush();
    			out.close();
    		}
    	}	
    	return;
    }
    
    /**
     * 나의 소속 선택(즐겨찾기) 추가
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public synchronized void updateBookmrkList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;

 		String returnResult = "/"+sysID+"/sb/sbscrb/selectSbscrbInfo.do";
 		commonMap.put("returnResult", returnResult);
 		
    	try {
    		
    		//로그인 회원 정보 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		if ( userInfo == null ) {
    			CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    			return;
    			
    		} 
    		else {
    			// 시스템 아이디 체크
    			if ( commonMap.get("sysId") == null ) {
    				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    				return;
    			}
    			else{
    				String sessionMberId = (String) userInfo.get("mberId"); 
    				if ( !sessionMberId.equals( commonMap.get("mberId") ) ) {
    					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    					return;
    					
    				} else {
    					// 기존 선택학교 리셋
    					commonService.updateQuery("sch_sb_sbscrb.updateMberBookmrkReset", commonMap.getMap());
    					
    	    			commonMap.put("mberId", Objects.toString(userInfo.get("mberId"),""));
    	    			commonMap.put("insttCd", Objects.toString(commonMap.get("insttCode"),""));
    	    			commonMap.put("bookMrkYn", "Y");
	    				ret += commonService.updateQuery("sch_sb_sbscrb.updateMberBookmrkYn", commonMap.getMap());
    				 } 
    			}
    			//ajax 결과값 설정
    			if ( ret == 0) {
    				commonMap.put("resultAt", "N");
    			} else {
    				commonMap.put("resultAt", "Y");
    			}
    			
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "insertBookmrkList");
    	}
    	
    	PrintWriter out = null;
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		Gson gson = new Gson();
    		out = response.getWriter();
    		String result = gson.toJson(commonMap.getMap()); 
    		out.print(result);
    		
    	} catch (IOException e) { 
    		CommonLog.debug(e, this.getClass(), "insertBookmrkList");
    	} finally { 
    		if ( out != null ) {
    			out.flush();
    			out.close();
    		}
    	}	
    	return;
    }
}
