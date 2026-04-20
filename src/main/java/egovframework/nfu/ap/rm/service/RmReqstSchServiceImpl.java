package egovframework.nfu.ap.rm.service;

import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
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
import org.apache.poi.ss.util.CellRangeAddress;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;
import com.ibm.icu.util.Calendar;

import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonPcrypto;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("rmReqstSchService")
public class RmReqstSchServiceImpl implements RmReqstSchService{

	@Resource(name = "commonService")
	CommonService commonService;

	Logger log = Logger.getLogger(this.getClass());

	/**
	 * 온라인 신청 메인 (관리자 시스템[ctx:apple] / 홈페이지[ctx:그 외]) 
	 */
	@SuppressWarnings("unchecked")
	public String mainOnline(Model model, HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		Map<String, Object> userInfo = null; 
		userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		
		// 검색
		if (paramMap.containsKey("srchTxt")) {
			model.addAttribute("srchTxt", paramMap.get("srchTxt"));
		} else {
			model.addAttribute("srchTxt", "");
		}
		
		if( paramMap.get("pageIndex") == null){
			paramMap.put("pageIndex", 20);
		}
		
		if( paramMap.get("pageIndex") == ""){
			paramMap.put("pageIndex", 20);
		}
		
		if("".equals(paramMap.get("pageIndex"))){ //만약 받아온 데이터가 공백이 아니면 데이터를 형변환 하여 적재 
			paramMap.put("pageIndex", 20);
		}
		
		try {
			if ("apple".equals(sysId)) {
				// 회원정보가 없을 경우 차단
				if(userInfo == null) {
					return "forward:/apple/system/limitAccess.do";
				}else {
					// 홈페이지 리스트
					List<Map<String, Object>> manageList = (List<Map<String, Object>>) SystemSchSessionInfo.getSessionInfo(request, userInfo.get("mberId") + "_manageSysList");
					model.addAttribute("manageList", manageList);
					
					if ( paramMap.get("sysId") == null ) {
	    				//통합운영자 이상 권한체크
						if (CommonAuth.hasCombineAuth(userInfo)) {
							model.addAttribute("returnUrl", "/apple/rm/reqst/selectReqstSmList.do");
							return "nfu/sch/ap/am/returnUrl";
						} else {
							//관리 홈페이지 시스템 정보 호출
							Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
							
							// 관리시스템정보가 없을 경우 차단
							if(SSmanageSysInfo == null){
								return "forward:/apple/system/limitAccess.do";
							}
			    			//시스템 아이디 설정
			    			model.addAttribute("sysId", SSmanageSysInfo.get("sysId"));
			    			paramMap.put("sysId", SSmanageSysInfo.get("sysId"));

						}
					} else {
						//관리자 권한체크
						if (CommonAuth.hasCombineAuth(userInfo)) {
							
							//마스터 권한 체크 : 전체 시스템 관리
							if( CommonAuth.hasMasterAuth(userInfo) ){
								paramMap.put("author", "master");
							
							//시스템 총관리자&운영자
							}else {
								paramMap.put("author", "admin");
							}
						}
					}
				}
				
				
				// 온라인 신청 리스트
				if (paramMap.containsKey("sysId") && paramMap.get("sysId") != null) {
					Map<String, Object> reqstListPaging = commonService.selectPageList("sch_rm_reqst.selectReqstList", paramMap.getMap(), Integer.parseInt(paramMap.get("pageIndex").toString()), request);
					model.addAttribute("reqstListPaging", reqstListPaging);
					model.addAttribute("selSysId", paramMap.get("sysId"));
				}
				String reqstGroupId = AddonUtil.nvlEmpty(""+paramMap.get("reqstGroupId"));
				String reqstAu = "";
				if(reqstGroupId.equals("")){
					reqstAu = "N";
				}else{
					reqstAu = "Y";
				}
				model.addAttribute("reqstAu",reqstAu);
				
				// 온라인 신청 설정 정보
				Map<String, Object> optnInfo = commonService.selectMap("sch_rm_reqst.selectReqstOptnInfo", paramMap.getMap());
				
				if (optnInfo != null) {
					if (optnInfo.get("atmcConfmAt").equals("N")) {
						model.addAttribute("autoConfm", "N");
					} else {
						model.addAttribute("autoConfm", "Y");
					}
				} else {
					model.addAttribute("autoConfm", "N");
				}
				
				model.addAttribute("content", "nfu/sch/ap/rm/reqstMainCms.jsp");
			} else {
			
				List reqstList = new ArrayList<>();
				Map<String, Object> reqstIemMap = new HashMap();
				Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);
				
				// 온라인 신청 리스트
				paramMap.put("sysId", sysId);
				String reqMenuId = AddonUtil.nvlEmpty(""+paramMap.get("mi"));
				if(!reqMenuId.equals("")){
					paramMap.put("menuId",reqMenuId);
				}
				Map menuInfo =  commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
				String reqstGroupId = AddonUtil.nvlEmpty(""+menuInfo.get("cntntsId"));
				if(!reqstGroupId.equals("")){
					paramMap.put("reqstGroupId", reqstGroupId);
				}
				if (userInfo != null) {
					// 신청 등록 제한
					if (CommonAuth.hasReqstAdminAuth(userInfo, sysId)) {
						model.addAttribute("reqstInsertBtn", "Y"); // 관리자
						paramMap.put("reqstMange", "Y");
					} else {
						// 회원구분 : 직원,교사
						if (CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo)) {
							model.addAttribute("reqstInsertBtn", "Y"); // 선생님
							paramMap.put("reqstAll", "Y");
						} else {
							paramMap.put("reqstAll", "Y"); // 리스트 전체 보기 구분용도
							model.addAttribute("reqstInsertBtn", "N");
						}
					}	
					
					
					paramMap.put("reqstUsid", userInfo.get("mberId"));
					reqstList = commonService.selectList("sch_rm_reqst.selectMberReqstList", paramMap.getMap());
					reqstIemMap = commonService.selectMap("sch_rm_reqst.selectReqstGroup", paramMap.getMap());
					model.addAttribute("userInfo", "Y");
				} else {
					paramMap.put("reqstAll", "Y"); // 리스트 전체 보기 구분용도
					reqstList = commonService.selectList("sch_rm_reqst.selectNmbrReqstList", paramMap.getMap());
					reqstIemMap = commonService.selectMap("sch_rm_reqst.selectReqstGroup", paramMap.getMap());
					model.addAttribute("userInfo", "N");
				}
				int reqstInsertHelpCheckValue = (int) commonService.selectObject("sch_rm_reqst.selectReqstInsertHelpCheck", paramMap.getMap());
				String reqstInsertHelpCheck = "";
				if(reqstInsertHelpCheckValue >0){
					reqstInsertHelpCheck = "N";
				}else{
					reqstInsertHelpCheck = "Y";
				}
				model.addAttribute("reqstInsertHelpCheck", reqstInsertHelpCheck);
				model.addAttribute("reqstList", reqstList);
				model.addAttribute("reqstIemMap", reqstIemMap);
				model.addAttribute("content", "nfu/sch/ap/rm/reqstMainHmpg.jsp");				
			}
			
