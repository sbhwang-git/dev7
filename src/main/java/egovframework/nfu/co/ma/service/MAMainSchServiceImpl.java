package egovframework.nfu.co.ma.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.OrgApiUtil;
import egovframework.nfu.utlsch.SystemInfo;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.UtilsCalendar;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("MAMainSchService")
public class MAMainSchServiceImpl extends EgovAbstractServiceImpl implements MAMainSchService {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Autowired
    private OrgApiUtil orgApiUtil;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Autowired
	Environment env;
	
	public String nfuAction(HttpServletRequest request, ModelMap model) {
		
		return "nfu/sch/nfu";
	}
	
	public String indexAction(HttpServletRequest request, ModelMap model) {
		
		// 도메인 포워딩 설정 확인
		String domainAccUseAt = globalsProperties.getProperty("Globals.domainAccUseAt", "N");
		// 도메인 포워딩 설정이 되어있는 경우
		if(domainAccUseAt.equals("Y")){
			// 도메인 체크
			String sysId = SystemInfo.matchSysDomn(request);
			// 도메인 부재시 도메인 정보 갱신 후 다시 체크
			if(sysId.equals("")){
				try {
					List domnList = commonService.selectList("sch_fr_system.selectSysDomnList", null);
					if (domnList != null && !domnList.isEmpty()) {
					    SystemInfo.resetSysDomn(domnList);
					} else {
						return "nfu/sch/invaild";
					}
				} catch (SQLException | IOException e) {
					CommonLog.debug(e, this.getClass(), "indexAction");
				} 
				sysId = SystemInfo.matchSysDomn(request);
				if(sysId.equals("")){
					return "nfu/sch/invaild";
				} else {
					return "redirect:/"+sysId+"/main.do";
				}
			} else {
				return "redirect:/"+sysId+"/main.do";
			}
			
		} else {
			String MainPage = globalsProperties.getProperty("Globals.MainPage", "N");
			if(MainPage.equals("N")){
				return "nfu/sch/nfu";
			} else {
				return "redirect:"+MainPage;
			}
		}
	}
	
