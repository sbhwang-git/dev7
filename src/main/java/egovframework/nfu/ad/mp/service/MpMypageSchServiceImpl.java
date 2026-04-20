package egovframework.nfu.ad.mp.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.OrgApiUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("mpMypageSchService")
public class MpMypageSchServiceImpl implements MpMypageSchService{
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;

    @Autowired
    private OrgApiUtil orgApiUtil;  // ✅ Bean 주입
    
	private static final String namespace = "sch_mp_mypage.";

	// 작성게시물 리스트 조회
    public String selectMyNttList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, String sysID, ModelMap model) throws Exception{
    	
    	try {
	    	// 로그인 여부 확인
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if (userInfo == null  || userInfo.isEmpty()) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			} else {
				//회원정보 저장
				commonMap.put("regId", userInfo.get("mberId").toString());
				
				//목록수 설정
				if(commonMap.get("pageIndex") == null){
					commonMap.put("pageIndex", 10);
				}
				String path_se =  commonMap.get("path_se") == null ? "sch" : commonMap.get("path_se").toString();
				if("sch".equals(path_se)) {
					//학교 홈페이지일 경우 sysId 추가
					//26.03.13 한영선 주무관 요청으로 전체 보이도록 수정
					if(sysID != null && !sysID.equals("dreameon")) {
						//commonMap.put("sysId", sysID);
					}
					
					//작성게시물 목록 조회
					Map myNttListPaging = commonService.selectPageList("sch_mp_mypage.selectMyNttList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
					model.addAttribute("myNttListPaging", myNttListPaging);
				}else {
					Map<String, Object> resultMap = null;
					try {
						String API = "api/v1/org/myPage/ntt/selectMyPageNttList.do";
						String action = request.getRequestURI();
						CommonMap APIparam = new CommonMap();
						APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
						APIparam.put("pageIndex", commonMap.get("pageIndex")); //페이징 건수
						APIparam.put("srchTy", commonMap.get("srchTy")); //검색 타입 (sysNm : 홈페이지명, bbsSj : 게시판명, nttSj : 게시물제목)
						APIparam.put("srchTxt", commonMap.get("srchTxt"));

						String mberId = userInfo.get("mberId").toString();
						//mberId="skyhigh143";//테스트중
						String regDt = "regDt"; // list데이터의 날짜 타입 열 명
						resultMap = orgApiUtil.selectMyNttList(action, API, mberId, APIparam, regDt);
					} catch (SQLException e) {
						log.debug(" MpMypageSchServiceImpl[selectMyNttList] SQLException");
					} catch (Exception e) {
						log.debug(" MpMypageSchServiceImpl[selectMyNttList] Exception");
					}
					model.addAttribute("myNttListPaging", resultMap);
				}
				
				model.addAttribute("retMap", commonMap.getMap());
			}
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMyNttList");
		}
    	
        model.addAttribute("content", "nfu/sch/ad/mp/myNttList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    
    // 메뉴 스크랩 리스트 조회
    public String selectMenuScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
    	
    	try {
	    	// 로그인 여부 확인
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if (userInfo == null  || userInfo.isEmpty()) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			} else {
				//회원정보 저장
				commonMap.put("regId", userInfo.get("mberId").toString());
				
				//목록수 설정
				if(commonMap.get("pageIndex") == null){
					commonMap.put("pageIndex", 10);
				}
				
				String path_se =  commonMap.get("path_se") == null ? "sch" : commonMap.get("path_se").toString();
				if("sch".equals(path_se)) {
					//메뉴 스크랩 목록 조회
					Map menuScrpListPaging = commonService.selectPageList("sch_mp_mypage.selectMenuScrpList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
					model.addAttribute("menuScrpListPaging", menuScrpListPaging);
				}else {
					Map<String, Object> resultMap = null;
					try {
						String API = "api/v1/org/scrpRest/selectsSrpRestList.do";
						String action = request.getRequestURI();
						CommonMap APIparam = new CommonMap();
						APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
						APIparam.put("pageIndex", commonMap.get("pageIndex")); //페이징 건수
						APIparam.put("srchTy", commonMap.get("srchTy")); //검색 타입 (sysNm : 홈페이지명, bbsSj : 게시판명, nttSj : 게시물제목)
						APIparam.put("srchTxt", commonMap.get("srchTxt"));

						String mberId = userInfo.get("mberId").toString();
						mberId="skyhigh143";//테스트중
						String regDt = "regDt"; // list데이터의 날짜 타입 열 명
						resultMap = orgApiUtil.selectMyNttList(action, API, mberId, APIparam, regDt);
					} catch (NullPointerException e) {
						log.debug(" MpMypageSchServiceImpl[selectMenuScrpList] NullPointerException");
					} catch (Exception e) {
						log.debug(" MpMypageSchServiceImpl[selectMenuScrpList] Exception");
					}
					model.addAttribute("menuScrpListPaging", resultMap);
				}
				model.addAttribute("retMap", commonMap.getMap());
			}
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMenuScrpList");
		}
    	
        model.addAttribute("content", "nfu/sch/ad/mp/menuScrpList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    // 메뉴 스크랩 정보 등록
 	public void insertMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
 		
 		int ret = 0;
 		String resultAt = "N";

 		//시스템 리스트 조회
 		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
 	
 		// 로그인 여부 확인
		if (userInfo != null && !userInfo.isEmpty()) {
	 		commonMap.put("regId", userInfo.get("mberId"));
	 		commonMap.put("regNm", userInfo.get("mberNm"));
	 		commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
	
	 		try {
	 			commonMap.put("menuId", commonMap.get("mi").toString());
	 			commonMap.put("sysId", sysID);
	 			
	 			int dplCnt = (int) commonService.selectObject("sch_mp_mypage.selectMenuScrpDplCheck", commonMap.getMap());
	 			
	 			// 중복일 경우
	 			if(dplCnt > 0) {
	 				resultAt = "D";
	 			} else {
		 			// 해당 메뉴 정보 조회
		 			Map menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", commonMap.getMap());
		 			if(menuInfo != null) {
		 				commonMap.put("menuNm", menuInfo.get("menuNm"));
			 			String menuLink = "";
			 			if(menuInfo.get("menuUrl") == null || menuInfo.get("menuUrl").equals("")) {
			 				menuLink = commonMap.get("path").toString();
			 			} else {
			 				menuLink = menuInfo.get("menuUrl").toString();
			 			}
			 			
			 			// 외부링크가 아닐 때
			 			if(menuLink.indexOf("http://") < 0 && menuLink.indexOf("https://") < 0) {
			 				// 메뉴링크 조합하기
			 				if(menuLink.indexOf("?mi=") < 0) {
			 					menuLink = menuLink + "?mi=" + commonMap.get("menuId");
			 				}
				 			
							if(menuInfo.get("menuTy").equals("SUB")){
								menuLink +="&cntntsId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
							} else if(menuInfo.get("menuTy").equals("BBS")){
								menuLink +="&bbsId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
							} else if (menuInfo.get("menuTy").equals("CLUBHMPG")){
								menuLink +="&clubHmpgId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
							}
			 			}

			 			commonMap.put("menuLink", menuLink);
			 			commonMap.put("sysNm", menuInfo.get("sysNm"));
			 			
			 			// 등록
			 			ret = commonService.insertQuery("sch_mp_mypage.insertMenuScrpInfo", commonMap.getMap());
			 			
			 			if(ret > 0) {
			 				resultAt = "Y";
			 			} else {
			 				resultAt = "N";
			 			}
		 			} else {
		 				resultAt = "N";
		 			}
	 			}
				
	 		} catch (IOException | SQLException e) {
	 			log.debug(this.getClass().getName() + "[insertMenuScrpInfo] " + e.getClass().getName());
	 		}
		} else { // 로그인 정보가 없을 경우
			resultAt = "L";
		}

 		String result = null;
 		PrintWriter out = null;
 		Gson gson = new Gson();
 		commonMap.put("resultAt", resultAt);

 		try {
 			response.setCharacterEncoding("utf-8");
 			result = gson.toJson(commonMap.getMap());
 			out = response.getWriter();
 			out.print(result);
 		} catch (IOException e) {
 			log.debug(this.getClass().getName() + "[insertMenuScrpInfo] " + e.getClass().getName());
 		} finally {
 			out.flush();
 			out.close();
 		}

 		return;
 	}
 	
 	// 메뉴 스크랩 정보 삭제
  	public void deleteMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
  		
  		String resultAt = "N";

  		//시스템 리스트 조회
  		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
  		
  		if(userInfo != null) {
  			int ret = 0;
  			
  			commonMap.put("regId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
  			commonMap.put("regNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
  			commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
  			
  			try {
  				// 삭제
  				ret = commonService.insertQuery("sch_mp_mypage.deleteMenuScrpInfo", commonMap.getMap());
  				
  				if(ret > 0) {
  					resultAt = "Y";
  				} else {
  					resultAt = "N";
  				}
  				
  			} catch (IOException | SQLException e) {
  				log.debug(this.getClass().getName() + "[deleteMenuScrpInfo] " + e.getClass().getName());
  			}
  		}

  		String result = null;
  		PrintWriter out = null;
  		Gson gson = new Gson();
  		commonMap.put("resultAt", resultAt);

  		try {
  			response.setCharacterEncoding("utf-8");
  			result = gson.toJson(commonMap.getMap());
  			out = response.getWriter();
  			out.print(result);
  		} catch (IOException e) {
  			log.debug(this.getClass().getName() + "[deleteMenuScrpInfo] " + e.getClass().getName());
  		} finally {
  			out.flush();
  			out.close();
  		}

  		return;
  	}
  	
  	
  	// 게시물 스크랩 리스트 조회
    public String selectNttScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
    	
    	try {
	    	// 로그인 여부 확인
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if (userInfo == null  || userInfo.isEmpty()) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			} else {
				//회원정보 저장
				commonMap.put("regId", userInfo.get("mberId").toString());
				
				//목록수 설정
				if(commonMap.get("pageIndex") == null){
					commonMap.put("pageIndex", 10);
				}

				String path_se =  commonMap.get("path_se") == null ? "sch" : commonMap.get("path_se").toString();
				if("sch".equals(path_se)) {
					//게시물 스크랩 목록 조회
					Map nttScrpListPaging = commonService.selectPageList("sch_mp_mypage.selectNttScrpList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
					model.addAttribute("nttScrpListPaging", nttScrpListPaging);
					commonMap.put("delTyO", "2");
					commonMap.put("delTyA", "3");
				} else {
					Map<String, Object> resultMap = null;
					try {
						String API = "api/v1/org/scrpRest/selectsSrpRestList.do";
						String action = request.getRequestURI();
						CommonMap APIparam = new CommonMap();
						APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
						APIparam.put("pageIndex", commonMap.get("pageIndex")); //페이징 건수
						APIparam.put("srchTy", commonMap.get("srchTy")); //검색 타입 (sysNm : 홈페이지명, bbsSj : 게시판명, nttSj : 게시물제목)
						APIparam.put("srchTxt", commonMap.get("srchTxt"));

						String mberId = userInfo.get("mberId").toString();
						
						String regDt = "regDt"; // list데이터의 날짜 타입 열 명
						resultMap = orgApiUtil.selectMyNttList(action, API, mberId, APIparam, regDt);
					} catch (SQLException e) {
						log.debug(" MpMypageSchServiceImpl[selectNttScrpList] SQLException");
					} catch (Exception e) {
						log.debug(" MpMypageSchServiceImpl[selectNttScrpList] Exception");
					}
					model.addAttribute("nttScrpListPaging", resultMap);
					commonMap.put("delTyO", "4");
					commonMap.put("delTyA", "5");
				}
				model.addAttribute("retMap", commonMap.getMap());
			}
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttScrpList");
		}
    	
        model.addAttribute("content", "nfu/sch/ad/mp/nttScrpList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    // 게시물 스크랩 정보 등록
  	public void insertNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
  		
  		int ret = 0;
  		String resultAt = "N";

  		//시스템 리스트 조회
  		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
  	
  		// 로그인 여부 확인
 		if (userInfo != null && !userInfo.isEmpty()) {
 	 		commonMap.put("regId", userInfo.get("mberId"));
 	 		commonMap.put("regNm", userInfo.get("mberNm"));
 	 		commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
 	
 	 		try {
 	 			commonMap.put("menuId", commonMap.get("mi").toString());
 	 			commonMap.put("sysId", sysID);
 	 			commonMap.put("selTy", String.valueOf("S"));
 	 			
 	 			int dplCnt = (int) commonService.selectObject("sch_mp_mypage.selectNttScrpDplCheck", commonMap.getMap());
 	 			
 	 			// 중복일 경우
 	 			if(dplCnt > 0) {
 	 				resultAt = "D";
 	 			} else {
 		 			// 해당 메뉴 정보 조회
 		 			Map menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", commonMap.getMap());
 		 			
 		 			// 해당 게시판 정보 조회
 		 			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", commonMap.getMap());
 		 			
 		 			if(menuInfo != null && bbsInfo != null) {
 		 				// 메뉴정보 담기
 			 			commonMap.put("menuCours", menuInfo.get("menuCours").toString());
 			 			commonMap.put("sysNm", menuInfo.get("sysNm").toString());
 			 			commonMap.put("bbsSj", bbsInfo.get("bbsSj").toString());
 			 			
 			 			// 등록
 			 			ret = commonService.insertQuery("sch_mp_mypage.insertNttScrpInfo", commonMap.getMap());
 			 			
 			 			if(ret > 0) {
 			 				resultAt = "Y";
 			 			} else {
 			 				resultAt = "N";
 			 			}
 		 			} else {
 		 				resultAt = "N";
 		 			}
 	 			}
 				
 	 		} catch (IOException | SQLException e) {
 	 			log.debug(this.getClass().getName() + "[insertNttScrpInfo] " + e.getClass().getName());
 	 		}
 		} else { // 로그인 정보가 없을 경우
 			resultAt = "L";
 		}

  		String result = null;
  		PrintWriter out = null;
  		Gson gson = new Gson();
  		commonMap.put("resultAt", resultAt);

  		try {
  			response.setCharacterEncoding("utf-8");
  			result = gson.toJson(commonMap.getMap());
  			out = response.getWriter();
  			out.print(result);
  		} catch (IOException e) {
  			log.debug(this.getClass().getName() + "[insertNttScrpInfo] " + e.getClass().getName());
  		} finally {
  			out.flush();
  			out.close();
  		}

  		return;
  	}
  	
  	// 게시물 스크랩 정보 삭제
   	public void deleteNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
   		
   		String resultAt = "N";

   		//시스템 리스트 조회
   		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
   		
   		if(userInfo != null) {
   			int ret = 0;
   			
   			commonMap.put("regId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
   			commonMap.put("regNm", AddonUtil.nvlEmpty(""+userInfo.get("mberNm")));
   			commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
   			if(sysID != null && !sysID.equals("dreameon")) {
   				commonMap.put("chkSysId", sysID);
   			}
   			
   			try {
   				// 삭제
   				if(commonMap.get("delTy") != null && !commonMap.get("delTy").equals("")) {
   					// 게시판 상세페이지 : 스크랩 단건 삭제
   					if(commonMap.get("delTy").equals("1")) {
   						ret = commonService.insertQuery("sch_mp_mypage.deleteNttScrpInfo2", commonMap.getMap());
   						
   						if(ret > 0) {
	   						resultAt = "Y";
	   					} else {
	   						resultAt = "N";
	   					}
   						
   					// 마이페이지 : 학교 스크랩 단건 삭제
   					} else if(commonMap.get("delTy").equals("2")) {
   						ret = commonService.insertQuery("sch_mp_mypage.deleteNttScrpInfo1", commonMap.getMap());
   						
   						if(ret > 0) {
	   						resultAt = "Y";
	   					} else {
	   						resultAt = "N";
	   					}
   						
   					// 마이페이지 : 학교 스크랩 전체 삭제
   					} else if(commonMap.get("delTy").equals("3")) {
   						ret = commonService.insertQuery("sch_mp_mypage.deleteNttScrpAll", commonMap.getMap());
   						
   						if(ret > 0) {
	   						resultAt = "Y";
	   					} else {
	   						resultAt = "N";
	   					}
   						
   					// 마이페이지 : 행정 api 스크랩 단건 삭제
   					} else if(commonMap.get("delTy").equals("4")) {
   						String resultStr = "";
   						try {
   							String API = "api/v1/org/scrpRest/deleteSrpRestInfo.do";
   							String action = request.getRequestURI();

   							String mberId = userInfo.get("mberId").toString();
   							String nttScrpSn = AddonUtil.nvlEmpty(commonMap.get("nttScrpSn").toString() + "");
   							
   							resultStr = orgApiUtil.selectMyScrpDel(action, API, mberId, nttScrpSn);
   							
   						} catch (SQLException e) {
   							log.debug(" MpMypageSchServiceImpl[deleteSrpRestInfo] SQLException");
   						} catch (Exception e) {
   							log.debug(" MpMypageSchServiceImpl[deleteSrpRestInfo] Exception");
   						}
   						
   						if(!resultStr.equals("")) {
   							if(resultStr.equals("Y")) {
   								resultAt = "Y";
   							} else {
   								resultAt = "N";
   							}
   						}
   						
   					// 마이페이지 : 행정 api 스크랩 전체 삭제
   					} else if(commonMap.get("delTy").equals("5")) {
   						String resultStr = "";
   						try {
   							String API = "api/v1/org/scrpRest/deleteSrpRestInfoAll.do";
   							String action = request.getRequestURI();

   							String mberId = userInfo.get("mberId").toString();
   							
   							resultStr = orgApiUtil.selectMyScrpDelAll(action, API, mberId);
   							
   						} catch (SQLException e) {
   							log.debug(" MpMypageSchServiceImpl[deleteSrpRestInfoAll] SQLException");
   						} catch (Exception e) {
   							log.debug(" MpMypageSchServiceImpl[deleteSrpRestInfoAll] Exception");
   						}
   						
   						if(!resultStr.equals("")) {
   							if(resultStr.equals("Y")) {
   								resultAt = "Y";
   							} else {
   								resultAt = "N";
   							}
   						}
   					}
   					
   				} else {
   					resultAt = "N";
   				}
   				
   			} catch (IOException | SQLException e) {
   				log.debug(this.getClass().getName() + "[deleteNttScrpInfo] " + e.getClass().getName());
   			}
   		}

   		String result = null;
   		PrintWriter out = null;
   		Gson gson = new Gson();
   		commonMap.put("resultAt", resultAt);

   		try {
   			response.setCharacterEncoding("utf-8");
   			result = gson.toJson(commonMap.getMap());
   			out = response.getWriter();
   			out.print(result);
   		} catch (IOException e) {
   			log.debug(this.getClass().getName() + "[deleteNttScrpInfo] " + e.getClass().getName());
   		} finally {
   			out.flush();
   			out.close();
   		}

   		return;
   	}
   	
   	
   	// 나의 댓글 리스트 조회
    public String selectMyAnswerList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) {
    	
    	try {
	    	// 로그인 여부 확인
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if (userInfo == null  || userInfo.isEmpty()) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			} else {
				//회원정보 저장
				commonMap.put("regId", userInfo.get("mberId").toString());
				
				//목록수 설정
				if(commonMap.get("pageIndex") == null){
					commonMap.put("pageIndex", 10);
				}
				String path_se =  commonMap.get("path_se") == null ? "sch" : commonMap.get("path_se").toString();
				if("sch".equals(path_se)) {
					//작성게시물 목록 조회
					Map myAnswerListPaging = commonService.selectPageList("sch_mp_mypage.selectMyAnswerList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
					model.addAttribute("myAnswerListPaging", myAnswerListPaging);
				}else {
					Map<String, Object> resultMap = null;
					try {
						String API = "api/v1/org/myPage/ntt/selectMyPageNttAnswerList.do";
						String action = request.getRequestURI();
						CommonMap APIparam = new CommonMap();
						APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
						APIparam.put("pageIndex", commonMap.get("pageIndex")); //페이징 건수
						APIparam.put("srchTy", commonMap.get("srchTy")); //검색 타입 (sysNm : 홈페이지명, bbsSj : 게시판명, nttSj : 게시물제목)
						APIparam.put("srchTxt", commonMap.get("srchTxt"));

						String mberId = userInfo.get("mberId").toString();
						
						String regDt = "answerRegDt"; // list데이터의 날짜 타입 열 명
						resultMap = orgApiUtil.selectMyNttList(action, API, mberId, APIparam, regDt);
					} catch (SQLException e) {
						log.debug(" MpMypageSchServiceImpl[selectMyAnswerList] SQLException");
					} catch (Exception e) {
						log.debug(" MpMypageSchServiceImpl[selectMyAnswerList] Exception");
					}
					model.addAttribute("myAnswerListPaging", resultMap);
				}
				
				model.addAttribute("retMap", commonMap.getMap());
			}
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMyAnswerList");
		}
    	
        model.addAttribute("content", "nfu/sch/ad/mp/myAnswerList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
    
    // 나의 예약 내역 조회
    public String selectMyRsvList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception {
    	
    	String contentUrl = "";
    	
    	try {
	    	// 로그인 여부 확인
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if (userInfo == null  || userInfo.isEmpty()) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
				
			} else {
				//회원정보 저장
				commonMap.put("regId", userInfo.get("mberId").toString());
				
				//목록수 설정
				if(commonMap.get("pageIndex") == null){
					commonMap.put("pageIndex", 10);
				}
				
				//예약타입 분류
				String rsvTy = "";
				if(commonMap.get("rsvTy") == null){
					commonMap.put("rsvTy", "1");
					rsvTy = "1";
				} else {
					rsvTy = commonMap.get("rsvTy").toString();
				}
				
				Map<String, Object> resultMap = null;
				String API = "api/v1/rsv/myPage/myRsvExprnList.do";
				String action = request.getRequestURI();
				CommonMap APIparam = new CommonMap();
				String mberId = userInfo.get("mberId").toString();
				// 임시테스트
				if(mberId.equals("ADMIN")) {
					mberId = "klicmaster01";
				}
				String mberDupInfo = Objects.toString(userInfo.get("mberDupInfo"), "");
				
				// 견학/체험
				if(rsvTy.equals("1")) {
					API = "api/v1/rsv/myPage/myRsvExprnList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="MC0GCCqGSIb3DQIJAyEA/eJsBxF2F+80n8jDfXgEXxKxx2eywUMOSsh27GfYbM4=";//테스트중
					//mberDupInfo="MC0GCCqGSIb3DQIJAyEA/eJsBxF2F+80n8jDfXgEXxKxx2eywUMOSsh27GfYbM4=";//테스트중
					
					String regDt = "rsvReqstDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvExprnList.jsp";
					
				// 시설대관	
				} else if(rsvTy.equals("2")) {
					API = "api/v1/rsv/myPage/myRsvFcltyList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="MC0GCCqGSIb3DQIJAyEAWiLD7XJD2h766fW2ts/3okUH3X/Ypn67nMwQIGTpUiQ=";//테스트중
					//mberDupInfo="MC0GCCqGSIb3DQIJAyEAWiLD7XJD2h766fW2ts/3okUH3X/Ypn67nMwQIGTpUiQ=";//테스트중
					
					String regDt = "rsvDtTc"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvFcltyList.jsp";
					
				// 공연	
				} else if(rsvTy.equals("3")) {
					API = "api/v1/rsv/myPage/myRsvPblprfrList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="admin";//테스트중
					//mberDupInfo="";//테스트중
					
					String regDt = "rsvReqstDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvPblprfrList.jsp";
					
				// 교구대여	
				} else if(rsvTy.equals("4")) {
					API = "api/v1/rsv/myPage/myRsvTlList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="admin";//테스트중
					//mberDupInfo="";//테스트중
					
					String regDt = "rsvBeginDe"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvTlList.jsp";
					
				// 교육/연수	
				} else if(rsvTy.equals("5")) {
					API = "api/v1/rsv/myPage/myRsvTrnList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="admin";//테스트중
					//mberDupInfo="";//테스트중
					
					String regDt = "operBeginDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvTrnList.jsp";
					
				// 종합복지관 객실
				} else if(rsvTy.equals("6")) {
					API = "api/v1/rsv/myPage/wfc/myRsvRumList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="admin";//테스트중
					
					String regDt = "rsvBeginDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvRumWfcList.jsp";
					
				// 가야산독서당정글북
				} else if(rsvTy.equals("7")) {
					API = "api/v1/rsv/myPage/junglebook/myRsvRumList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));

					//mberId="admin";//테스트중
					
					String regDt = "rsvReqstDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvRumJunglebookList.jsp";
				
				// 학생교육원남해분원
				} else if(rsvTy.equals("8")) {
					API = "api/v1/rsv/myPage/nh/myRsvRumList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));
	
					//mberId="admin";//테스트중
					
					String regDt = "rsvReqstDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvRumNhList.jsp";
					
				// 미숭산교직원휴양원
				} else if(rsvTy.equals("9")) {
					API = "api/v1/rsv/myPage/mss/myRsvRumList.do";
					
					APIparam.put("currPage", commonMap.get("currPage")); //현재 페이지
					APIparam.put("maxIdx", commonMap.get("pageIndex")); //최대 순번
					APIparam.put("srchTxt", commonMap.get("srchTxt"));
	
					//mberId="admin";//테스트중
					
					String regDt = "rsvReqstDt"; // list데이터의 날짜 타입 열 명
					resultMap = orgApiUtil.selectMyRsvList(action, API, mberId, mberDupInfo, APIparam, regDt, rsvTy);
					
					contentUrl = "nfu/sch/ad/mp/myRsvRumMssList.jsp";
				}
				
				model.addAttribute("myRsvListPaging", resultMap);
				model.addAttribute("commonMap", commonMap.getMap());
			}
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectMyRsvList");
		}
    	
        model.addAttribute("content", contentUrl);
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
}