			model.addAttribute("getMap",paramMap.getMap());
		} catch (IOException | SQLException e) {
			log.error(this.getClass().getName() + "[main] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	/**
	 * 온라인 신청 등록 페이지
	 */
	public String insertPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {

		String noticeSDt = CommonUtil.getDate();
		String noticeSYear = "" + ((Calendar.getInstance()).get(Calendar.YEAR));
        //그룹 조회
		try {
            List groupList = commonService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
            model.addAttribute("groupList",groupList);

            //권한 조회
            List authorList = commonService.selectList("sch_au_author.selectAuthorlist", paramMap.getMap());
            model.addAttribute("authorList",authorList);
			
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertPage] " + e.getClass().getName() + " " + e.getMessage());
		}
		
		if (sysId.equals("apple")) {
			//시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			if (userInfo == null) {
				return CommonUtil.alertException(response, "로그인이 필요합니다.");
			}
			// 관리 시스템 호출
			List SSmanageList = (List) SystemSchSessionInfo.getSessionInfo(request, userInfo.get("mberId")+"_manageSysList");
			
			String sId = "";
			if (paramMap.get("sysId") != null) {
				sId = (String)paramMap.get("sysId");
			} else {
				sId = "";
			}
			//권한체크	
			if (CommonAuth.hasAuthForCrud(userInfo, sId, SSmanageList)) {
				model.addAttribute("sysId", paramMap.get("sysId"));
			} else {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			} 
			
		}else {
			model.addAttribute("sysId", sysId);
		}
		model.addAttribute("pMap", paramMap.getMap());
		
		model.addAttribute("RQnoticeSDt", noticeSDt);
		model.addAttribute("RQnoticeYear", noticeSYear);
		model.addAttribute("content", "nfu/sch/ap/rm/reqstInsert.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	
	/**
	 * 온라인 신청 정보 페이지
	 */
	@SuppressWarnings("unchecked")
	public String viewPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {

		Map<String, Object> reqstInfo = null;
		List<Map<String, Object>> memberList = null;
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId); 
		Map<String, Object> menuInfo = null;

		if(userInfo == null) {
			return CommonUtil.alertException(response, "회원정보가 없습니다.");
		}
		try {
			// 신청인원
			if (sysId.equals("apple")) {
				// 관리 시스템 호출
				List SSmanageList = (List) SystemSchSessionInfo.getSessionInfo(request, AddonUtil.nvlEmpty(""+userInfo.get("mberId"))+"_manageSysList");
				if(SSmanageList != null) {
					return CommonUtil.alertException(response, "시스템 정보가 없습니다.");
				}
				String sId = "";
				if (paramMap.get("sysId") != null) {
					sId = (String)paramMap.get("sysId");
				} else {
					sId = "";
				}
				//권한체크	
				if (CommonAuth.hasAuthForCrud(userInfo, sId, SSmanageList)) {
					memberList = commonService.selectList("sch_rm_reqst.selectReqstMberList", paramMap.getMap());
					
					if(memberList != null && memberList.size() > 0) {
						//개인정보시스템 접근 이력 등록
						Map mbyMap = new HashMap();
						for(int i=0; i < memberList.size(); i++) {
							mbyMap = (Map)memberList.get(i);
							mbyMap.put("mbyData", mbyMap.get("reqstUsid"));
						}
						
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(paramMap.get("sysId"),""));
						accesMap.put("conectTy", "S");
						accesMap.put("menuNm", "온라인 신청 정보 조회");
						
						CommonUtil.insertIndvdlAccesInfo(request, paramMap, userInfo, accesMap, memberList);
					}
					
					model.addAttribute("sysId", paramMap.get("sysId"));
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				} 
			} else {
				if (userInfo != null) {
					if (!CommonAuth.hasReqstAdminAuth(userInfo, sysId)) {
						model.addAttribute("reqstAuth", "N");
					} else {
						paramMap.put("reqstAt", "Y");
						memberList = commonService.selectList("sch_rm_reqst.selectReqstMberList", paramMap.getMap());
						
						if(memberList != null && memberList.size() > 0) {
							//개인정보시스템 접근 이력 등록
							Map mbyMap = new HashMap();
							for(int i=0; i < memberList.size(); i++) {
								mbyMap = (Map)memberList.get(i);
								mbyMap.put("mbyData", mbyMap.get("reqstUsid"));
							}
							
							Map accesMap = new HashMap();
							accesMap.put("sysId", Objects.toString(paramMap.get("sysId"),""));
							accesMap.put("conectTy", "S");
							accesMap.put("menuNm", "온라인 신청 정보 조회");
							
							CommonUtil.insertIndvdlAccesInfo(request, paramMap, userInfo, accesMap, memberList);
						}
						
						model.addAttribute("reqstAuth", "Y");
					}
				}
				
				model.addAttribute("sysId", sysId);
			}
			
			model.addAttribute("memberList", memberList);
			// 신청정보
			reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", paramMap.getMap());
			String reqstGroupId = AddonUtil.nvlEmpty(""+reqstInfo.get("reqstGroupId"));
			if(!reqstGroupId.equals("")){
				Map reqstGroupIem =commonService.selectMap("sch_rm_reqst.selectReqstGroup", paramMap.getMap());
				model.addAttribute("reqstGroupIem", reqstGroupIem);

				String reqstCn = null;
				if (reqstInfo.get("reqstCn") != null) {
					reqstCn = reqstInfo.get("reqstCn").toString();
	
					// PostgreSQL bytea 데이터가 \x로 시작하는 16진수 문자열인 경우 처리
				    if (reqstCn.startsWith("\\x")) {
				        try {
				            // \x 제거하고 16진수 문자열 추출
				            String hexStr = reqstCn.substring(2);
				            // 16진수 문자열을 바이트 배열로 변환
				            byte[] bytes = new byte[hexStr.length() / 2];
				            for (int i = 0; i < hexStr.length(); i += 2) {
				                bytes[i / 2] = (byte) Integer.parseInt(hexStr.substring(i, i + 2), 16);
				            }
				            // 바이트 배열을 UTF-8 문자열로 변환
				            reqstCn = new String(bytes, StandardCharsets.UTF_8);
				        } catch (NumberFormatException e) {
				            // 변환 실패 시 원래 문자열 사용
				        	log.debug(this.getClass().getName() + "[viewPage] " + e.getClass().getName() + " : " + e.getMessage());
				        } catch (Exception e) {
				            // 변환 실패 시 원래 문자열 사용
				        	log.debug(this.getClass().getName() + "[viewPage] " + e.getClass().getName() + " : " + e.getMessage());
				        }
				    }
				    reqstInfo.put("reqstCn", reqstCn);
				}
			}
			model.addAttribute("reqstInfo", reqstInfo);
			
            //그룹 조회
            List groupList = commonService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
            model.addAttribute("groupList",groupList);
			
			model.addAttribute("content", "nfu/sch/ap/rm/reqstInfo.jsp");
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[viewPage] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	/**
	 * 온라인 신청 수정 페이지
	 */
	@SuppressWarnings("unchecked")
	public String updatePage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {

		List<Map<String, Object>> memberType = null;
		Map<String, Object> reqstInfo = null;

		try {
			// 공통코드
			paramMap.put("cmmnCode", "memberType");
			memberType = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", paramMap.getMap());
			
            //그룹 조회
            List groupList = commonService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
            model.addAttribute("groupList",groupList);

            //권한 조회
            List authorList = commonService.selectList("sch_au_author.selectAuthorlist", paramMap.getMap());
            model.addAttribute("authorList",authorList);
            
            List reqstGroupList = commonService.selectList("sch_rm_reqst.selectGroupReqstList", paramMap.getMap());
            model.addAttribute("reqstGroupList",reqstGroupList);
			
			// 신청정보
			reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", paramMap.getMap());
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[updatePage] " + e.getClass().getName() + " : " + e.getMessage());
		}

		String noticeSDt = CommonUtil.getDate();
		String noticeSYear = "" + ((Calendar.getInstance()).get(Calendar.YEAR));

		if (sysId.equals("apple")) {
			//시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			//회원정보 체크
			if (userInfo == null) {
				return CommonUtil.alertException(response, "회원정보가 없습니다.");
			}
			// 관리 시스템 호출
			List SSmanageList = (List) SystemSchSessionInfo.getSessionInfo(request, userInfo.get("mberId")+"_manageSysList");

			String sId = "";
			if (paramMap.get("sysId") != null) {
				sId = (String)paramMap.get("sysId");
			} else {
				sId = "";
			}
			//권한체크	
			if (CommonAuth.hasAuthForCrud(userInfo, sId, SSmanageList)) {
				model.addAttribute("sysId", paramMap.get("sysId"));
			} else {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			} 
			
		}else {
			model.addAttribute("sysId", sysId);
		}
		
		model.addAttribute("RQnoticeSDt", noticeSDt);
		model.addAttribute("RQnoticeYear", noticeSYear);
		model.addAttribute("memberType", memberType);
		model.addAttribute("reqstInfo", reqstInfo);
		model.addAttribute("content", "nfu/sch/ap/rm/reqstUpdate.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	
	/**
	 * 온라인 신청 등록 / 수정 / 삭제
	 */
	@SuppressWarnings("unchecked")
	public void reqstModify(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId, @PathVariable("type") String type) {
//		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, paramMap.get("sysId").toString());
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		PrintWriter out = null;
		int queryCount = 0;
		if (userInfo != null) {
			if (type.equals("Insert")) {
				paramMap.put("creatId", userInfo.get("mberId"));
				paramMap.put("creatIp", CommonUtil.getPublicIpByUser(request));
			} else {
				paramMap.put("updtId", userInfo.get("mberId"));
				paramMap.put("updtIp", CommonUtil.getPublicIpByUser(request));				
			}
			if (!type.equals("Delete") && !type.equals("UseUpdate")) {
				String reqstCn = (String) paramMap.get("reqstCn");
				paramMap.put("reqstCn", EgovStringUtil.getHtmlStrCnvr(reqstCn));
				
				if (paramMap.get("reqstPdUseAt") != null && paramMap.get("reqstPdUseAt").equals("N")) {
					paramMap.remove("reqstBgnde");
					paramMap.remove("reqstEndde");
				}
				
				if (paramMap.get("operPdUseAt") != null && paramMap.get("operPdUseAt").equals("N")) {
					paramMap.remove("operBgnde");
					paramMap.remove("operEndde");
				}
				
/*				Object reqstAuthorCheck = paramMap.get("reqstAuthor");
				
				if (reqstAuthorCheck instanceof String[]) {
					String[] reqstAuthorArray = (String[]) reqstAuthorCheck;
					String reqstAuthor = "";
					
					for (int i = 0; i < reqstAuthorArray.length; i++) {
						if (i == reqstAuthorArray.length - 1)
							reqstAuthor += reqstAuthorArray[i];
						else
							reqstAuthor += reqstAuthorArray[i] + ",";
					}
					
					paramMap.put("reqstAuthor", reqstAuthor);
				}*/
				paramMap.put("reqstAuthor", paramMap.getArrToStr("reqstAuthor"));
			}
			try {
				if(!type.equals("Insert")){
					if(!AddonUtil.nvlEmpty((String)paramMap.get("reqstUseCheck")).equals("")){
						paramMap.put("useAt", paramMap.get("reqstUseCheck"));
					}
					if(AddonUtil.nvlEmpty((String)paramMap.get("reqstNo")).indexOf(",") > -1){
						 String reqstNoTemp = (String)paramMap.get("reqstNo");
						 if(reqstNoTemp != null && !reqstNoTemp.isEmpty() && reqstNoTemp.contains(",")) {
						 String[] reqstNoList  = reqstNoTemp.split(",");
						 paramMap.put("reqstNoList", reqstNoList);
						 }
					}
				}
				
				if (type.equals("Insert")) {
					if (sysId.equals("apple")) {
						// 관리 시스템 호출
						List SSmanageList = (List) SystemSchSessionInfo.getSessionInfo(request, userInfo.get("mberId")+"_manageSysList");

						String sId = "";
						if (paramMap.get("sysId") != null) {
							sId = (String)paramMap.get("sysId");
						} else {
							sId = "";
						}
						//권한체크	
						if (CommonAuth.hasAuthForCrud(userInfo, sId, SSmanageList)) {
							paramMap.put("reqstConfmSttus", "C");
						}
						
					} else {
						Map<String, Object> optnInfo = commonService.selectMap("sch_rm_reqst.selectReqstOptnInfo", paramMap.getMap());
						
						if (optnInfo != null) {
							if (optnInfo.get("atmcConfmAt").equals("N")) {
								paramMap.put("reqstConfmSttus", "W");
							} else {
								paramMap.put("reqstConfmSttus", "C");
							}
						} else {
							paramMap.put("reqstConfmSttus", "W");
						}
					}
					queryCount += commonService.insertQuery("sch_rm_reqst.insertReqstInfo", paramMap.getMap());
				} else if (type.equals("Delete")) {
					queryCount += commonService.updateQuery("sch_rm_reqst.deleteReqstInfo", paramMap.getMap());
				} else if(type.equals("UseUpdate")){
					queryCount += commonService.updateQuery("sch_rm_reqst.deleteReqstInfo", paramMap.getMap());
				}else {
					queryCount += commonService.updateQuery("sch_rm_reqst.updateReqstInfo", paramMap.getMap());
				}			
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[reqstModify] " + e.getClass().getName() + " : " + e.getMessage());
			}
		}
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(queryCount);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[reqstModify] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}		
	}
	
	
	/**
	 * 신청 권한 체크
	 */
	@SuppressWarnings("unchecked")
	public void insertReqstAuthCheck(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		Map<String, Object> resultMap = new HashMap<String, Object>();
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);
		
		try {
			// 신청정보
			Map<String, Object> reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", paramMap.getMap());
			if (reqstInfo != null && reqstInfo.get("timeCheck").equals("Y")) {
				if (CommonAuth.hasAuthForBbs(userInfo, reqstInfo.get("reqstAuthor").toString(), sysInfo)) {
					// 신청 가능 여부 체크 (Y:신청가능, N:신청불가)
					String checkValue = (String) commonService.selectObject("sch_rm_reqst.selectReqstInsertCheck", paramMap.getMap());
					resultMap.put("checkValue", checkValue);
					resultMap.put("reqstAuth", "Y");
				} else {
					resultMap.put("checkValue", "N");
					resultMap.put("reqstAuth", "N");
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertReqstAuthCheck] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		PrintWriter out = null;
		Gson gson = new Gson();
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(gson.toJson(resultMap));
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertReqstAuthCheck] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}		
	}
	
	/**
	 * 신청 추가 / 복구
	 */
	@SuppressWarnings("unchecked")
	public void insertReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		Map<String, Object> checkInfo = null;
		Map<String, Object> resultMap = new HashMap<String, Object>();
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);
		int queryCount = 0;
		
		try {
			// 신청정보
			Map<String, Object> reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", paramMap.getMap());
			
			if (reqstInfo != null && reqstInfo.get("timeCheck").equals("Y")) {
				
				if (CommonAuth.hasAuthForBbs(userInfo, reqstInfo.get("reqstAuthor").toString(), sysInfo)) {
					// 신청 가능 여부 체크 (Y:신청가능, N:신청불가)
					
					String checkValue = (String) commonService.selectObject("sch_rm_reqst.selectReqstInsertCheck", paramMap.getMap());
					
					int reqstInsertHelpCheckValue = (int) commonService.selectObject("sch_rm_reqst.selectReqstInsertHelpCheck", paramMap.getMap());
					
					if(reqstInsertHelpCheckValue >0){
						checkValue = "N";
					}else{
						checkValue = "Y";
					}
					
					resultMap.put("checkValue", checkValue);
					resultMap.put("reqstAuth", "Y");
					
					if (checkValue.equals("Y")) {
						
						if (userInfo != null) {
							paramMap.put("reqstUsid", userInfo.get("mberId"));
							paramMap.put("reqstUsip", CommonUtil.getPublicIpByUser(request));
							paramMap.put("reqstAt", "Y");
							
							// 휴대폰번호 암호화
							String reqstPhone = Objects.toString(paramMap.get("reqstPhone"), "");
							if(!reqstPhone.equals("")) {
								reqstPhone = CommonPcrypto.encrypt(reqstPhone);
								paramMap.put("reqstPhone", reqstPhone);
							}
							paramMap.put("phone1", "");
							paramMap.put("phone2", "");
							paramMap.put("phone3", "");
							
							// 이메일 암호화
							String reqstEmail = Objects.toString(paramMap.get("reqstEmail"), "");
							if(!reqstEmail.equals("")) {
								reqstEmail = CommonPcrypto.encrypt(reqstEmail);
								paramMap.put("reqstEmail", reqstEmail);
							}
							paramMap.put("emailId", "");
							paramMap.put("selectEmail", "");

							checkInfo = commonService.selectMap("sch_rm_reqst.selectReqstMberInfoToCheck", paramMap.getMap());
							
							if (checkInfo != null) {
								// 신청 정보 O
								queryCount += commonService.updateQuery("sch_rm_reqst.updateReqstMberInfo", paramMap.getMap());
								if(queryCount > 0) {
									//개인정보시스템 접근 이력 등록
									Map accesMap = new HashMap();
									accesMap.put("sysId", Objects.toString(paramMap.get("sysId"),""));
									accesMap.put("conectTy", "U");
									accesMap.put("menuNm", "온라인 신청 정보 수정");
									accesMap.put("mbyData", Objects.toString(paramMap.get("nmprSn"), ""));
									
									CommonUtil.insertIndvdlAccesInfo(request, paramMap, userInfo, accesMap, null);
								}
							} else {
								// 신청 정보 X
								queryCount += commonService.insertQuery("sch_rm_reqst.insertReqstMberInfo", paramMap.getMap());
								
								if(queryCount > 0) {
									//개인정보시스템 접근 이력 등록
									Map accesMap = new HashMap();
									accesMap.put("sysId", Objects.toString(paramMap.get("sysId"),""));
									accesMap.put("conectTy", "I");
									accesMap.put("menuNm", "온라인 신청 정보 등록");
									
									CommonUtil.insertIndvdlAccesInfo(request, paramMap, userInfo, accesMap, null);
								}
							}
						}
					}
				} else {
					resultMap.put("reqstAuth", "N");
				}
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
	 * 신청 취소
	 */
	@SuppressWarnings("unchecked")
	public void deleteReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		int queryCount = 0;
		
		if (userInfo != null) {
			try {
				Map<String, Object> nmprInfo = commonService.selectMap("sch_rm_reqst.selectReqstMberInfo", paramMap.getMap());
				Map<String, Object> reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", nmprInfo);
				
				if (reqstInfo != null && reqstInfo.get("timeCheck").equals("Y")) {
					if (nmprInfo != null) {
						if (userInfo.get("mberId").equals(nmprInfo.get("reqstUsid"))) {
							paramMap.put("reqstAt", "N");
							queryCount += commonService.updateQuery("sch_rm_reqst.deleteReqstMberInfo", paramMap.getMap());
						}
					}
				}
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[deleteReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
			}
			
			PrintWriter out = null;
			
			try {
				response.setCharacterEncoding("utf-8");
				out = response.getWriter();
				out.print(queryCount);
			} catch (IOException e) {
				log.debug(this.getClass().getName() + "[deleteReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
			} finally {
				out.flush();
				out.close();
			}		
		}
	}
	
	/**
	 * 신청 취소 / 복구
	 */
	@SuppressWarnings("unchecked")
	public void mberModify(Model model, CommonMap paramMap, HttpServletResponse response,
			@PathVariable("ctx") String sysId, @PathVariable("type") String type) {

		int queryCount = 0;

		try {
			Map<String, Object> nmprInfo = commonService.selectMap("sch_rm_reqst.selectReqstMberInfo", paramMap.getMap());
			String checkValue = (String) commonService.selectObject("sch_rm_reqst.selectReqstInsertCheck", paramMap.getMap());

			if (nmprInfo != null && checkValue != null) {
				if (checkValue.equals("Y") || type.equals("Delete")) {
					Map<String, Object> reqstInfo = commonService.selectMap("sch_rm_reqst.selectReqstInfo", nmprInfo);

					if (reqstInfo != null && reqstInfo.get("timeCheck").equals("Y")) {
						if (type.equals("Insert")) {
							paramMap.put("reqstAt", "Y");
						} else if (type.equals("Delete")) {
							paramMap.put("reqstAt", "N");
						}
					}

					queryCount += commonService.updateQuery("sch_rm_reqst.deleteReqstMberInfo", paramMap.getMap());
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[updateReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(queryCount);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateReqstMberInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}	
	
	/**
	 * 신청 현황 페이지
	 */
	@SuppressWarnings("unchecked")
	public String sttusPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		Map<String, Object> reqstListPaging = null;
		
		if (userInfo != null) {
			paramMap.put("reqstUsid", userInfo.get("mberId"));
			paramMap.put("sysId", sysId);
			
			try {
				// 온라인 신청 리스트
				String reqMenuId = AddonUtil.nvlEmpty(""+paramMap.get("mi"));
				if(!reqMenuId.equals("")){
					paramMap.put("menuId",reqMenuId);
				}
				Map menuInfo =  commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
				String reqstGroupId = AddonUtil.nvlEmpty(""+menuInfo.get("cntntsId"));
				String paramReqstGroupId = AddonUtil.nvlEmpty(""+paramMap.get("reqstGroupId"));
				if(!reqstGroupId.equals("") && !paramReqstGroupId.equals("") && reqstGroupId.equals(paramReqstGroupId)){
					paramMap.put("reqstGroupId", reqstGroupId);
					reqstListPaging = commonService.selectPageList("sch_rm_reqst.selectUserReqstSttusList", paramMap.getMap(), 10, request);
				}
				else {
					return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
				}
				
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[sttusPage] " + e.getClass().getName() + " : " + e.getMessage());
			}
		}
		
		model.addAttribute("reqstListPaging", reqstListPaging);
		model.addAttribute("content", "nfu/sch/ap/rm/reqstInfoSttus.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	
	/**
	 * 신청 리스트 엑셀 다운로드
	 */
	@SuppressWarnings("unchecked")
	public void reqstExcelDownload(HttpServletResponse response, HttpServletRequest request, CommonMap paramMap,
			@PathVariable("ctx") String sysId) {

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
		
		// 신청 인원 리스트
		List<Map<String, Object>> memberList = null;
		Map iemInfo = new HashMap<>();
		try {
			if (!sysId.equals("apple")) {
				paramMap.put("reqstAt", "Y");
			}
			iemInfo =  commonService.selectMap("sch_rm_reqst.selectReqstGroup", paramMap.getMap());
			memberList = commonService.selectList("sch_rm_reqst.selectReqstMberList", paramMap.getMap());

		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[reqstExcelDownload] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		String reqstSj = (String) paramMap.get("reqstSj");
		String iemUseAt2 = "";
		String iemUseAt3 = "";
		String iemUseAt4 = "";
		String iemUseAt5 = "";
		if(iemInfo !=null){
		 iemUseAt2 = AddonUtil.nvlEmpty(""+iemInfo.get("iemUseAt2"));
		 iemUseAt3 = AddonUtil.nvlEmpty(""+iemInfo.get("iemUseAt3"));
		 iemUseAt4 = AddonUtil.nvlEmpty(""+iemInfo.get("iemUseAt4"));
		 iemUseAt5 = AddonUtil.nvlEmpty(""+iemInfo.get("iemUseAt5"));
		}
		

		// 컬럼 넓이
		sheet.setColumnWidth(0, 2000);
		sheet.setColumnWidth(1, 8000);
		sheet.setColumnWidth(2, 6000);
		sheet.setColumnWidth(3, 6000);
		sheet.setColumnWidth(4, 6000);
		sheet.setColumnWidth(5, 3000);

		// 제목
		sheet.addMergedRegion(new CellRangeAddress(0, 0, 0, 3));
		row = sheet.createRow(0);
			
		cell = row.createCell(0);
		cell.setCellValue(reqstSj);		
		cell.setCellStyle(cellStyle0);

		// 헤더 정보 구성
		row = sheet.createRow(1);
		int cnt = 3;
		cell = row.createCell(0);
		cell.setCellValue("");
		cell.setCellStyle(cellStyle0);

		cell = row.createCell(1);
		cell.setCellValue("신청자");
		cell.setCellStyle(cellStyle0);

		cell = row.createCell(2);
		cell.setCellValue("신청자 이름");
		cell.setCellStyle(cellStyle0);
		
		if(iemUseAt2.equals("Y") || iemInfo == null){
		cell = row.createCell(cnt);
		cell.setCellValue("신청자 연락처(휴대폰)");
		cell.setCellStyle(cellStyle0);
		cnt++;
		}
		if(iemUseAt3.equals("Y") && iemInfo != null){
			cell = row.createCell(cnt);
			cell.setCellValue("이메일");
			cell.setCellStyle(cellStyle0);
			cnt++;
		}
		if(iemUseAt4.equals("Y") && iemInfo != null){
			cell = row.createCell(cnt);
			String etc1 = AddonUtil.nvlEmpty(""+iemInfo.get("etc1"));
			cell.setCellValue(etc1);
			cell.setCellStyle(cellStyle0);
			cnt++;
		}
		if(iemUseAt5.equals("Y") && iemInfo != null){
			cell = row.createCell(cnt);
			String etc2 = AddonUtil.nvlEmpty(""+iemInfo.get("etc2"));
			cell.setCellValue(etc2);
			cell.setCellStyle(cellStyle0);
			cnt++;
		}
		
		cell = row.createCell(cnt);
		cell.setCellValue("신청일");
		cell.setCellStyle(cellStyle0);
		cnt++;

		cell = row.createCell(cnt);
		cell.setCellValue("신청상태");
		cell.setCellStyle(cellStyle0);

		
		// 리스트의 size 만큼 row를 생성
		for (int i = 0; i < memberList.size(); i++) {
			cnt = 3;
			row = sheet.createRow(i + 2);

			cell = row.createCell(0);
			cell.setCellValue(i + 1);
			cell.setCellStyle(cellStyle0);

			cell = row.createCell(1);
			cell.setCellValue(memberList.get(i).get("mberNm") + "(" + memberList.get(i).get("reqstUsid") + ")");
			cell.setCellStyle(cellStyle0);

			cell = row.createCell(2);
			cell.setCellValue(memberList.get(i).get("reqstUsnm") + "");
			cell.setCellStyle(cellStyle0);
			
			if(iemUseAt2.equals("Y") || iemInfo == null){
			cell = row.createCell(cnt);
			cell.setCellValue(memberList.get(i).get("reqstPhone") + "");
			cell.setCellStyle(cellStyle0);
			cnt++;
			}
			if(iemUseAt3.equals("Y") && iemInfo != null){
				cell = row.createCell(cnt);
				cell.setCellValue(memberList.get(i).get("reqstEmail") + "");
				cell.setCellStyle(cellStyle0);
				cnt++;
			}
			if(iemUseAt4.equals("Y") && iemInfo != null){
				cell = row.createCell(cnt);
				cell.setCellValue(memberList.get(i).get("reqstEtc1") + "");
				cell.setCellStyle(cellStyle0);
				cnt++;
			}
			if(iemUseAt5.equals("Y") && iemInfo != null){
				cell = row.createCell(cnt);
				cell.setCellValue(memberList.get(i).get("reqstEtc2") + "");
				cell.setCellStyle(cellStyle0);
				cnt++;
			}
			
			cell = row.createCell(cnt);
			cell.setCellValue(memberList.get(i).get("reqstDt") + "");
			cell.setCellStyle(cellStyle0);
			cnt++;
			cell = row.createCell(cnt);
			String reqstAt = (String) memberList.get(i).get("reqstAt");

			if (reqstAt.equals("Y")) {
				reqstAt = "신청완료";
			} else {
				reqstAt = "신청취소";
			}

			cell.setCellValue(reqstAt);
			cell.setCellStyle(cellStyle0);
		}

		if(memberList != null) {
			//개인정보시스템 접근 이력 등록
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			
			Map mbyMap = new HashMap();
			for(int i=0; i < memberList.size(); i++) {
				mbyMap = (Map)memberList.get(i);
				mbyMap.put("mbyData", mbyMap.get("reqstUsid"));
			}
			
			Map accesMap = new HashMap();
			accesMap.put("sysId", Objects.toString(paramMap.get("sysId"),""));
			accesMap.put("conectTy", "E");
			accesMap.put("menuNm", "온라인 신청 리스트 엑셀 다운로드");
			accesMap.put("downPurpose", Objects.toString(paramMap.get("downPurpose"), "")); //다운로드 목적
			if (request != null && paramMap != null && userInfo != null && memberList != null) {
			CommonUtil.insertIndvdlAccesInfo(request, paramMap, userInfo, accesMap, memberList);
			}
		}
		
		String fileName = "";
		fileName = reqstSj + " - 신청 인원 리스트";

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
			log.debug(this.getClass().getName() + "[reqstExcelDownload] " + e.getClass().getName() + " : " + e.getMessage());
		}
	}
	
	/**
	 * 엑셀다운로드 사유 화면
	 */
	public String excelDownResnPage(String sysId, HttpServletRequest request, CommonMap commonMap, Model model, HttpServletResponse response) {
		return "nfu/sch/ap/rm/excelDownInput";
	}
	
}
