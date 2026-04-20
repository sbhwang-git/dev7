package egovframework.nfu.ap.el.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonHoliday;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonPcrypto;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("elExprnSchService")
public class ElExprnSchServiceImpl implements ElExprnSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
    @Resource(name = "globalsProperties")
   	private Properties globalsProperties;
    
    @Resource(name = "commonFileService")
    CommonFileService commonFileService;
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectHmpgExprnList(HttpServletRequest request,ModelMap model, CommonMap commonMap,String sysID){
		
		
		if( commonMap.get("pageIndex") == null || commonMap.get("pageIndex") == ""){
			commonMap.put("pageIndex", 20);
		}
		commonMap.put("sysId", sysID);
		
		try {
			
			commonMap.put("hmpgUseAt", "N");
			Map exprnListPaging = commonService.selectPageList("sch_el_exprn.selectExprnList", commonMap.getMap(), Integer.parseInt(commonMap.get("pageIndex").toString()), request);
			
			model.addAttribute("exprnListPaging",exprnListPaging);
			model.addAttribute("getMap",commonMap.getMap());
					
		} catch (SQLException e) {
			log.debug(" ElExprnController[selectExprnReqstList] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[selectExprnReqstList] IOException : "+e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/ap/el/exprnReqstList.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectExprnReqstInfo(HttpServletRequest request,ModelMap model, CommonMap commonMap ,String sysID){
		
		try {
			Map exprnInfo = commonService.selectMap("sch_el_exprn.selectExprnInfo", commonMap.getMap());
			String exprnCn = AddonUtil.nvlEmpty(""+exprnInfo.get("exprnCn"));
			exprnCn = WebFilterUtil.getSecReverseTxt(exprnCn);
			exprnInfo.put("exprnCn", exprnCn);
			model.addAttribute("exprnInfo",exprnInfo);
			model.addAttribute("getMap",commonMap.getMap());
					
		} catch (SQLException e) {
			log.debug(" ElExprnController[selectExprnReqstInfo] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[selectExprnReqstInfo] IOException : "+e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/ap/el/exprnReqstInfo.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String exprnReqstViewPage(HttpServletRequest request,HttpServletResponse response,ModelMap model, CommonMap commonMap ,String sysID){
		
		commonMap.put("sysId",sysID);
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
		
		try {
			Map exprnInfo = commonService.selectMap("sch_el_exprn.selectExprnInfo", commonMap.getMap());
			String exprnAuthor = (String) exprnInfo.get("exprnAuthor");
			
			model.addAttribute("exprnInfo",exprnInfo);
			model.addAttribute("getMap",commonMap.getMap());
			
			if(userInfo == null){
	    		return CommonUtil.alertException(response, "로그인이 필요합니다.");
	    	}else if(!CommonAuth.hasHomeSuperAuth(userInfo, sysID) && !CommonAuth.hasAuthForBbs(userInfo, exprnAuthor, sysInfo)){
	    		return CommonUtil.alertException(response, "신청대상이 아닙니다.");
	    	}else{
			
			if(commonMap.get("monthFirst") == null){
				model.addAttribute("monthFirst", CommonUtil.getMonthFirst());
			}else{
				model.addAttribute("monthFirst", commonMap.get("monthFirst"));
			}
			
			if(commonMap.get("monthFirst") == null  ){//평상시, 메뉴를 통한 접근
				model.addAttribute("monthEnmt", CommonUtil.getMonthEnmt());
			} else if(commonMap.get("monthFirst") != null) {//날짜 입력 했을때
				String bgnde = (String) commonMap.get("monthFirst");
				String [] bgndeSplit = bgnde.split("/");
				String year = bgndeSplit[0];
				String month = bgndeSplit[1];				
				String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
				model.addAttribute("monthEnmt", monthEnmt);
			}
    	}
		
					
		} catch (SQLException e) {
			log.debug(" ElExprnController[exprnReqstViewPage] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[exprnReqstViewPage] IOException : "+e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/ap/el/exprnReqstView.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
    public void selectRentFcltsList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	Gson gson = new Gson();
    	String json = "";
    	List list = null;
    	// 일정 불러오기
    	try {    		
		    list = commonService.selectList("sch_el_exprn.selectSchdulList", commonMap.getMap());
		    
    		List holiList = CommonHoliday.isLegalHoliday();
    		
    		Map addMap = new HashMap<>();
			for ( int hi = 0 ; hi < holiList.size() ; hi ++){				
				addMap = (HashMap) holiList.get(hi);
				addMap.put( "reqstTitle", addMap.get("schdulTitle"));
				addMap.put( "dates", addMap.get("bgnde"));
				addMap.put( "reqstTy", "I");		
				addMap.put( "color", "#f30");
				list.add(addMap);
				addMap = new HashMap();
			}
			
			//대체휴일 리스트 호출
			List alterList = CommonHoliday.isAlternative();

			for ( int al = 0 ; al < alterList.size() ; al ++){
				
				addMap = (HashMap) alterList.get(al);
				addMap.put( "reqstTitle", addMap.get("schdulTitle"));
				addMap.put( "dates", addMap.get("bgnde"));
				addMap.put( "reqstTy", "I");
				addMap.put( "color", "#f30");		
				list.add(addMap);
				addMap = new HashMap();
			}		
    		
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] SQLException : " + e.getMessage());
    	}
    	json = gson.toJson(list);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }  
	
	
	/**
	 * 체험학습 예약 페이지
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String insertExprnReqstPage(HttpServletRequest request,HttpServletResponse response,ModelMap model, CommonMap commonMap ,String sysID){
		
		try {
			Map exprnInfo = commonService.selectMap("sch_el_exprn.selectExprnInfo", commonMap.getMap());
			model.addAttribute("exprnInfo",exprnInfo);
			model.addAttribute("getMap",commonMap.getMap());
			
		} catch (SQLException e) {
			log.debug(" ElExprnController[insertExprnReqstPage] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[insertExprnReqstPage] IOException : "+e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ap/el/exprnReqstInsert.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		
	}
	
	
	/**
	 * 신청 추가 
	 */
	public void insertReqstMberInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId) {
		
		int checkInfo = 0;
		Map<String, Object> resultMap = new HashMap<String, Object>();
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);
		int queryCount = 0;
		
		try {
			// 신청정보
			Map exprnInfo = commonService.selectMap("sch_el_exprn.selectExprnInfo", commonMap.getMap());
			
			if (exprnInfo != null && userInfo != null) {
				String userId = Objects.toString(userInfo.get("mberId"),"");
				String reqstId = Objects.toString(commonMap.get("reqstId"),"");
				if(userId.isEmpty()|| reqstId.isEmpty() ||!userId.equals(reqstId)) {
					resultMap.put("reqstAuth", "N");
				}else {
					if (CommonAuth.hasAuthForBbs(userInfo, exprnInfo.get("exprnAuthor").toString(), sysInfo)) {
						// 신청 가능 여부 체크 (Y:신청가능, N:신청불가)
						
						String checkValue = (String) commonService.selectObject("sch_el_exprn.selectReqstInsertCheck", commonMap.getMap());
						
						resultMap.put("checkValue", checkValue);
						resultMap.put("reqstAuth", "Y");
						
						if (checkValue.equals("Y")) {
							
								checkInfo = (int) commonService.selectObject("sch_el_exprn.selectReqstMberInfoToCheck", commonMap.getMap());
								
								if (checkInfo >= 1) {
									resultMap.put("reqstCk", "N");
								} else {
									String nmprSn = (String) commonService.selectObject("sch_el_exprn.selectExprnNmprSeq", null);
									commonMap.put("nmprSn", nmprSn);
									
									// 신청자 전화번호 암호화
									String reqstPhone = Objects.toString(commonMap.get("reqstPhone"), "");
									if(!reqstPhone.equals("")) {
										reqstPhone = CommonPcrypto.encrypt(reqstPhone);
										commonMap.put("reqstPhone", reqstPhone);
									}
									commonMap.put("phone1", "");
									commonMap.put("phone2", "");
									commonMap.put("phone3", "");
									
									// 신청자 이메일 암호화
									String reqstEmail = Objects.toString(commonMap.get("reqstEmail"), "");
									if(!reqstEmail.equals("")) {
										reqstEmail = CommonPcrypto.encrypt(reqstEmail);
										commonMap.put("reqstEmail", reqstEmail);
									}
									commonMap.put("emailId", "");
									commonMap.put("selectEmail", "");
									
									queryCount += commonService.insertQuery("sch_el_exprn.insertReqstMberInfo", commonMap.getMap());
									
									if(queryCount > 0) {
										//개인정보시스템 접근 이력 등록
										Map accesMap = new HashMap();
										accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
										accesMap.put("conectTy", "I");
										accesMap.put("menuNm", "체험학습 예약정보 등록");
										
										CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
									}
									
									commonMap.put("histTy", "I");
									commonMap.put("histUserId", "" + userInfo.get("mberId"));
									commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
									commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
									
									queryCount +=commonService.insertQuery("sch_el_exprn.insertReqstHist", commonMap.getMap());
									
									if(queryCount > 0) {
										//개인정보시스템 접근 이력 등록
										Map accesMap = new HashMap();
										accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
										accesMap.put("conectTy", "I");
										accesMap.put("menuNm", "체험학습 예약이력 등록");
										
										CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
									}
								}
						}
					} else {
						resultMap.put("reqstAuth", "N");
					}
				}
			}else{
				resultMap.put("reqstAuth", "N");
			}
			
			resultMap.put("queryCount", queryCount);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(gson.toJson(resultMap));
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}		
	}
	
	
	/**
	 * 승인/취소/삭제
	 */
	public void updateReqstAtInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId) {
		
		int queryCount = 0;
		Map resultMap = new HashMap<>();
		String result ="Y";
		int ret = 0;
		
		try {
			Map reqstInfo = commonService.selectMap("sch_el_exprn.selectReqstInfo", commonMap.getMap());
			
			if (reqstInfo !=null) {
				Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
				
				if(userInfo != null) {
					commonMap.put("confmId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
					
					String reqstAt = AddonUtil.nvlEmpty(""+commonMap.get("reqstAt"));
					if(reqstAt.equals("Y")){
						if (CommonAuth.hasCombineAuth(userInfo)) { //관리자 권한 있어야만 승인 가능
							commonMap.put("reqstDt", reqstInfo.get("reqstDt"));
							String resultCk = (String) commonService.selectObject("sch_el_exprn.selectReqstInsertCheck", commonMap.getMap());
							if(resultCk.equals("Y")){
								queryCount = commonService.updateQuery("sch_el_exprn.updateReqstAt", commonMap.getMap());
							}else{
								result = "N";
							}
						}else {
							result = "N";
						}
					}else if(reqstAt.equals("C")){ //사용자의 취소 요청
						String userId = Objects.toString(userInfo.get("mberId"),"");
						String reqstId = Objects.toString(reqstInfo.get("reqstId"),"");
						if(userId.isEmpty()|| reqstId.isEmpty() ||!userId.equals(reqstId)) {
							result="N";
						}else {
							String cancelYn = (String) commonService.selectObject("sch_el_exprn.selectReqstCancelYn", commonMap.getMap());
							if(cancelYn.equals("Y")){
								queryCount = commonService.updateQuery("sch_el_exprn.updateReqstAt", commonMap.getMap());
							}else{
								result="N";
							}
						}
					}else{// N(승인거절), D(삭제)
						if (CommonAuth.hasCombineAuth(userInfo)) { //관리자 권한 있어야만 승인거절 및 삭제 가능
							queryCount = commonService.updateQuery("sch_el_exprn.updateReqstAt", commonMap.getMap());
						}
						else {
							result = "N";
						}
					}
					
					if(result.equals("Y")){
						commonMap.put("histTy", reqstAt);
						commonMap.put("histUserId", "" + userInfo.get("mberId"));
						commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
						commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
						
						ret += commonService.insertQuery("sch_el_exprn.insertReqstHist", commonMap.getMap());
						
						if(ret > 0) {
							//개인정보시스템 접근 이력 등록
							Map accesMap = new HashMap();
							accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
							accesMap.put("conectTy", "I");
							accesMap.put("menuNm", "체험학습 예약상태 변경 이력 등록");
							
							CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
						}
					}
					
				}
			}
			
			resultMap.put("result", result);
			resultMap.put("cnt", queryCount);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[updateReqstAtInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(gson.toJson(resultMap));
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateReqstAtInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}		
	}
	
	
	/**
	 * 나의신청 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectMberReqstList(HttpServletRequest request,ModelMap model, CommonMap commonMap ,String sysID){
		
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		try {
			if(userInfo !=null){
				commonMap.put("reqstId", userInfo.get("mberId"));
				List reqstList = commonService.selectList("sch_el_exprn.selectMberReqstList", commonMap.getMap());
				
				if(reqstList != null && reqstList.size() > 0) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "S");
					accesMap.put("menuNm", "체험학습 나의 신청현황 조회");
					accesMap.put("mbyData", Objects.toString(commonMap.get("reqstId"), ""));
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
				}
				
				model.addAttribute("reqstList", reqstList);
			}
		} catch (SQLException e) {
			log.debug(" ElExprnController[selectMberReqstList] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[selectMberReqstList] IOException : "+e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/ap/el/mberReqstList.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String updateReqstInfoPage(HttpServletRequest request,ModelMap model,HttpServletResponse response, CommonMap commonMap ,String sysID){
		
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		try {
			if(userInfo !=null){
				Map reqstInfo = commonService.selectMap("sch_el_exprn.selectReqstInfo", commonMap.getMap());
				
				if(reqstInfo != null) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "S");
					accesMap.put("menuNm", "체험학습 신청 수정페이지 접속");
					accesMap.put("mbyData", Objects.toString(reqstInfo.get("reqstId"), ""));
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					
				}
				
				String userId  = (userInfo  == null) ? "" : Objects.toString(userInfo.get("mberId"), "");
				String reqstId = (reqstInfo == null) ? "" : Objects.toString(reqstInfo.get("reqstId"), "");
				
				if(userId.isEmpty()|| reqstId.isEmpty() ||!userId.equals(reqstId)) {
					return CommonUtil.alertException(response, "잘못된 접근입니다.");
				}
				model.addAttribute("reqstInfo",reqstInfo);
			}
		} catch (SQLException e) {
			log.debug(" ElExprnController[updateReqstInfoPage] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[updateReqstInfoPage] IOException : "+e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/ap/el/mberReqstUpdate.jsp");			
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	
	/**
	 * 예약수정 
	 */
	public void updateExprnReqstInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId) {
		
		int queryCount = 0;
		int ret = 0;
		
		try {
			Map reqstInfo = commonService.selectMap("sch_el_exprn.selectReqstInfo", commonMap.getMap());
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			if(reqstInfo != null && userInfo != null){
				String userId = Objects.toString(userInfo.get("mberId"),"");
				String reqstId = Objects.toString(reqstInfo.get("reqstId"),"");
				if(userId.isEmpty()|| reqstId.isEmpty() ||!userId.equals(reqstId)) {
					queryCount = -1;
				}else {
					// 신청자 전화번호 암호화
					String reqstPhone = Objects.toString(commonMap.get("reqstPhone"), "");
					if(!reqstPhone.equals("")) {
						reqstPhone = CommonPcrypto.encrypt(reqstPhone);
						commonMap.put("reqstPhone", reqstPhone);
					}
					commonMap.put("phone1", "");
					commonMap.put("phone2", "");
					commonMap.put("phone3", "");
					
					// 신청자 이메일 암호화
					String reqstEmail = Objects.toString(commonMap.get("reqstEmail"), "");
					if(!reqstEmail.equals("")) {
						reqstEmail = CommonPcrypto.encrypt(reqstEmail);
						commonMap.put("reqstEmail", reqstEmail);
					}
					commonMap.put("emailId", "");
					commonMap.put("selectEmail", "");
					
					queryCount = commonService.updateQuery("sch_el_exprn.updateReqstInfo", commonMap.getMap());
					
					if(queryCount > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "U");
						accesMap.put("menuNm", "체험학습 신청정보 수정");
						accesMap.put("mbyData", Objects.toString(reqstInfo.get("reqstId"), ""));
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
					
					commonMap.put("histTy", "U");
					commonMap.put("histUserId", "" + userInfo.get("mberId"));
					commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
					commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
					
					ret += commonService.insertQuery("sch_el_exprn.insertReqstHist", commonMap.getMap());
					
					if(ret > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "I");
						accesMap.put("menuNm", "체험학습 신청정보 수정 이력 등록");
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
				}
			}
			
		} catch (SQLException e) {
			log.debug(" ElExprnController[updateReqstInfoPage] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" ElExprnController[updateReqstInfoPage] IOException : "+e.getMessage());
		}
		
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(gson.toJson(queryCount));
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateExprnReqstInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}		
	}
	
}