	public String mainAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model) {
		//SSO로그인시 상태정보
		HttpSession session2 = request.getSession();
		String loginMsg = (String)session2.getAttribute("loginMsg");
		if (loginMsg!=null) {
			model.addAttribute("loginMsg",loginMsg);
			session2.removeAttribute("loginMsg");
		}
		//SSO로그인시 상태정보 END
		paramMap.put("sysId", sysId);
		try {
			Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap.getMap());
			
			//DB로 조회한 sysInfo를 사용 안하는 이유?
			//CommonUtil에서 세션 sysInfo의 webUseAt으로 layout jsp 분기처리 -> 관리자가 웹빌더 사용유무를 변경하면 브라우저 종료 등을 해야 반영되기 때문에 동일하게 처리
			@SuppressWarnings("unchecked")
			Map<String, Object> sessionSysInfo = (Map<String, Object>)SystemSchSessionInfo.getSessionSysInfo(request, sysId);
			
			String webUseAt = "N";
			if(sessionSysInfo == null) {
				webUseAt = (String) sysInfo.getOrDefault("webUseAt", "N");
			}else {
				webUseAt = (String) sessionSysInfo.getOrDefault("webUseAt", "N");
			}
			
			if("dreameon".equals(sysId)) {
				//학교 및 행정기관 리스트 조회
				String delSysList= "sample|sample1|sample2|sample3|sample4|sample5|"
									+ "jschool01|jschool02|jschool03|jschool04|jschool05|jschool06|jschool07|jschool08|jschool09|jschool10|jschool11|jschool12|jschool13|jschool14|jschool15|jschool16|jschool17|jschool18|jschool19|jschool20|jschool21|jschool22|jschool23|jschool24|jschool25|jschool26|jschool27|jschool28|jschool29|jschool30|jschool31|jschool32|jschool33|jschool34|jschool35|jschool36|jschool37|jschool38|jschool39|jschool40|"
									+ "cschool01|cschool02|cschool03|cschool04|cschool05|cschool06|cschool07|cschool08|cschool09|cschool10|cschool11|cschool12|cschool13|cschool14|cschool15|cschool16|cschool17|cschool18|cschool19|cschool20|cschool21|cschool22|cschool23|cschool24|cschool25|cschool26|cschool27|cschool28|cschool29|cschool30|cschool31|cschool32|cschool33|cschool34|cschool35|cschool36|cschool37|cschool38|cschool39|cschool40|"
									+ "gn-p|schl|dreameon|help|school";
				String[] delSysListArr =  delSysList.split("\\|");
				List delInsttSysList = new ArrayList();
				for(String sys_id : delSysListArr) {
					delInsttSysList.add(sys_id);
				}
				paramMap.put("delInsttSysList", delInsttSysList);
				List schInsttList = commonService.selectList("sch_sm_sys.selectInsttSmList", paramMap.getMap());
				model.addAttribute("schInsttList", schInsttList);
				List orgInsttList = commonService.selectList("sch_sm_sys.selectOrgInsttSmList", paramMap.getMap());
				model.addAttribute("orgInsttList", orgInsttList);

				List<Map<String, Object>> nttData = new ArrayList<>();
				Map portalInfo = commonService.selectMap("sch_sm_portalnotice.selectPortalNoticeInfo", paramMap.getMap());
				if(portalInfo.get("noticeBbsId") != null && portalInfo.get("noticeBbsId") != "") {
					List noticeList = selectNttList(portalInfo.get("noticeMenuId").toString(),portalInfo.get("noticeBbsId").toString(), "BASIC", "4");
					for (int n = 0; n < noticeList.size(); n++) {
					    Map<String, Object> row = (Map<String, Object>) noticeList.get(n);
					    row.put("sysId", sysInfo.get("sysId"));
					    row.put("sysNm", sysInfo.get("sysNm"));
					    row.put("sysDomn", sysInfo.get("sysDomn"));
					    row.put("bbsId", portalInfo.get("noticeBbsId"));
					    row.put("menuId", portalInfo.get("noticeMenuId"));
	                    String ymd   = toYMD(str(row.get("regDt")));     // yyyy.mm.dd
					    row.put("regDt", ymd);
					    row.put("isNew", Integer.parseInt(UtilsCalendar.getAddDate(ymd.replaceAll("\\.", "/"),2).replaceAll("/", "")) < Integer.parseInt(UtilsCalendar.getDate().replaceAll("/", "")));
					}
					model.addAttribute("noticeList", noticeList);
				}
				
				//자주찾는 서비스 조회
				List schBsBkmkSrvcList = commonService.selectList("sch_bs_bsmk_srvc.selectBsBsmkSrvcList", paramMap.getMap());
				model.addAttribute("schBsBkmkSrvcList", schBsBkmkSrvcList);

				//POPUP ZONE (알림판)
				paramMap.put("popupTy", "Z");
				paramMap.put("popupOrdr","Y");
				List popOrdrList = commonService.selectList("sch_pm_popup.selectPopupListBySysId", paramMap.getMap());
				model.addAttribute("popZList",popOrdrList);
			}
			else if("help".equals(sysId)) {
				HttpSession session = request.getSession();
				Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
				String mberId = "";
				if(userInfo != null) {
					mberId = userInfo.get("mberId").toString();
				}
				boolean adminAuth = false;
				if (session.getAttribute("topAdminAuth") != null || session.getAttribute("agencyAdminGroup") != null || session.getAttribute("schoolAdminGroup") != null) {
					adminAuth = true;
				}
				if (!adminAuth) {
					paramMap.put("mberId", mberId);
					Map<String,Object> topAdminAuth = commonService.selectMap( "sch_mm_mber.selectTopAdminAuth", paramMap.getMap());
					session.setAttribute("topAdminAuth", topAdminAuth);
					Map<String,Object> agencyAdminGroup = commonService.selectMap( "sch_mm_mber.selectAgencyAdminGroup", paramMap.getMap());
					session.setAttribute("agencyAdminGroup", agencyAdminGroup);
					Map<String,Object> schoolAdminGroup = commonService.selectMap( "sch_mm_mber.selectSchoolAdminGroup", paramMap.getMap());
					session.setAttribute("schoolAdminGroup", schoolAdminGroup);
				}
				
				//260318 행정 부서ID(m_****)은 권한 부여 하지 않음
				if (session.getAttribute("hmpgMngYn") == null && !(mberId.indexOf("m_") > -1)) {
        			Map<String, Object> resultMap = null;
        			try {
        		    	//행정관리자인지 여부 체크 API
        	         	String mberNm = "";
        	         	if(userInfo != null) {
        	         	mberId = userInfo.get("mberId").toString();
        	         	mberNm = userInfo.get("mberNm").toString();
        	         	String action = request.getRequestURI();
        	         	resultMap = orgApiUtil.chkHmpgMng(action, mberId);
        	         	String resultAt = Objects.toString(resultMap.get("hmpgMngYn"), "N");
        	         	session.setAttribute("hmpgMngYn", resultAt);
        	         	if("Y".equals(resultAt)) { //행정관리자 테스트 중
        	         		paramMap.put("mberId", mberId);
        	         		paramMap.put("mberNm", mberNm);
        	         		paramMap.put("mberPassword", "");
    		    			int helpGroupCount = (Integer) commonService.selectObject("sch_lo_login.selectHelpGroup", paramMap.getMap());
    		    			if(helpGroupCount == 0) {
    			    			CommonMap chkMap = new CommonMap();
    							chkMap.put("banId", paramMap.get("mberId"));
    							chkMap.put("sysId", sysId);
    							int banMberCo = (int)commonService.selectObject("sch_mm_mber.selectBanMberCo", chkMap.getMap());
    							if(banMberCo < 1) {
    			    			Map<String,Object> chkMberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", paramMap.getMap());
    			    			paramMap.put("mberPassword", CommonUtil.encryptSha((String)paramMap.get("mberPassword")));
    			    			paramMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
    			    				//사용자 정보 등록
    			    			if(chkMberInfo == null) {
    			    				commonService.insertQuery("sch_sb_sbscrb.insertMberInfo", paramMap.getMap());
    			    			}
    			    			//개인정보 제공동의 설정
    			    			paramMap.put("agreAt", "Y");
    							//회원 승인 여부 설정 : 관리자 승인 필요
    			    			paramMap.put("mberTy", "8");
    			    			paramMap.put("confmYn", "Y");
    			    			paramMap.put("confmMberNm", "SYSTEM");
    			    			paramMap.put("confmMberId", "SYSTEM");
    			    			paramMap.put("insttTy", "S");
    			    			paramMap.put("insttNm", "지원센터");
    			    			paramMap.put("insttCode", "GNS10000000");
    			    			paramMap.put("sklstfTy", "1");
    			    			paramMap.put("clsf", null);
    			    			paramMap.put("dept", null);
    			    			paramMap.put("prtctorNm", null);
    			    			paramMap.put("stdntNo", null);
    							Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfos",paramMap.getMap());
    							if ( mberTyInfo == null ){
    								//사용자 구분 등록
    								commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", paramMap.getMap());
    								
    								/** 이력등록 시작 */
    								//이력정보 설정
    								paramMap.put("histUsid", paramMap.get("mberId"));
    								paramMap.put("histUsnm", paramMap.get("mberNm"));
    								paramMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
    								paramMap.put("agreAt", "Y");
    								paramMap.put("histTy", "I");
    								paramMap.put("conectIp", paramMap.get("histUsip"));
    								
    								//회원 접속이력 ip 조회
    								//오늘날짜로 조회
    								Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", paramMap.getMap());
    								
    								//오늘 접속이력이 없을시 사용자접속통계조회
    								if(loginInfo == null){
    									loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", paramMap.getMap());
    								}
    								
    								if(loginInfo != null){
    									String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
    									paramMap.put("conectDt", conectDt);
    								}
    								
    								//사용자 관리 이력 등록
    								commonService.insertQuery("sch_mb_mberhist.insertMberHist", paramMap.getMap());
    								
    								//개인정보동의 내역 이력 등록
    								commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", paramMap.getMap());
    								
    								paramMap.put("resultAt", "Y");
    							}
    							}
    		    				commonService.insertQuery("sch_lo_login.insertHelpGroup", paramMap.getMap());
    		    			}
    		    			if(helpGroupCount == 1) {
    		    				Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfos",paramMap.getMap());
    		    				if ( mberTyInfo == null ){
    		    					//개인정보 제공동의 설정
        			    			paramMap.put("agreAt", "Y");
        							//회원 승인 여부 설정 : 관리자 승인 필요
        			    			paramMap.put("mberTy", "8");
        			    			paramMap.put("confmYn", "Y");
        			    			paramMap.put("confmMberNm", "SYSTEM");
        			    			paramMap.put("confmMberId", "SYSTEM");
        			    			paramMap.put("insttTy", "S");
        			    			paramMap.put("insttNm", "지원센터");
        			    			paramMap.put("insttCode", "GNS10000000");
        			    			paramMap.put("sklstfTy", "1");
        			    			paramMap.put("clsf", null);
        			    			paramMap.put("dept", null);
        			    			paramMap.put("prtctorNm", null);
        			    			paramMap.put("stdntNo", null);
    								//사용자 구분 등록
    								commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", paramMap.getMap());
    								
    								/** 이력등록 시작 */
    								//이력정보 설정
    								paramMap.put("histUsid", paramMap.get("mberId"));
    								paramMap.put("histUsnm", paramMap.get("mberNm"));
    								paramMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
    								paramMap.put("agreAt", "Y");
    								paramMap.put("histTy", "I");
    								paramMap.put("conectIp", paramMap.get("histUsip"));
    								
    								//회원 접속이력 ip 조회
    								//오늘날짜로 조회
    								Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", paramMap.getMap());
    								
    								//오늘 접속이력이 없을시 사용자접속통계조회
    								if(loginInfo == null){
    									loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", paramMap.getMap());
    								}
    								
    								if(loginInfo != null){
    									String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
    									paramMap.put("conectDt", conectDt);
    								}
    								
    								//사용자 관리 이력 등록
    								commonService.insertQuery("sch_mb_mberhist.insertMberHist", paramMap.getMap());
    								
    								//개인정보동의 내역 이력 등록
    								commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", paramMap.getMap());
    								
    								paramMap.put("resultAt", "Y");
    							}
    		    			}
    		    		}
        	         	}
                 	} catch (NullPointerException e) {
                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
                 	} catch (Exception e) {
                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
                 	}
        		}
			}
			//웹빌더일 경우 intor.do 이동 및 위젯 리스트 조회 불필요
			else if(!"Y".equals(webUseAt)) {
				Map introInfo = commonService.selectMap("sch_it_intro.selectIntroInfo", paramMap.getMap());
				
				String introAt = AddonUtil.nvlEmpty(""+sysInfo.get("introAt"));
				boolean mobileAt = AddonUtil.getMobileAt(request);
				HttpSession session = request.getSession();
				String intrSeId = (String) session.getAttribute("introSession");
				String reSeId = session.getId();
				
				if(mobileAt && introAt.equals("Y") && !introInfo.isEmpty()  && !reSeId.equals(intrSeId) ){
					session.setAttribute("introSession", reSeId);
					return "redirect:/"+sysId+"/intro.do";
				}			
				
				
				// 시스템 위젯 리스트
				List widgList = commonService.selectList("sch_tm_sys_widg.selectSysWidgUseListBySysId", paramMap.getMap());
				
				if(widgList != null){
					for(int idx=0; idx<widgList.size(); idx++){
						
						Map widgInfo = (Map)widgList.get(idx);
						if(widgInfo != null){
							model.addAttribute("RSwidgInfo"+widgInfo.get("sysWidgId"), widgInfo);
							model.addAttribute("widgDiv"+widgInfo.get("sysWidgId")+"Url", widgInfo.get("widgUrl"));
							
							// 시스템 위젯 상세 리스트  
							Map tmpMap = new HashMap();
							tmpMap.put("sysWidgDetailSttus", "Y");
							tmpMap.put("sysWidgSn", widgInfo.get("sysWidgSn"));
							Object widgCo = widgInfo.get("widgCo");
							// 다건 위젯인경우
							if(widgCo != null && Integer.parseInt(widgCo.toString()) > 1){
								
								model.addAttribute("RSwidgInfoCo"+widgInfo.get("sysWidgId"), widgCo.toString());
								List widgDetailList = commonService.selectList("sch_tm_sys_widg.selectSysWidgDetailList", tmpMap);
								if(widgDetailList != null){
									model.addAttribute("RSwidgDetailList"+widgInfo.get("sysWidgId"), widgDetailList);
									for(int wdIdx=0; wdIdx<widgDetailList.size(); wdIdx++){
										Map widgDetailInfo = (Map)widgDetailList.get(wdIdx);
										if(widgDetailInfo != null){
											model.addAttribute("RSwidgDetailInfo"+widgInfo.get("sysWidgDetailSn"), widgDetailInfo);
											String sysWidgTy = ""+widgInfo.get("sysWidgTy");
											
											// 게시판일경우
											if(sysWidgTy.equals("BBS") ){
												String sysWidgBbsTy = AddonUtil.nvlEmpty(""+widgDetailInfo.get("sysWidgBbsTy"));
												//모아보기일경우
												if(sysWidgBbsTy.equals("COLCT")){
													Object menuId = AddonUtil.nvlEmpty(""+widgDetailInfo.get("menuId"));
													if(menuId !=null && !menuId.toString().equals("0")){
														List nttList = selectColctList(sysId,widgDetailInfo.get("sysWidgDetailCo").toString());
														model.addAttribute("RSnttList"+widgDetailInfo.get("sysWidgDetailSn"), nttList);
													}
												}else{
													Object bbsId = widgDetailInfo.get("bbsId");
													Object menuId = AddonUtil.nvlEmpty(""+widgDetailInfo.get("menuId"));
													if(bbsId != null && !bbsId.toString().equals("0")){
														List nttList = selectNttList(menuId.toString(), bbsId.toString(), widgDetailInfo.get("sysWidgDetailTy").toString(), widgDetailInfo.get("sysWidgDetailCo").toString());
														if(nttList != null){
															model.addAttribute("RSnttList"+widgDetailInfo.get("sysWidgDetailSn"), nttList);
														}
													}
												}
												// 식단표일경우	
											} else if (sysWidgTy.equals("DIET")){
												List dietList = selectDietList(sysId);
												if(dietList != null && dietList.size() >0){
													model.addAttribute("RSdietList"+widgDetailInfo.get("sysWidgDetailSn"), dietList);
												}else{
													Map dataInfo = new HashMap();
													dataInfo.put("dietOrdr", "1");
													dataInfo.put("dietCn", "오늘의 식단 데이터가 없습니다.");
													if (dietList != null && dataInfo != null) {
													    dietList.add(dataInfo);
													}
													model.addAttribute("RSdietList"+widgDetailInfo.get("sysWidgDetailSn"), dietList);
												}
												// 팝업일경우	
											} else if (sysWidgTy.equals("POPUP")){
												paramMap.put("sysId", sysId);
												paramMap.put("popupTy", "Z");
												List popList = commonService.selectList("sch_pm_popup.selectPopupListBySysId", paramMap.getMap());
												if(popList != null){
													Map popInfo = new HashMap();
													String cnrsAt = "";
													String cnrsTargetSysId ="";
													String cnrsTargetPopupSn ="";
													String urlTemp = "";
													for(int i=0; i<popList.size();i++){
														popInfo = (Map) popList.get(i);
														cnrsAt = AddonUtil.nvlEmpty((String)popInfo.get("cnrsAt"));
														cnrsTargetSysId = AddonUtil.nvlEmpty((String)popInfo.get("cnrsTargetSysId"));
														cnrsTargetPopupSn = AddonUtil.nvlEmpty((String)popInfo.get("cnrsTargetPopupSn"));
														if(cnrsAt.equals("Y") && !cnrsTargetSysId.equals("") && !cnrsTargetPopupSn.equals("")){
															urlTemp = "javascript:layerPopupAct('"+cnrsTargetSysId+"','"+cnrsTargetPopupSn+"');";
															popInfo.put("url", urlTemp);
														}
														popList.set(i, popInfo);
														popInfo = new HashMap();
													}
													
													model.addAttribute("RSpopList"+widgDetailInfo.get("sysWidgDetailSn"), popList);
												}
											}
										}
									}
								}
								// 단건 위젯일경우	
							} else {
								
								model.addAttribute("RSwidgInfoCo"+widgInfo.get("sysWidgId"), "1");
								Map widgDetailInfo = commonService.selectMap("sch_tm_sys_widg.selectSysWidgDetailList", tmpMap);
								if(widgDetailInfo != null){
									model.addAttribute("RSwidgDetailInfo"+widgInfo.get("sysWidgId"), widgDetailInfo);
									String sysWidgTy = ""+widgInfo.get("sysWidgTy");
									// 게시판일경우
									if(sysWidgTy.equals("BBS")){
										
										String sysWidgBbsTy = AddonUtil.nvlEmpty(""+widgDetailInfo.get("sysWidgBbsTy"));
										//모아보기일경우
										if(sysWidgBbsTy.equals("COLCT")){
											Object menuId = AddonUtil.nvlEmpty(""+widgDetailInfo.get("menuId"));
											if(menuId !=null && !menuId.toString().equals("0")){
												List nttList = selectColctList(sysId,widgDetailInfo.get("sysWidgDetailCo").toString());
												model.addAttribute("RSnttList"+widgDetailInfo.get("sysWidgDetailSn"), nttList);
											}
										}else {
											Object bbsId = widgDetailInfo.get("bbsId");
											Object menuId = AddonUtil.nvlEmpty(""+widgDetailInfo.get("menuId"));
											if(bbsId != null && !bbsId.toString().equals("0")){
												List nttList = selectNttList(menuId.toString(),bbsId.toString(), widgDetailInfo.get("sysWidgDetailTy").toString(), widgDetailInfo.get("sysWidgDetailCo").toString());
												if(nttList != null){
													model.addAttribute("RSnttList"+widgDetailInfo.get("sysWidgDetailSn"), nttList);
												}
											}
										}
										// 식단표일경우	
									} else if (sysWidgTy.equals("DIET")){
										
										List dietList = selectDietList(sysId);
										if(dietList != null && dietList.size() >0){
											model.addAttribute("RSdietList"+widgDetailInfo.get("sysWidgDetailSn"), dietList);
											
										}else{
											Map dataInfo = new HashMap();
											dataInfo.put("dietOrdr", "1");
											dataInfo.put("dietCn", "오늘의 식단 데이터가 없습니다.");
											if (dietList != null && dataInfo != null) {
											    dietList.add(dataInfo);
											}
											model.addAttribute("RSdietList"+widgDetailInfo.get("sysWidgDetailSn"), dietList);
										}
										// 팝업일경우	
									} else if (sysWidgTy.equals("POPUP")){
										paramMap.put("sysId", sysId);
										paramMap.put("popupTy", "Z");
										List popList = commonService.selectList("sch_pm_popup.selectPopupListBySysId", paramMap.getMap());
										if(popList != null){
											Map popInfo = new HashMap();
											String cnrsAt = "";
											String cnrsTargetSysId ="";
											String cnrsTargetPopupSn ="";
											String urlTemp = "";
											for(int i=0; i<popList.size();i++){
												popInfo = (Map) popList.get(i);
												cnrsAt = AddonUtil.nvlEmpty((String)popInfo.get("cnrsAt"));
												cnrsTargetSysId = AddonUtil.nvlEmpty((String)popInfo.get("cnrsTargetSysId"));
												cnrsTargetPopupSn = AddonUtil.nvlEmpty((String)popInfo.get("cnrsTargetPopupSn"));
												if(cnrsAt.equals("Y") && !cnrsTargetPopupSn.equals("")){
													urlTemp = "javascript:layerPopupAct('"+sysId+"','"+cnrsTargetPopupSn+"')";
													popInfo.put("url", urlTemp);
													popList.set(i, popInfo);
												}
												popInfo = new HashMap();
											}
											
											model.addAttribute("RSpopList"+widgDetailInfo.get("sysWidgDetailSn"), popList);
										}
									}
								}
							}
							
						}
					}
				}
				
			}
			
			/** 팝업 호출 시작 */
			paramMap.put("sysId", sysId);
			//팝업 호출 여부 
			Map popCallAt = commonService.selectMap("sch_pm_popup.selectPopCallInfo", paramMap.getMap());
			model.addAttribute("popCallAt", popCallAt);
			
			//팝업 데이터 호출  
			paramMap.put("popupTy", "N");
			paramMap.put("popupOrdr","Y");
			List popOrdrList = commonService.selectList("sch_pm_popup.selectPopupListBySysId", paramMap.getMap());
			paramMap.put("popupOrdr","");
			List popList = commonService.selectList("sch_pm_popup.selectPopupListBySysId", paramMap.getMap());
			
			List newPopList = new ArrayList();
			List pList = new ArrayList();
			for(int idx=0; popList!=null && idx<popList.size(); idx++){
				Map pop = (Map)popList.get(idx);
				if(pop.get("atchmnflId")!=null){
					String atchmnflId = pop.get("atchmnflId").toString();
					paramMap.put("fileGrpKey", atchmnflId);
					List atchFileList = commonService.selectList("sch_cmm_file.fileList", paramMap.getMap());
					pop.put("atchFileList", atchFileList);
				}
				if(pop.get("popupCn")!=null){
					pop.put("popupCn", WebFilterUtil.getSecReverseTxt(pop.get("popupCn").toString()));
				}
				//String = pop.get("popupCall").toString();
				if(AddonUtil.nvlEmpty(pop.get("popcall")+"").equals("L") || AddonUtil.nvlEmpty(pop.get("popcall")+"").equals("") ){//리스트인경우
					pList.add(pop);
				}
				
				newPopList.add(pop);
			}
			model.addAttribute("popOrdrList",popOrdrList);
			model.addAttribute("popNList",newPopList);
			model.addAttribute("popListCnt",newPopList.size());
			model.addAttribute("onlyPopupList",pList);
			model.addAttribute("onlyPopupListCnt",popList.size());
			model.addAttribute("popupListOpencheck","P");
			String sysPopupCall = AddonUtil.nvlEmpty(""+sysInfo.get("sysPopupCall"));
			if(sysPopupCall == null || sysPopupCall.equals("")){
				sysPopupCall ="L";
			}
			model.addAttribute("sysPopupCall",sysPopupCall);
			/** 팝업 호출 종료 */
			
			//시간표 호출
			String schdulPopupCall = AddonUtil.nvlEmpty(""+sysInfo.get("schdulPopupCall"));
			List schdulExistClasList = null;
		    paramMap.put("clasGradeCode",null);
		    paramMap.put("clasNm",null);
		    paramMap.put("schdulExistClas","Y");
			try {
				schdulExistClasList = commonService.selectList("sch_sm_schdul.selectClasCode", paramMap.getMap());
			} catch (IOException | SQLException e) {
				CommonLog.debug(e, this.getClass(), "mainAction-sch_sm_schdul.selectClasCode");
			}
			model.addAttribute("schdulExistClasList",schdulExistClasList);
			model.addAttribute("schdulPopupCall",schdulPopupCall);
			
			// 배너리스트 조회
			List bannerList = commonService.selectList("sch_ba_banner.selectBannerListBySysId", paramMap.getMap());
			
			List newBannList = new ArrayList();
			for(int idx=0; bannerList!=null && idx<bannerList.size(); idx++){
				Map banner = (Map)bannerList.get(idx);
				if(banner.get("atchmnflId")!=null){
					String atchmnflId = banner.get("atchmnflId").toString();
					paramMap.put("fileGrpKey", atchmnflId);;
					List atchFileList = commonService.selectList("sch_cmm_file.fileList", paramMap.getMap());
					banner.put("atchFileList", atchFileList);
				}
				if(banner.get("bannerCn")!=null){
					banner.put("bannerCn", WebFilterUtil.getSecReverseTxt(banner.get("bannerCn").toString()));
					banner.put("bannerCnClean",stripHtml(banner.get("bannerCn").toString()));
				}
				newBannList.add(banner);
			}
			model.addAttribute("bannList",newBannList);
			
            if(sysId.equals("help")){
				//학교 및 행정기관 리스트 조회
				String delSysList= "sample|sample1|sample2|sample3|sample4|sample5|"
									+ "jschool01|jschool02|jschool03|jschool04|jschool05|jschool06|jschool07|jschool08|jschool09|jschool10|jschool11|jschool12|jschool13|jschool14|jschool15|jschool16|jschool17|jschool18|jschool19|jschool20|jschool21|jschool22|jschool23|jschool24|jschool25|jschool26|jschool27|jschool28|jschool29|jschool30|jschool31|jschool32|jschool33|jschool34|jschool35|jschool36|jschool37|jschool38|jschool39|jschool40|"
									+ "cschool01|cschool02|cschool03|cschool04|cschool05|cschool06|cschool07|cschool08|cschool09|cschool10|cschool11|cschool12|cschool13|cschool14|cschool15|cschool16|cschool17|cschool18|cschool19|cschool20|cschool21|cschool22|cschool23|cschool24|cschool25|cschool26|cschool27|cschool28|cschool29|cschool30|cschool31|cschool32|cschool33|cschool34|cschool35|cschool36|cschool37|cschool38|cschool39|cschool40|"
									+ "gn-p|schl|dreameon|help|school";
				String[] delSysListArr =  delSysList.split("\\|");
				List delInsttSysList = new ArrayList();
				for(String sys_id : delSysListArr) {
					delInsttSysList.add(sys_id);
				}
				paramMap.put("delInsttSysList", delInsttSysList);
				List schInsttList = commonService.selectList("sch_sm_sys.selectInsttSmList", paramMap.getMap());
				model.addAttribute("schInsttList", schInsttList);
				List orgInsttList = commonService.selectList("sch_sm_sys.selectOrgInsttSmList", paramMap.getMap());
				model.addAttribute("orgInsttList", orgInsttList);
//				2026 01 30 지도기능 변경으로 주석처리				
//            	if(paramMap.get("searchType1") != null){
//            		paramMap.put("bsisInsttCode", paramMap.get("searchType1"));
//            	}
//            	if(paramMap.get("searchType2") != null){
//            		paramMap.put("insttGrad", paramMap.get("searchType2"));
//            	}
//            	    	
//            	model.addAttribute("retMap", paramMap.getMap());
//
//            	Map schoolMapCount = commonService.selectMap("sch_sm_school_map.schoolMapCount", paramMap.getMap());
//            	model.addAttribute("schoolMapCount",schoolMapCount);
//            	List schoolMapBsisCount = commonService.selectList("sch_sm_school_map.schoolMapBsisCount", paramMap.getMap());
//            	model.addAttribute("schoolMapBsisCount",schoolMapBsisCount);
            	
            	String bbsId = "904";
            	String bbsType = "";
            	String bbsViewCount = "5";
            	String newTag = "";
            	List nttList = selectNttList("" , bbsId, bbsType, bbsViewCount);
            	
            	paramMap.put("bbsId", bbsId);
            	
            	Map bbsInfo = (Map) commonService.selectObject("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
            	
            	if(nttList != null){
            		for(int idx2=0; nttList!=null && idx2<nttList.size(); idx2++){
            			Map ntt = (Map)nttList.get(idx2);
            			newTag = "";
            			if(ntt.get("nttCn") != null){
            				String nttCn = ntt.get("nttCn").toString();
            				nttCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(nttCn));
            				ntt.remove("nttCn");
            				ntt.put("nttCn", nttCn);
            			}
     	                 // new 태그 부착 체크
     	                 if ( ntt.get("regDt") != null && ntt.get("regDt") != "" ) {
     	                     String strRegDt = (String) ntt.get("regDate");
     	                     int iNewHours =  Integer.parseInt(""+bbsInfo.get("newNttNtcnHour"));
     	                     if(AddonUtil.getTimeInterval(AddonUtil.getDateH(), strRegDt) <= iNewHours){
     	                    	 newTag = "<b class=\"btn_S btn_blue\">새글</b>";
     	                     }
     	                    ntt.put("newTag", newTag);
     	                 }
     	                 
            		}
            		model.addAttribute("helpmininttList1", nttList);
            	}
            	
            	bbsId = "915";
             	bbsType = "";
             	bbsViewCount = "5";
             	nttList = selectNttList("",bbsId, bbsType, bbsViewCount);
             	if(nttList != null){
             		for(int idx2=0; nttList!=null && idx2<nttList.size(); idx2++){
             			Map ntt = (Map)nttList.get(idx2);
             			if(ntt.get("nttCn") != null){
             				String nttCn = ntt.get("nttCn").toString();
             				nttCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(nttCn));
             				ntt.remove("nttCn");
             				ntt.put("nttCn", nttCn);
             			}
             		}
             		model.addAttribute("helpmininttList2", nttList);
            	}
            	bbsId = "942";
             	bbsType = "";
             	bbsViewCount = "5";
             	nttList = selectNttList("",bbsId, bbsType, bbsViewCount);
             	paramMap.put("bbsId", bbsId);
            	bbsInfo = (Map) commonService.selectObject("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
             	if(nttList != null){
             		for(int idx2=0; nttList!=null && idx2<nttList.size(); idx2++){
             			Map ntt = (Map)nttList.get(idx2);
             			newTag = "";
             			if(ntt.get("nttCn") != null){
             				String nttCn = ntt.get("nttCn").toString();
             				nttCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(nttCn));
             				ntt.remove("nttCn");
             				ntt.put("nttCn", nttCn);
             			}
             			  // new 태그 부착 체크
    	                 if ( ntt.get("regDt") != null && ntt.get("regDt") != "" ) {
    	                     String strRegDt = (String) ntt.get("regDate");
    	                     int iNewHours =  Integer.parseInt(""+bbsInfo.get("newNttNtcnHour"));
    	                     if(AddonUtil.getTimeInterval(AddonUtil.getDateH(), strRegDt) <= iNewHours){
    	                    	 newTag = "<b class=\"btn_S btn_blue\">새글</b>";
    	                     }
    	                    ntt.put("newTag", newTag);
    	                 }
             		}
             		model.addAttribute("helpmininttList3", nttList);
            	}
            }
            
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "mainAction");
		} 
		
		//일정데이터가져오기
		Calendar calendar = Calendar.getInstance();
		int yearData = calendar.get(calendar.YEAR);
		int monthData = calendar.get(calendar.MONTH)+1;
		int lastDayData = calendar.getMaximum(Calendar.DAY_OF_MONTH);
		HashMap dateMapObj = new HashMap();
		dateMapObj.put("year",yearData);
		dateMapObj.put("month",monthData);
		model.addAttribute("dateMap",dateMapObj);
		model.addAttribute("today", toYMD(UtilsCalendar.getDate()));
		
		return CommonUtil.getMainLayoutPathBySysID(request, sysId);
	}
	
	/**
	 * 모아보기 데이터 조회
	 * @param sysId
	 * @param rowCo
	 * @return
	 */
	protected List selectColctList(String sysId,String rowCo){
		List retList = new ArrayList<>();
		List nttList = new ArrayList<>();
		Map nttInfo = null;
		String nttInfoCn  = "";
		Map tmpMap = new HashMap();
		List bbsList = new ArrayList<>();
		try{
			tmpMap.put("sysId", sysId);
			tmpMap.put("useAt", "Y");
			tmpMap.put("bbsColctPd", "7");
			tmpMap.put("selColctTy","BBS");
			tmpMap.put("rowCo",rowCo);
		List colctMangeList = commonService.selectList("sch_co_colct.selectColctManageList", tmpMap);
    	if(colctMangeList.size()>0){
	    	Map colctPdInfo  = commonService.selectMap("sch_co_colct.selectColctPdInfo", tmpMap);
	    	if(colctPdInfo != null){
	    		tmpMap.put("bbsColctPd", Integer.parseInt(colctPdInfo.get("bbsColctPd").toString())*7);
	    	}
	    	for(int i=0; i<colctMangeList.size(); i++){
	    		Map colctBbsMap = (Map) colctMangeList.get(i);
	    		if(colctBbsMap.get("colctTy").equals("BBS") ){
	    			bbsList.add(colctBbsMap.get("bbsId"));
	    			tmpMap.put("bbsList", bbsList);
	    		}
	    	}
	    	retList = commonService.selectList("sch_co_colct.selelctMainColctList", tmpMap);
			if(retList !=null){
				for(int i=0; i<retList.size(); i++){
					nttInfo = (Map) retList.get(i);
					if(!AddonUtil.nvlEmpty((String)nttInfo.get("nttCn")).equals("")){
						nttInfoCn = (String) nttInfo.get("nttCn");
					}
					nttInfoCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(nttInfoCn));
					nttInfo.put("nttCn", nttInfoCn);
					nttList.add(nttInfo);
				}
			}
    	}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttList");
		} 
		return nttList;
	}
	
	/**
	 * 게시판 데이터 조회
	 * @param menuId
	 * @param bbsId
	 * @param bbsTy
	 * @param rowCo
	 * @return
	 */
	protected List selectNttList(String menuId,String bbsId, String bbsTy, String rowCo){
		List retList = null;
		List nttList = new ArrayList<>();
		Map nttInfo = null;
		String nttInfoCn  = "";
		int nttCnLength = 30;
		if(bbsTy == null){
			bbsTy = "BASIC";
		}
		if(rowCo == null){
			rowCo = "5";
		}
		if(bbsId == null){
			return null;
		}
		try {
			String sqlId = "sch_na_ntt.selectNttNormalMiniList";
			// 꿈이온 메인게시판 예외처리
			if(bbsId.equals("6000001")) {
				sqlId = "sch_na_ntt.selectNttNormalMiniList2";
			}
			Map tmpMap = new HashMap();
			tmpMap.put("bbsId", bbsId);
			tmpMap.put("rowCo", rowCo);
			
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", tmpMap);
			
			if (bbsInfo != null){
				String ntcePdEstbsAt = AddonUtil.nvlEmpty(bbsInfo.get("ntcePdEstbsAt")+"");
				tmpMap.put("ntcePdEstbsAt",ntcePdEstbsAt);
			}
			
			if(bbsTy.equals("PIC")){
				sqlId = "sch_na_ntt.selectNttPicMiniList";
			} else if(bbsTy.equals("GAL")){
				sqlId = "sch_na_ntt.selectNttGalMiniList";
			}else if (bbsTy.equals("VOD")){
				sqlId = "sch_na_ntt.selectNttVodMiniList";
			}else if (bbsTy.equals("NEWS")){
				sqlId = "sch_na_ntt.selectNttNewsMiniList";
			}
			retList = commonService.selectList(sqlId, tmpMap);
			if(retList !=null){
				for(int i=0; i<retList.size(); i++){
					nttInfo = (Map) retList.get(i);
					if(!AddonUtil.nvlEmpty((String)nttInfo.get("nttCn")).equals("")){
						nttInfoCn = (String) nttInfo.get("nttCn");
					}
					if(nttInfo.get("flpth") == null) {
						nttInfo.put("flpth", "/images/sch/co/na/noImg.gif");
					}
/*					if(nttInfo.get("editrUseAt").equals("Y")){
						nttInfoCn = WebFilterUtil.getSecReverseTxt(nttInfoCn);
					}else{
						nttInfoCn = CommonUtil.getTextareaPrint(nttInfoCn);
					}*/
					nttInfoCn = AddonUtil.clean(WebFilterUtil.getSecReverseTxt(nttInfoCn));
					nttInfo.put("nttCn", nttInfoCn);
					if(bbsTy.equals("BASIC")){
						nttInfo.put("menuId", menuId);
					}
					nttList.add(nttInfo);
				}
			}
			// 자원해제
			//tmpMap.clear();
			//tmpMap = null;
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttList");
		} 
		return nttList;
	}
		
	/**
	 * 식단 리스트 조회
	 * @param sysId
	 * @return
	 */
	protected List selectDietList(String sysId){
		List retList = null;
		if(sysId == null){
			return null;
		}
		try {
			Map tmpMap = new HashMap();
			tmpMap.put("sysId", sysId);
			retList = commonService.selectList("sch_di_diet.selectDietTodayListBySysId", tmpMap);
			// 자원해제
			//tmpMap.clear();
			//tmpMap = null;
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectDietList");
		} 
		return retList;
	}
	
	public String subAction(HttpServletRequest request, CommonMap map, @PathVariable("ctx") String sysId, ModelMap model) throws Exception{
		
		String ret = (String)map.get("ci");
		
		model.addAttribute("content", "nfu/sch/la/isptc/sub/"+ret+".jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	
	public void selectLayerPopupInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap){
		
	    //모바일 유무 	
		String mobileAt = CommonUtil.getOs(request);
		
		Map popupInfo = null;
		PrintWriter out = null;
		try {
			commonMap.put("sysId", sysID);
			popupInfo = commonService.selectMap("sch_pm_popup.selectPopupInfo", commonMap.getMap());
			if(popupInfo.get("atchmnflId")!=null){
				String atchmnflId = popupInfo.get("atchmnflId").toString();
				commonMap.put("fileGrpKey", atchmnflId);
				List atchFileList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
				popupInfo.put("atchFileList", atchFileList);
			}
			if(popupInfo.get("imageId")!=null){
				commonMap.put("fileId", popupInfo.get("imageId"));
				Map fileInfo = commonService.selectMap("sch_cmm_file.selectFileInfo", commonMap.getMap());
				if(fileInfo !=null){
					popupInfo.put("fileStreCours", fileInfo.get("filePath"));
				}
			}
			if(popupInfo.get("popupCn")!=null){
				popupInfo.put("popupCn", WebFilterUtil.getSecReverseTxt(popupInfo.get("popupCn").toString()));
			}
			
			if(mobileAt.equals("Android") || mobileAt.equals("iOS") || mobileAt.equals("etc")){
				popupInfo.put("mobileAt", "Y");
			}else{
				popupInfo.put("mobileAt", "N");
			}
			
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(popupInfo);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException | SQLException e) {
			CommonLog.debug(e, this.getClass(), "selectNttInfo");
		} finally {
			out.flush();
			out.close();
		}
		
	}
	
	public String introAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model) {

		
		String returnPage = "";
		try {
			paramMap.put("sysId", sysId);
			Map sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap.getMap());
			if(sysInfo !=null){
				//DB로 조회한 sysInfo를 사용 안하는 이유?
				//CommonUtil에서 세션 sysInfo의 webUseAt으로 layout jsp 분기처리 -> 관리자가 웹빌더 사용유무를 변경하면 브라우저 종료 등을 해야 반영되기 때문에 동일하게 처리
				@SuppressWarnings("unchecked")
				Map<String, Object> sessionSysInfo = (Map<String, Object>)SystemSchSessionInfo.getSessionSysInfo(request, sysId);
				
				//웹빌더의 경우 main.do로 리다이렉트
				if(sessionSysInfo != null && "Y".equals(sessionSysInfo.get("webUseAt"))) {
					return "redirect:/"+sysId+"/main.do";
				}
				
				request.setAttribute("sysInfo", sysInfo);
				Map introInfo = commonService.selectMap("sch_it_intro.selectIntroInfo", paramMap.getMap());
				if((sysInfo.get("introAt") != null && !sysInfo.get("introAt").equals("N") && introInfo !=null)) {
						returnPage = "nfu/sch/la/intro/commonIntro";
						String imgPath = AddonUtil.nvlEmpty(""+introInfo.get("imgPath"));
						
						if(imgPath.equals("")){
							imgPath =  (String) commonService.selectObject("sch_it_intro.selectMainImg", paramMap.getMap());
							introInfo.put("imgPath", imgPath);
						}			
						
						List nttList = null;
						String bbsId  ="";
						String menuId ="";
						
						List colctMangeList = commonService.selectList("sch_co_colct.selectColctManageList", paramMap.getMap());
						
						if(colctMangeList.size()>0){
							introInfo.put("nttTitle","모아보기");
							nttList = selectColctList(sysId,"5");
							menuId = (String) commonService.selectObject("sch_it_intro.selectColctMenuId", paramMap.getMap());
							introInfo.put("nttTy","colct");
						}else{
							bbsId = AddonUtil.nvlEmpty(""+introInfo.get("noticeBbsId"));
							menuId = AddonUtil.nvlEmpty(""+introInfo.get("noticeMenuId"));
							introInfo.put("nttTitle","공지사항");
							nttList = selectNttList(menuId,bbsId, "BASIC", "5");
							introInfo.put("nttTy","BBS");
						}
						introInfo.put("menuId",menuId);
						introInfo.put("bbsId",bbsId);
						introInfo.put("nttList",nttList);
						model.addAttribute("introInfo",introInfo);
						
						
						return returnPage;						
				}else{
					return "redirect:/"+sysId+"/main.do";
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[introAction] " + e.getClass().getName() + " " + e.getMessage());
		}
		
		if(returnPage.equals("")){
			return CommonUtil.getMainLayoutPathBySysID(request, sysId);
		}else{
			return returnPage;
		}
		
	}
	
    public String online(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
    	
    	return "nfu/sch/ad/qr/jsp/online";
    }
    
    public String online2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
    	
    	return "nfu/sch/ap/ol/jsp/online";
    }    

	//학교/기관 현황 엑셀 다운로드
	public String portalExcelDown(HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception{
		try {   		
			//학교 누리집 리스트
			List schInsttList = commonService.selectList("sch_sm_sys.selectInsttSmList", commonmap.getMap());
			model.addAttribute("schInsttList", schInsttList);
			List orgInsttList = commonService.selectList("sch_sm_sys.selectOrgInsttSmList", commonmap.getMap());
			model.addAttribute("orgInsttList", orgInsttList);			

	    } catch (IOException e) {
			log.debug(" RfRentFcltsManageController[excelDown] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsManageController[excelDown] SQLException : " + e.getMessage());
		}
		model.addAttribute("Map", commonmap.getMap());
		return "nfu/sch/la/dreameon/insttListExcel";
	}   
	
    /**
	 * 학교/기관 게시물 조회
	 */
	@SuppressWarnings({ "unchecked", "rawtypes" })
	public ResponseEntity<?> selectPortalNttList(HttpServletRequest request, CommonMap commonMap) {
		Map response = new HashMap<>();
		response.put("resultAt", "N");
		try {
			commonMap.put("sysId", "dreameon");
			List<Map<String, Object>> sysData = new ArrayList<>();
			Map portalInfo = commonService.selectMap("sch_sm_portalnotice.selectPortalNoticeInfo", commonMap.getMap());
			portalInfo.put("sessionYn", "N");
			sysData.add(portalInfo);
			
			HttpSession session = request.getSession(false);
			String mberId = ""; String mberSysId = ""; String mberSysNm = "";
			//세션에서 로그인한 사용자 아이디 검색
	        Enumeration<String> attributeNames = session.getAttributeNames();
	        while (attributeNames.hasMoreElements()) {
	            String attrName = attributeNames.nextElement();
	            // "_SSmberInfo_"가 포함된 세션 키만 찾기
	            if (attrName.contains("_SSmberInfo_")) {
	    			loLoginVO loginVO = null;
	            	loginVO = (loLoginVO) session.getAttribute(attrName);
	                // Map<String, Object> 형태인 경우만 리턴
	                if (loginVO != null) {
	        			mberId = loginVO.getMberId();
	                    break; // 찾으면 바로 종료
	                }
	            }
	        }
			CommonMap userMap = new CommonMap();
			userMap.put("mberId", mberId);
			//가입승인 된 학교만 조회
			userMap.put("confmChk", "Y");
			
			//가입 시스템 정보 조회 by mberId
			List userSysList = commonService.selectList("sch_sb_sbscrb.selectMberSysList", userMap.getMap()); 
			if(userSysList.size() > 0) {
				for(int i=0; i< userSysList.size(); i++) {
					Map userSysInfo = (Map) userSysList.get(i);
					mberSysId = userSysInfo.get("sysId").toString();
					mberSysNm = userSysInfo.get("sysNm").toString();
					userMap.put("sysId", mberSysId);
					userMap.put("sysNm", mberSysNm);
					Map sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", userMap.getMap());
					sysInfo.put("sessionYn", "Y");
					sysData.add(sysInfo);
				}
			}

			for(int i=0; i< sysData.size(); i++) {
				Map sessionMap =  sysData.get(i);
				Map sessionNoticeInfo = commonService.selectMap("sch_sm_portalnotice.selectPortalNoticeInfo", sessionMap);
				sessionMap.put("noticeMenuId", sessionNoticeInfo.get("noticeMenuId"));
				sessionMap.put("noticeBbsId", sessionNoticeInfo.get("noticeBbsId"));
				sessionMap.put("photoMenuId", sessionNoticeInfo.get("photoMenuId"));
				sessionMap.put("photoBbsId", sessionNoticeInfo.get("photoBbsId"));
			}

	        StringBuilder titTab  = new StringBuilder();//공지사항
	        StringBuilder selectTab = new StringBuilder();//공지사항
	        StringBuilder tabWrap = new StringBuilder();//공지사항

	        StringBuilder titTab2  = new StringBuilder();//포토갤러리
	        StringBuilder selectTab2 = new StringBuilder();//포토갤러리
	        StringBuilder tabWrap2 = new StringBuilder();//포토갤러리
	        
	        StringBuilder titTab3  = new StringBuilder();//가정통신문
	        StringBuilder selectTab3 = new StringBuilder();//가정통신문
	        StringBuilder tabWrap3 = new StringBuilder();//가정통신문

	        for (int i = 0; i < sysData.size(); i++) {
	            Map<String,Object> m = sysData.get(i);
	            String sysId           = (String) m.get("sysId");
	            String sysNm           = (String) m.get("sysNm");
	            String noticeBbsId     = Objects.toString(m.get("noticeBbsId"), "");
	            String noticeMenuId    = Objects.toString(m.get("noticeMenuId"), "");
	            String photoBbsId      = Objects.toString(m.get("photoBbsId"), "");
	            String photoMenuId     = Objects.toString(m.get("photoMenuId"), "");
	            String sysDomm         = Objects.toString(m.get("sysDomm"), "");
	            String url = "";
	            final String activeProfile = env.getProperty("spring.profiles.active");
	            Map<String, String> pSelectSysDomainInfo = new HashMap<String, String>();
	    		pSelectSysDomainInfo.put("sysId", sysId);
    			Map sysInfo2 = commonService.selectMap("sch_sm_sys.selectSysInfo", pSelectSysDomainInfo);
    			
	    		if("local".equals(activeProfile)) {
	    			url = "http://localhost:8081" + "/" + esc(sysId);
	    		}else if("dev".equals(activeProfile)){
	    			url = "https://dev-sch.cne.go.kr" + "/" + esc(sysId);;
	    		}else {
        			if(sysDomm != null && !sysDomm.equals("")) {
    	            	url = "https://"+sysDomm+ "/" + esc(sysId);
    	            }else {
    	            	url = "https://" + esc(sysId) + ".cne.go.kr/" + esc(sysId);
    	            }
	    		}
	            // 탭 타이틀
	            titTab.append("<li><a href=\"#notice").append(i).append("\"")
	                  .append(i==0?" class=\"current\" title=\"선택됨\"":"")
	                  .append("><span>").append(esc(sysNm)).append("</span></a></li>");
	            // 탭 타이틀 select
				selectTab.append("<option ").append(i==0?" selected": "")
	                   .append(" value=\"#notice").append(i).append("\">")
	                   .append(sysNm)
	                   ;

	            // 콘텐츠
	            tabWrap.append("<div class=\"list_box").append(i==0?" on":"")
	                   .append("\" id=\"notice").append(i).append("\">")
	                   .append("<ul>");

	            if (!noticeBbsId.isEmpty()) {
	            	List noticeList = new ArrayList<>();
					String sqlId = "sch_na_ntt.selectNttNormalMiniList";
					// 꿈이온 메인게시판 예외처리
					if(noticeBbsId.equals("6000001")) {
						sqlId = "sch_na_ntt.selectNttNormalMiniList2";
					}
					
	    			Map tmpMap = new HashMap();
	    			tmpMap.put("bbsId", noticeBbsId);
	    			tmpMap.put("rowCo", 5);
					noticeList = commonService.selectList(sqlId, tmpMap);
					if(noticeList.size() == 0) {
			           tabWrap.append("<li class=\"no_data\">데이터가 없습니다.</li>");
					}else {
						for(int j=0; j<noticeList.size(); j++){
							Map nttInfo = (Map) noticeList.get(j);
							String nttSn = stripHtml(str(nttInfo.get("nttSn")));
		                    String nttSj = stripHtml(str(nttInfo.get("nttSj")));
		                    String nttCn = stripHtml(str(nttInfo.get("nttCn"))); // 태그 제거
		                    String ymd   = toYMD(str(nttInfo.get("regDt")));     // yyyy.mm.dd
	
		                    String href  = url
		                                 + "/na/ntt/selectNttInfo.do?mi=" + esc(noticeMenuId)
		                                 + "&nttSn=" + esc(nttSn);
		                    String isNew = Integer.parseInt(UtilsCalendar.getAddDate(ymd.replaceAll("\\.", "/"),2).replaceAll("/", "")) < Integer.parseInt(UtilsCalendar.getDate().replaceAll("/", "")) ? "" : "new";
		                    
		                    tabWrap.append("<li><a href=\"").append(href)
				                   .append("\" target=\"_blank\"")
				                   .append(" class=\"").append(isNew).append("\">")
		                           .append("<strong>").append(nttSj).append("</strong>")
		                           .append("<p>").append(nttCn).append("</p>")
		                           .append("<span><i class=\"ri-calendar-schedule-line\" aria-hidden=\"true\"></i>")
		                           .append(esc(ymd)).append("</span></a></li>");
		                }
					}
				}else {
					tabWrap.append("<li class=\"no_data\">데이터가 없습니다.</li>");
				}
	            String hrefMore = "";
	            if (!noticeBbsId.isEmpty()) {
	            	hrefMore = url + "/na/ntt/selectNttList.do?bbsId=" + noticeBbsId + "&mi=" + noticeMenuId + "\"";
	            }else {
	            	hrefMore = url + "/main.do";
	            }
	            tabWrap.append("</ul>")
		                .append("<a href=\"").append(hrefMore).append("\"")
		                .append(" target=\"_blank\" class=\"btn_more\"><em class=\"hid\">전체 더보기</em><i class=\"xi-plus\" aria-hidden=\"true\"></i></a>")
		                .append("</div>");


	            // 포토갤러리
				if(!"dreameon".equals(sysId)) {
		            // 탭 타이틀 li > i:0은 무조건 꿈이온이라 1번이 선택됨
					titTab2.append("<li><a href=\"#gallery").append(i).append("\"")
		                  .append(i==1?" class=\"current\" title=\"선택됨\"":"")
		                  .append("><span>").append(esc(sysNm)).append("</span></a></li>");
		            // 탭 타이틀 select
					selectTab2.append("<option ").append(i==1?" selected": "")
		                   .append(" value=\"#gallery").append(i).append("\">")
		                   .append(sysNm)
		                   ;

		            // 콘텐츠 
					tabWrap2.append("<div class=\"list_box").append(i==1?" on":"")
		                   .append("\" id=\"gallery").append(i).append("\">")
		                   .append("<ul>");
					

	            	List noticeList2 = new ArrayList<>();
					String sqlId = "sch_na_ntt.selectNttPicMiniList";
	    			Map tmpMap2 = new HashMap();
	    			tmpMap2.put("bbsId", photoBbsId.isEmpty() ? "0" : photoBbsId);
	    			tmpMap2.put("ntcePdEstbsAt", "");
	    			tmpMap2.put("rowCo", 5);
					noticeList2 = commonService.selectList(sqlId, tmpMap2);
					if(noticeList2.size() == 0) {
						tabWrap2.append("<li class=\"no_data\">데이터가 없습니다.</li>");
					}else {
						for(int j=0; j<noticeList2.size(); j++){
							Map nttInfo = (Map) noticeList2.get(j);
							String nttSn = stripHtml(str(nttInfo.get("nttSn")));
		                    String nttSj = stripHtml(str(nttInfo.get("nttSj")));
		                    String nttCn = stripHtml(str(nttInfo.get("nttCn"))); // 태그 제거
		                    String ymd   = toYMD(str(nttInfo.get("regDt")));     // yyyy.mm.dd
						    String flpth = str(nttInfo.get("flpth"));      
						    String nttRdcnt = str(nttInfo.get("nttRdcnt")); 
	
		                    String href  = url
		                                 + "/na/ntt/selectNttInfo.do?mi=" + esc(photoMenuId)
		                                 + "&nttSn=" + esc(nttSn);

		                    tabWrap2.append("<li>")
				                    .append("<a href=\"").append(href)
				                    .append("\" target=\"_blank\">")
				                    .append("<p class=\"img\">");
				            if (!flpth.isEmpty()) {
				                tabWrap2.append("<img src=\"").append(esc(flpth)).append("\" alt=\"")
				                        .append(esc(nttSj)).append("\">");
				            }
				            tabWrap2.append("</p>")
						            .append("<span>").append(esc(nttSj)).append("</span>")
						            // 날짜 / 조회수
						            .append("<p class=\"date\">")
						            .append("<em><i class=\"ri-calendar-schedule-line\" aria-hidden=\"true\"></i>")
						            .append(esc(ymd)).append("</em>")
						            .append("<em><i class=\"ri-eye-2-line\" aria-hidden=\"true\"></i>")
						            .append(esc(nttRdcnt)).append("</em>")
						            .append("</p>")
						            .append("</a>")
						            .append("</li>");
		                }
					}
				}
	            hrefMore = "";
	            if (!noticeBbsId.isEmpty()) {
	            	hrefMore = url + "/na/ntt/selectNttList.do?bbsId=" + noticeBbsId + "&mi=" + noticeMenuId + "\"";
	            }else {
	            	hrefMore = url + "/main.do";
	            }
	            tabWrap2.append("</ul>")
		                .append("<a href=\"").append(hrefMore).append("\"")
		                .append(" target=\"_blank\" class=\"btn_more\" title=\"전체 더보기 새 창 열기\"><em class=\"hid\">전체 더보기</em><i class=\"xi-plus\" aria-hidden=\"true\"></i></a>")
		                .append("</div>");
	        }
			if(mberId != null && mberId != "" && sysData.size() == 1) { //포토갤러리 : 로그인 했는데 포탈밖에 없는 경우 
				tabWrap2 = new StringBuilder();
				tabWrap2.append("<div class=\"list_box").append(" on")
	                .append("\" id=\"gallery").append(0).append("\">")
	                .append("<ul>");
				tabWrap2.append("<li class=\"no_data\">데이터가 없습니다.</li>");
				tabWrap2.append("<ul>").append("</div>");
			}
				
	        
	        // 가정통신문
            // 가입된 학교가 있을 경우
	        String url = "";
	        String ntMenuId = "";
    		String ntBbsId = "";
            if (userSysList.size() > 0) {
        		List<String> sysList = new ArrayList<>();
        		
        		for(int i=0; i<userSysList.size(); i++) {
        			Map sysInfo = (Map) userSysList.get(i);
        			List<Map> noticeList3 = new ArrayList<>();

        			String sysId = sysInfo.get("sysId").toString();
        			String sysNm = sysInfo.get("sysNm").toString();
        			sysList.add(sysId);
        			sysList.add(sysNm);
        			
        			// 도메인 체크
        			Map sysInfo2 = commonService.selectMap("sch_sm_sys.selectSysInfo", sysInfo);
        			Object sysDomm = AddonUtil.nvlEmpty(""+sysInfo2.get("sysDomm"));
        			if(sysDomm != null && !sysDomm.equals("")) {
    	            	url = "https://"+sysDomm+ "/" + esc(sysId);
    	            }else {
    	            	url = "https://" + esc(sysId) + ".cne.go.kr/" + esc(sysId);
    	            }
        			
        			// 탭 타이틀(가정통신문)
		            titTab3.append("<li><a href=\"#newsletter").append(i).append("\"")
		                  .append(i==0?" class=\"current\" title=\"선택됨\"":"")
		                  .append("><span>").append(esc(sysInfo.get("sysNm").toString())).append("</span></a></li>");
		            // 탭 타이틀 select
					selectTab3.append("<option ").append(i==0?" selected": "")
		                   .append(" value=\"#newsletter").append(i).append("\">")
		                   .append(sysNm)
		                   ;
		            
		            // 콘텐츠(가정통신문) 열기
		            tabWrap3.append("<div class=\"list_box").append(i==0?" on":"")
		                   .append("\" id=\"newsletter").append(i).append("\">")
		                   .append("<ul>");

		            Map tmpMap3 = new HashMap();
	    			tmpMap3.put("sysId", sysId);
	    			tmpMap3.put("rowCo", 4);
	    			List hmpgNttList = commonService.selectList("sch_na_ntt.selectPortalHmpgList", tmpMap3);
	    			noticeList3.addAll(hmpgNttList);
	        		
					if(noticeList3.size() <= 0) {
						tabWrap3.append("<li class=\"no_data\">데이터가 없습니다.</li>");
						// 데이터 초기화
						ntMenuId = "";
	                    ntBbsId = "";
	                    
					} else {
						for(int j=0; j<noticeList3.size(); j++){
							Map nttInfo = (Map) noticeList3.get(j);
							String nttSn = stripHtml(str(nttInfo.get("nttSn")));
		                    String nttSj = stripHtml(str(nttInfo.get("nttSj")));
		                    String nttCn = stripHtml(str(nttInfo.get("nttCn"))); // 태그 제거
		                    String ymd   = toYMD(str(nttInfo.get("regDt")));     // yyyy.mm.dd
		                    ntMenuId = Objects.toString(nttInfo.get("menuId"), "");
		                    ntBbsId = Objects.toString(nttInfo.get("bbsId"), "");
		        			
		                    String href  = url
		                                 + "/na/ntt/selectNttInfo.do?mi=" + esc(ntMenuId)
		                                 + "&nttSn=" + esc(nttSn);
		                    String isNew = Integer.parseInt(UtilsCalendar.getAddDate(ymd.replaceAll("\\.", "/"),2).replaceAll("/", "")) < Integer.parseInt(UtilsCalendar.getDate().replaceAll("/", "")) ? "" : "new";
		                    
		                    tabWrap3.append("<li><a href=\"").append(href)
				                   .append("\" target=\"_blank\"")
				                   .append(" class=\"").append(isNew).append("\">")
		                           .append("<strong>").append(nttSj).append("</strong>")
		                           .append("<p>").append(nttCn).append("</p>")
		                           .append("<span><i class=\"ri-calendar-schedule-line\" aria-hidden=\"true\"></i>")
		                           .append(esc(ymd)).append("</span></a></li>");
	        			}
	                }

		            String hrefMore = "";
		            if (!ntBbsId.isEmpty()) {
		            	hrefMore = url + "/na/ntt/selectNttList.do?bbsId=" + ntBbsId + "&mi=" + ntMenuId + "\"";
		            }else {
		            	hrefMore = url + "/main.do";
		            }
					// 콘텐츠(가정통신문) 닫기
		            tabWrap3.append("</ul>")
			                .append("<a href=\"").append(hrefMore).append("\"")
			                .append(" target=\"_blank\" class=\"btn_more\" title=\"전체 더보기 새 창 열기\"><em class=\"hid\">전체 더보기</em><i class=\"xi-plus\" aria-hidden=\"true\"></i></a>")
			                .append("</div>");
					
				}
			}else{
				tabWrap3.append("<div class=\"list_box").append(" on")
	                .append("\" id=\"newsletter").append(0).append("\">")
	                .append("<ul>");
				tabWrap3.append("<li class=\"no_data\">데이터가 없습니다.</li>");
				tabWrap3.append("<ul>").append("</div>");
            }
			//가정통신문 끝

	        response.put("htmlTitTab",  titTab.toString());
	        response.put("htmlSelectTab", selectTab.toString());
	        response.put("htmlTabWrap", tabWrap.toString());
	        
	        response.put("htmlTitTab2", titTab2.toString());
	        response.put("htmlSelectTab2", selectTab2.toString());
	        response.put("htmlTabWrap2", tabWrap2.toString());

	        response.put("htmlTitTab3", titTab3.toString());
	        response.put("htmlSelectTab3", selectTab3.toString());
	        response.put("htmlTabWrap3", tabWrap3.toString());
			response.put("resultAt", "Y");
		} catch (SQLException|IOException e) {
			response.put("resultAt", "N");
			log.error(this.getClass().getName()+"[selectMyPageNttList] "+e.getClass().getName()+" : "+e.getMessage());
		}
		
		return ResponseEntity.ok(response);
	}
	// 유틸
	private String str(Object o){ return o==null?"":String.valueOf(o); }
	private String esc(String s){
	  return s==null?"":s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;")
	                     .replace("\"","&quot;").replace("'","&#39;");
	}
	private String toYMD(String s){
	  if (s==null) return "";
	  java.util.regex.Matcher m = java.util.regex.Pattern
	    .compile("(\\d{4})[.\\-/]?(\\d{2})[.\\-/]?(\\d{2})").matcher(s);
	  return m.find() ? m.group(1)+"."+m.group(2)+"."+m.group(3) : "";
	}
	public static String stripHtml(String html) {
		if (html == null || html.isEmpty()) return "";
        String s = html;             // 0) &lt; → < 등
        s = s.replace("&lt;", "<").replace("&gt;", ">");
        s = s.replace("&amp;", "&").replace("&quot;", "\"").replace("&#39;", "'");
        s = s.replace("&nbsp;", " ");
//        s = s.replaceAll("&#(\\d+);", m -> String.valueOf((char)Integer.parseInt(m.group(1))));
//        s = s.replaceAll("&#x([0-9a-fA-F]+);", m -> String.valueOf((char)Integer.parseInt(m.group(1),16)));
        
        // 1) br, 블록 종료를 공백으로
        s = s.replaceAll("(?i)<\\s*br\\s*/?\\s*>", " ");
        s = s.replaceAll("(?i)</\\s*(p|div|li|ul|ol|tr|table|section|article|h[1-6])\\s*>", " ");

        // 2) script/style 블록 제거
        s = s.replaceAll("(?is)<\\s*script[^>]*>.*?<\\s*/\\s*script\\s*>", "");
        s = s.replaceAll("(?is)<\\s*style[^>]*>.*?<\\s*/\\s*style\\s*>", "");

        // 3) 남은 모든 태그 제거
        s = s.replaceAll("<[^>]+>", "");

        // 4) 개행 제거 + 공백 정리
        s = s.replace('\u00A0',' ');
        s = s.replaceAll("[\\r\\n]+", " ");   // ← 개행 없애기
        s = s.replaceAll("\\s{2,}", " ");     // 연속 공백 접기
        return s.trim();
    }

	@Override
	public String journey(HttpServletRequest request, CommonMap map, String sysId, ModelMap model) {
    	
		return "nfu/sch/la/dreameon/journey/journey";
	}

}
