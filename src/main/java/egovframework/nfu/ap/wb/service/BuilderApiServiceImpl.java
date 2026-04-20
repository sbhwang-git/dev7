package egovframework.nfu.ap.wb.service;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.Set;
import java.util.stream.Collectors;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.multipart.MultipartRequest;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;

import egovframework.com.cmm.util.EgovStringUtil;
//import egovframework.com.redis.LoginSessionUtil;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonHoliday;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.UtilsCalendar;
import egovframework.nfu.utlsch.WebFilterUtil;

/**
 * 웹빌더 관리 서비스 구현체 (전자정부 프레임워크 구조)
 * 
 * @author 변환됨
 * @since 2025.01.07
 * @version 1.0
 */
@SuppressWarnings("unchecked")
@Service("BuilderApiService")
public class BuilderApiServiceImpl extends EgovAbstractServiceImpl implements BuilderApiService {
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	private CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	/**
	 * 템플릿 조회
	 */
	@Override
	public Map<String, Object> getTemplateInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new HashMap<>();
		resultMap.put("resultAt", "N");
		
		try {
			paramMap.put("sysId", sysId);
			
			Map<String, Object> templatInfo = commonService.selectMap("sch_web_builder.selectTmplatInfo", paramMap.getMap());
			if (templatInfo == null || templatInfo.isEmpty()) {
				resultMap.put("message", "템플릿 정보를 찾을 수 없습니다.");
				return resultMap;
			}
			
			// JSON 파싱 처리
			ObjectMapper mapper = new ObjectMapper();
			JsonNode dataNode = mapper.readTree(templatInfo.get("wbldData").toString());
			Map<String, Object> dataMap = mapper.convertValue(dataNode, Map.class);

			// dataMap을 wbldData 키로 넣기 (putAll 제거)
			resultMap.put("wbldData", dataMap);
			resultMap.put("wbldId", templatInfo.get("wbldId"));
			resultMap.put("resultAt", "Y");
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getTemplateInfo");
			resultMap.put("message", "오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	/**
	 * 템플릿 저장
	 */
	@Override
	public Map<String, Object> insertTemplateInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new HashMap<>();
		resultMap.put("resultAt", "N");
		
		try {
			//사용자 정보 호출
    		Map<String, Object> SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if(SSuserInfo == null) {
    			resultMap.put("message", "사용자 정보를 찾을 수 없습니다.");
    			return resultMap;	
    		}
    		
    		// 관리 시스템 리스트 호출
    		List<?> SSmanageList = (List<?>) SystemSchSessionInfo.getSessionInfo(request, SSuserInfo.get("mberId")+"_manageSysList");
    		
    		//권한체크
    		if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList) ) {
    			resultMap.put("message", "유효하지 않은 요청입니다.");
    			return resultMap;	
    		}
    		
    		final String mberId = Objects.toString(SSuserInfo.get("mberId"), "Undefined");
    		
			paramMap.put("sysId", sysId);
			
			// 기존 템플릿 조회
			Map<String, Object> templatInfo = commonService.selectMap("sch_web_builder.selectTmplatInfo", paramMap.getMap());
			
			if (paramMap.containsKey("wbldData")) {
				   String wbldDataStr = paramMap.get("wbldData").toString();
				   String decodedJson = wbldDataStr
				       .replace("&quot;", "\"")
				       .replace("&amp;", "&")
				       .replace("&lt;", "<")
				       .replace("&gt;", ">")
				       .replace("&#39;", "'");
				   
				   paramMap.put("wbldData", decodedJson);
				}
			
			if(templatInfo != null && !templatInfo.isEmpty()) {
				
				// 템플릿 수정
				paramMap.put("wbldSn", templatInfo.get("wbldSn"));
				if(paramMap.get("wbldId") != null && !paramMap.get("wbldId").toString().equals("")) {
					paramMap.put("wbldId", paramMap.get("wbldId"));
				}else {
					paramMap.put("wbldId", templatInfo.get("wbldId"));
				}
            	paramMap.put("updtId", mberId);
				
				int updateResult = commonService.updateQuery("sch_web_builder.updateTmplat", paramMap.getMap());
				
				if (updateResult > 0) {
					// 히스토리 저장
					paramMap.put("histId", mberId);
					paramMap.put("histType", "UPDATE");
					commonService.insertQuery("sch_web_builder.insertTmplatHist", paramMap.getMap());
					
					resultMap.put("resultAt", "Y");
					resultMap.put("result", true);
					resultMap.put("message", "템플릿이 성공적으로 수정되었습니다.");
				} else {
					resultMap.put("message", "템플릿 수정에 실패했습니다.");
				}
			} else {
				// 템플릿 등록
				paramMap.put("regId", mberId);
				paramMap.put("useAt", "Y");
				
				int insertResult = commonService.insertQuery("sch_web_builder.insertTmplat", paramMap.getMap());
				
				if (insertResult > 0) {
					// 히스토리 저장
					paramMap.put("histType", "INSERT");
					paramMap.put("histId", mberId);
					commonService.insertQuery("sch_web_builder.insertTmplatHist", paramMap.getMap());
					
					resultMap.put("resultAt", "Y");
					resultMap.put("result", true);
					resultMap.put("message", "템플릿이 성공적으로 등록되었습니다.");
				} else {
					resultMap.put("message", "템플릿 등록에 실패했습니다.");
				}
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertTemplateInfo");
			resultMap.put("message", "오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	/**
	 * 템플릿 히스토리 목록 조회
	 */
	@Override
	public Map<String, Object> getTemplateHistoryList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			
			 // pageIndex 기본값 설정 (값이 없을 때만 20을 세팅)
	        String pageIndexStr;
	        if (paramMap.containsKey("pageIndexStr") && paramMap.get("pageIndexStr") != null) {
	            pageIndexStr = paramMap.get("pageIndexStr").toString();
	        } else {
	            pageIndexStr = "20";
	            paramMap.put("pageIndex", pageIndexStr);
	        }
			
			paramMap.put("sysId", sysId);
			
			// 히스토리 목록 조회
			Map<String, Object> historyPaging = commonService.selectPageList("sch_web_builder.selectTmplatHistList", paramMap.getMap(), Integer.parseInt(pageIndexStr), request);
			
			resultMap.put("pageIndexStr", pageIndexStr);
            resultMap.put("historyPaging", historyPaging);
            resultMap.put("resultAt", "Y");
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getTemplateHistoryList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	/**
	 * 템플릿 히스토리 상세 조회
	 */
	@Override
	public Map<String, Object> getTemplateHistoryInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 히스토리 상세 조회
			Map<String, Object> histInfo = commonService.selectMap("sch_web_builder.selectTmplatHistInfo", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("histInfo", histInfo);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getTemplateInfo");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getBbsList(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 게시판 목록 조회
			List<Map<String, Object>> bbsList = commonService.selectList("sch_web_builder.selectBbsNormalList", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("bbsList", bbsList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getBbsList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	/**
	 * 게시판 최근 게시물 조회
	 *
	 * @param bbsId    게시판 식별자
	 * @param paramMap 요청 파라미터 맵(count: 게시물 개수, 기본 5)
	 * @param request  HttpServletRequest 객체
	 * @param response HttpServletResponse 객체
	 * @return 최신 게시물 목록
	 */
	@Override
	public Map<String, Object> getRecentBbsList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new HashMap<>();
		resultMap.put("resultAt", "N");
		
		try {
			// 파라미터 설정
			paramMap.put("count", paramMap.get("count") != null ? paramMap.get("count") : 5);
			
			//Map<String, Object> userInfo = loginSessionUtil.resolveUserInfo(request);
			//Map<String, Object> bestInstt = commonService.selectMap("sm_sys.selectBestInstt", userInfo);
			//paramMap.putAll(CommonUtil.getInsttCode(userInfo, bestInstt));
			
			// bbsId 배열 설정
			String[] menuIdArray = paramMap.get("menuId").toString().split(",");
			List<String> menuIdList = Arrays.asList(menuIdArray);
			paramMap.put("menuIds", menuIdArray);

			// 데이터 조회
			List<Map<String, Object>> recentList = commonService.selectList("sch_web_builder.selectRecentNttList", paramMap.getMap());

			// 결과 구성 - 단순화된 로직
			Map<String, Object> finalResult = buildRecentListResult(recentList, menuIdList);

			resultMap.put("recentList", finalResult);
			resultMap.put("resultAt", "Y");
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getRecentBbsList");
			resultMap.put("message", "오류가 발생했습니다.");
		} catch (Exception e) {
			CommonLog.debug(e, this.getClass(), "getRecentBbsList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getGalleryList(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 포토갤러리 목록 조회
			List<Map<String, Object>> galleryList = commonService.selectList("sch_web_builder.selectBbsGalList", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("galleryList", galleryList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getGalleryList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getGalleryRecent(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			// bbsId를 배열로 변환
			//String[] bbsIds = bbsId.split(",");
			//paramMap.put("bbsIds", bbsIds);
			//paramMap.put("count", paramMap.get("count") != null ? paramMap.get("count") : 4);
			int count = 4;
			if (paramMap.get("count") != null) {
			    count = Integer.parseInt(paramMap.get("count").toString());
			}
			paramMap.put("count", count);
			
			 // menuId → List로 변환
	        String[] menuIdArray = paramMap.get("menuId").toString().split(",");
	        List<String> menuIdList = Arrays.asList(menuIdArray);

	        // MyBatis parameter용 Map에 확실히 반영
	        paramMap.getMap().put("menuIds", menuIdList);

			// 포토갤러리 최근 게시물 조회
			List<Map<String, Object>> recentList = commonService.selectList("sch_web_builder.selectRecentGalList", paramMap.getMap());
			
			// 갤러리 결과 구성
            Map<String, Object> finalResult = buildGalleryResult(recentList, menuIdList);
			
            resultMap.put("recentList", finalResult); 
			resultMap.put("resultAt", "Y");
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getGalleryRecent");
			resultMap.put("resultAt", "N");
			resultMap.put("message", "오류가 발생했습니다.");
		} catch (Exception e) {
			CommonLog.debug(e, this.getClass(), "getGalleryRecent");
			resultMap.put("resultAt", "N");
			resultMap.put("message", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getTodayMenu(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			// 메뉴 링크 조회용
			//은광학교만 다른 식단기능 사용
			if("eungwang-s".equals(sysId)) {
				paramMap.put("menuTy","LINK");
				paramMap.put("menuUrl","/dv/cldr/webSelectDvCalendarView.do");
			}else {
				paramMap.put("menuTy","DIET");
			}
			
			//260407 하청중 => 경남산업고 식단으로 표시 nttSn=100163811
			if("hacheong-m".equals(sysId)) {
				paramMap.put("sysId", "gni-h");
			}
            List<Map<String, Object>> menuList = commonService.selectList("sch_web_builder.selectMenuList", paramMap.getMap());
            if(menuList != null && menuList.size() > 0) {
            	resultMap.put("menuUrl", menuList.get(0).get("menuUrl"));
			}
			
			// 오늘의 식단 조회
			List<Map<String, Object>> dietList = commonService.selectList("sch_web_builder.selectDietNowDate", paramMap.getMap());
			//26-02-26 고향의봄유치원 저녁식사 대신 간식이라고 넣어주세요(점심식사-간식 순)
			if("gohyanguibom-k".equals(sysId) || "gomnae-k".equals(sysId) || "dongmyeon-k".equals(sysId)) {
				if(dietList != null && dietList.size() > 0) {
					for(Map<String, Object> dietItem : dietList) {
						if("저녁식사".equals(dietItem.get("dietTy"))){
							dietItem.put("dietTy", "간식");
						}
					}
				}
			}
			resultMap.put("resultAt", "Y");
			resultMap.put("dietList", dietList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getTodayMenu");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getQuickLinks(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			paramMap.put("menuTy", paramMap.get("menuTy"));
			
			// 바로가기 링크 조회
			List<Map<String, Object>> menuList = commonService.selectList("sch_web_builder.selectMenuList", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("menuList", menuList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getQuickLinks");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getPopupList(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			paramMap.put("popupTy", "Z");
			
			// 팝업 리스트 조회
			List<Map<String, Object>> popupList = commonService.selectList("sch_web_builder.selectPopupListBySysId", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("popupList", popupList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getPopupList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getAcademicSchedule(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 메뉴 링크 조회용
			// 4개 학교만 다른 일정기능 사용
			if("gamcheon-p".equals(sysId) || "ogya-m".equals(sysId) || "gngseumak-h".equals(sysId) || "eungwang-s".equals(sysId)) {
				paramMap.put("menuTy","LINK");
				paramMap.put("menuUrl","/sv/cldr/webSelectSvCalendarView.do");
			}else {
				paramMap.put("menuTy","SCHDUL");
			}
            
            // 문선초 학사일정 콘텐츠 이미지로 사용 예외처리
            if("munsun-p".equals(sysId)) {
            	resultMap.put("menuUrl", "/munsun-p/cm/cntnts/cntntsView.do?mi=574949&cntntsId=24983");
            } else if("ssanggye-p".equals(sysId)) {
            	//쌍계초등학교 일정 많음
            	resultMap.put("menuUrl", "/ssanggye-p/sv/schdulView/schdulCalendarView.do?mi=76287");
            }  else if("ancheong-p".equals(sysId)) {
            	//안청초등학교 일정 많음
            	resultMap.put("menuUrl", "/ancheong-p/sv/schdulView/schdulCalendarView.do?mi=68912");
            } else {
            	List<Map<String, Object>> menuList = commonService.selectList("sch_web_builder.selectMenuList", paramMap.getMap());
            	
                // menuList에서 menuUrl 가져오기
            	if (Arrays.asList("saetbyeol-m", "milseongyeo-m", "uiryeong-k", "ungchon-p", "garam-p", "gh-kwandong-p").contains(sysId)) {
            		if(menuList != null && menuList.size() > 1) {
            			resultMap.put("menuUrl", menuList.get(1).get("menuUrl")); 
            		}
            	}else {
            		if(menuList != null && menuList.size() > 0) {
            			resultMap.put("menuUrl", menuList.get(0).get("menuUrl"));
            		}
            	}
            	
            }
			
			// 학사일정 조회
			List<Map<String, Object>> schdulList = commonService.selectList("sch_web_builder.selectSchduInfoList", paramMap.getMap());

        	String s_date = "";
        	if(paramMap.get("date") != null ) {
        		s_date = (String) paramMap.get("date");
        	}else {
        		s_date = UtilsCalendar.getYear() +"/"+ UtilsCalendar.getMonth();
        	}
			//공휴일 표시(신정, 설날 등)
			Map addMap = new HashMap();
			int holidaySeq = 0;
			String yyyy = paramMap.getArrToStr("date") == null ? CommonUtil.getYear() : paramMap.getArrToStr("date").substring(0, 4);
			List holiList = CommonHoliday.isLegalHoliday(yyyy);
			for ( int hi = 0 ; hi < holiList.size() ; hi ++){				
				addMap = (HashMap) holiList.get(hi);
	        	String bgnde = Objects.toString(addMap.get("bgnde"),"");  
				if(s_date.substring(0,7).equals(bgnde.substring(0,7))) {
					addMap.put( "schdulSeq", ("holiday" + holidaySeq));
					addMap.put( "schdulTitle", addMap.get("schdulTitle"));
					addMap.put( "endde", addMap.get("bgnde"));		
					addMap.put( "alldayAt", "Y");		
					addMap.put( "color", "#F78181");
					schdulList.add(addMap);
					addMap = new HashMap();
				}
				holidaySeq++;
			}
			
			//대체휴일 리스트 호출
			List alterList = CommonHoliday.isAlternative(yyyy);
			for ( int al = 0 ; al < alterList.size() ; al ++){
				addMap = (HashMap) alterList.get(al);
	        	String bgnde = Objects.toString(addMap.get("bgnde"),"");  
				if(s_date.substring(0,7).equals(bgnde.substring(0,7))) {
					addMap.put( "schdulSeq", ("holiday" + holidaySeq));
					addMap.put( "schdulTitle", addMap.get("schdulTitle"));
					addMap.put( "endde", addMap.get("bgnde"));
					addMap.put( "alldayAt", "Y");
					addMap.put( "color", "#F78181");		
					schdulList.add(addMap);
					addMap = new HashMap();
				}
				holidaySeq++;
			}		
			
			Set<String> seenKeys = new HashSet<>();
			//신정, 설날 등 중복 제거
			List<Map<String, Object>> distinctList = schdulList.stream()
		            .filter(map -> {
		                Object valueA = map.get("endde");
		                Object valueB = map.get("schdulTitle");
		                
		                String compositeKey = String.valueOf(valueA) + "|" + String.valueOf(valueB);
		                return seenKeys.add(compositeKey);
		            })
		            .sorted(Comparator.comparing(map -> map.get("endde").toString()))
		            .collect(Collectors.toList());
			resultMap.put("resultAt", "Y");
			resultMap.put("schdulList", distinctList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getAcademicSchedule");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> uploadImage(String sysId, CommonMap paramMap, HttpServletRequest request) {
		
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		resultMap.put("resultAt", "N"); // 기본값
		
		try {
			// 로그인 사용자 정보 조회
			Map<String, Object> SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	
			if(SSuserInfo == null) {
				resultMap.put("resultAt", "N");
	            resultMap.put("message", "사용자 정보가 없습니다.");
	            
	            return resultMap;
			}			
			
			 // 관리 시스템 리스트 호출
			List<?> SSmanageList = (List<?>) SystemSchSessionInfo.getSessionInfo(request, SSuserInfo.get("mberId")+"_manageSysList");
			
	        // 권한 검증
	        if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
	            resultMap.put("resultAt", "N");
	            resultMap.put("resultMessage", "관리자 권한이 없습니다.");
	            
	            return resultMap;
	        }
	        
			paramMap.put("regId", Objects.toString(SSuserInfo.get("mberId"), "Undefined"));
			paramMap.put("sysId", sysId);
			paramMap.put("fileSavePath", sysId);
	        paramMap.put("fileExtFolder", "builder");
	        
	        MultipartRequest multipartReq = (MultipartRequest) request;
	        List<Map<String, Object>> fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
			
	        if (!fileList.isEmpty()) {
	            Map<String, Object> fileInfo = fileList.get(0);
	            String wbldImagePath = fileInfo.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
	            String wbldImageNm = fileInfo.get("streFileNm").toString();
	            String wbldOrignlNm = fileInfo.get("orignlFileNm").toString();

	            //이미지 순번 조회
	            int wbldImageSn = (int) commonService.selectObject("sch_web_builder.selectWbldImageSn", paramMap.getMap());
	            
	            paramMap.put("wbldImageSn", wbldImageSn);
	            paramMap.put("wbldImagePath", wbldImagePath);
	            paramMap.put("wbldImageNm", wbldImageNm);
	            paramMap.put("wbldImageOrignlNm", wbldOrignlNm);

	            int insertResult = commonService.insertQuery("sch_web_builder.insertImage", paramMap.getMap());
	            
	            if (insertResult > 0) {
	            	// 6. 결과값 세팅
		            resultMap.put("wbldImageSn", paramMap.get("wbldImageSn"));
		            resultMap.put("wbldImageOrignlNm", wbldOrignlNm);
		            resultMap.put("wbldImagePath", wbldImagePath);
					resultMap.put("resultAt", "Y");
					resultMap.put("resultMessage", "이미지가 성공적으로 업로드되었습니다.");
				} else {
					resultMap.put("resultCode", "FAIL");
					resultMap.put("resultMessage", "이미지 업로드에 실패했습니다.");
				}
	        } else {
	        	resultMap.put("resultAt", "N");
	            resultMap.put("message", "파일 업로드에 실패했습니다.");
	        }
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "uploadImage");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getImageList(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 이미지 목록 조회
			List<Map<String, Object>> imageList = commonService.selectList("sch_web_builder.selectImageList", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("imageList", imageList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getImageList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> deleteImage(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// wbldImageSn 배열 검증
	        Object wbldImageSnObj = paramMap.get("wbldImageSn");
	        if (wbldImageSnObj == null) {
	            resultMap.put("resultMessage", "삭제할 이미지 정보가 없습니다.");
	            return resultMap;
	        }

	        List<String> wbldImageSnList = new ArrayList<>();

	        if (wbldImageSnObj != null) {
	            if (wbldImageSnObj instanceof List<?>) {
	                for (Object obj : (List<?>) wbldImageSnObj) {
	                    wbldImageSnList.add(String.valueOf(obj));
	                }
	            } else if (wbldImageSnObj.getClass().isArray()) {
	                int length = java.lang.reflect.Array.getLength(wbldImageSnObj);
	                for (int i = 0; i < length; i++) {
	                    Object obj = java.lang.reflect.Array.get(wbldImageSnObj, i);
	                    wbldImageSnList.add(String.valueOf(obj));
	                }
	            } else {
	                wbldImageSnList.add(String.valueOf(wbldImageSnObj));
	            }
	        }
	        
	        if (wbldImageSnList.isEmpty()) {
	            resultMap.put("resultMessage", "삭제할 이미지가 없습니다.");
	            return resultMap;
	        }
	        
	        //사용자 정보 호출
    		Map<String, Object> SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if(SSuserInfo == null) {
    			resultMap.put("resultAt", "N");
    			resultMap.put("resultMessage", "사용자 정보를 찾을 수 없습니다.");
    			
	            return resultMap;
    		}
    		
            // 관리 시스템 리스트 호출
    		List<?> SSmanageList = (List<?>) SystemSchSessionInfo.getSessionInfo(request, SSuserInfo.get("mberId")+"_manageSysList");
    		
            // 권한 검증
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                resultMap.put("resultAt", "N");
                resultMap.put("resultMessage", "관리자 권한이 없습니다.");
                
                return resultMap;
            }

	        // 전체 이미지 정보 조회 (권한 검증 및 파일 경로 확보용)
	        paramMap.put("wbldImageSnList", wbldImageSnList);
	        List<Map<String, Object>> imageList = commonService.selectList("sch_web_builder.selectImageList", paramMap.getMap());
	        
	        if(imageList == null || imageList.size() == 0) {
	        	resultMap.put("resultCode", "FAIL");
				resultMap.put("resultMessage", "삭제할 파일이 존재하지 않습니다.");
				
				return resultMap;
	        }

	        String filePath = "";
	        String tempFilePath = "";
	        for (Map<String, Object> imageInfo : imageList) {
	            // 파일 삭제
	            if (imageInfo.get("wbldImagePath") != null) {
	                filePath = imageInfo.get("wbldImagePath").toString();
	                //경로 필터링
	                tempFilePath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + filePath);
	    			
	                File file = new File(tempFilePath);
	                if (file.exists()) {
	                    commonFileService.fileDelete(filePath);
	                } else {
	                	resultMap.put("resultCode", "FAIL");
	    				resultMap.put("resultMessage", "삭제할 파일이 존재하지 않습니다.");
	    				
	    				return resultMap;
	                }
	            }
	        }
			
			// 이미지 삭제
			int deleteResult = commonService.deleteQuery("sch_web_builder.deleteImageList", paramMap.getMap());
			
			if (deleteResult > 0) {
				resultMap.put("resultAt", "Y");
				resultMap.put("resultMessage", "이미지가 성공적으로 삭제되었습니다.");
			} else {
				resultMap.put("resultCode", "FAIL");
				resultMap.put("resultMessage", "이미지 삭제에 실패했습니다.");
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteImage");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> getPopularTemplates(HttpServletRequest request, CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			// 인기 템플릿 조회
			List<Map<String, Object>> popularTemplateList = commonService.selectList("sch_web_builder.selectPopularTemplates", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("popularTemplateList", popularTemplateList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "getPopularTemplates");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}
	
	@Override
	public Map<String, Object> selectLinkList(String sysId, HttpServletRequest request, HttpServletResponse response,
			CommonMap paramMap) {
		Map<String, Object> resultMap = new LinkedHashMap<String, Object>();
		
		try {
			paramMap.put("sysId", sysId);
			
			// 퀵메뉴 리스트 조회
			List<Map<String, Object>> linkList = commonService.selectList("sch_web_builder.selectLinkList", paramMap.getMap());
			
			resultMap.put("resultAt", "Y");
			resultMap.put("linkList", linkList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectLinkList");
			resultMap.put("resultAt", "N");
			resultMap.put("resultMessage", "시스템 오류가 발생했습니다.");
		}
		
		return resultMap;
	}

	/**
	 * JSON 응답 작성
	 */
	private void writeJsonResponse(HttpServletResponse response, Object data) {
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			response.setContentType("application/json");
			Gson gson = new Gson();
			String result = gson.toJson(data);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "writeJsonResponse");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
	}
	
	/**
	 * 조회 결과를 게시판별로 구성하는 메서드
	 */
	private Map<String, Object> buildRecentListResult(List<Map<String, Object>> recentList, List<String> requestedBbsIds) {
		Map<String, Object> finalResult = new LinkedHashMap<>();
		String currentBbsId = null;
		Map<String, Object> currentBbs = null;
		
		for (Map<String, Object> item : recentList) {
			String menuId = item.get("menuId").toString();
			
			if (!menuId.equals(currentBbsId)) {
				currentBbsId = menuId;
				currentBbs = new HashMap<>();
				String bbsSj = (String) item.get("bbsSj");
				bbsSj = WebFilterUtil.getSecReverseTxt(bbsSj);
				bbsSj = WebFilterUtil.getRemoveTag(bbsSj);
				currentBbs.put("bbsSj", bbsSj);
				currentBbs.put("menuUrl", item.get("menuUrl"));
				currentBbs.put("nttList", new ArrayList<Map<String, Object>>());
				finalResult.put(menuId, currentBbs);
			}
			
			if (item.get("nttSn") != null) {
				Map<String, Object> post = createPostMap(item);
				if(currentBbs != null) {
					((List<Map<String, Object>>) currentBbs.get("nttList")).add(post);
				}
			}
			
			//게시판 카테고리 추가 (행정 - 창원교육역사의전당) 
			if (item.get("bbsId") != null && item.get("bbsId").toString().equals("3536") && item.get("menuId") != null && item.get("menuId").toString().equals("9061")) {
				if(currentBbs != null) {
					currentBbs.put("categoryList", new ArrayList<Map<String, Object>>());
					
					Map<String, Object> cate = new HashMap<>();
					cate.put("categoryMenuUrl", item.get("menuUrl") + "&srch_aditCol1=" + item.get("aditCol1"));
					cate.put("category", item.get("category"));
					
					((List<Map<String, Object>>) currentBbs.get("categoryList")).add(cate);
				}
			}
		}
		
		// 요청했지만 결과에 없는 게시판들 추가 (빈 객체)
		addMissingBoards(finalResult, requestedBbsIds);
		
		return finalResult;
	}
	
	/**
	 * 갤러리 조회 결과를 게시판별로 구성하는 메서드
	 */
	private Map<String, Object> buildGalleryResult(List<Map<String, Object>> recentList, List<String> requestedMenuIds) {
		Map<String, Object> finalResult = new LinkedHashMap<>();
		String currentMenuId = null;
		Map<String, Object> currentGallery = null;
		
		for (Map<String, Object> item : recentList) {
			String menuId = item.get("menuId").toString();
			
			if (currentMenuId == null || !currentMenuId.equals(menuId)) {
				currentMenuId = menuId;
				currentGallery = new HashMap<>();
				currentGallery.put("bbsSj", item.get("bbsSj"));
				currentGallery.put("menuUrl", item.get("menuUrl"));
				currentGallery.put("galleryList", new ArrayList<Map<String, Object>>());
				finalResult.put(menuId, currentGallery);
			}
			
			if (item.get("nttSn") != null) {
				Map<String, Object> galleryItem = createGalleryItem(item);
				((List<Map<String, Object>>) currentGallery.get("galleryList")).add(galleryItem);
			}
		}
		
		// 요청했지만 결과에 없는 갤러리들 추가
		for (String requestedMenuId : requestedMenuIds) {
			String trimmedMenuId = requestedMenuId.trim();
			if (!finalResult.containsKey(trimmedMenuId)) {
				Map<String, Object> emptyGallery = new HashMap<>();
				emptyGallery.put("bbsSj", "");
				emptyGallery.put("menuUrl", "");
				emptyGallery.put("galleryList", new ArrayList<Map<String, Object>>());
				finalResult.put(trimmedMenuId, emptyGallery);
			}
		}
		
		return finalResult;
	}
	
	/**
	 * 게시물 맵 생성 (게시판 정보 제외)
	 */
	private Map<String, Object> createPostMap(Map<String, Object> item) {
		Map<String, Object> post = new HashMap<>();
		post.put("nttSn", item.get("nttSn"));
		
		String nttSj = "";
		// 게시물 제목 체크
		if (item.get("nttSj") != null && item.get("nttSj") != "") {
			nttSj = (String) item.get("nttSj");
			nttSj = WebFilterUtil.getSecReverseTxt(nttSj);
			nttSj = WebFilterUtil.getRemoveTagForWb(nttSj);
		}
		post.put("nttSj", nttSj);
		
		String nttCn = "";
		// 게시물 내용 체크
		if (item.get("nttCn") != null && item.get("nttCn") != "") {
			nttCn = (String) item.get("nttCn");
			nttCn = WebFilterUtil.getSecReverseTxt(nttCn);
			nttCn = WebFilterUtil.getRemoveTagForWb(nttCn);
		}

		post.put("nttCn", nttCn);
		
		post.put("regId", item.get("regId"));
		post.put("regNm", item.get("regNm"));
		post.put("regDt", item.get("regDt"));
		post.put("bbsId", item.get("bbsId"));
		post.put("category", item.get("category"));
		post.put("regDtChar", item.get("regDtChar"));
		post.put("rsn", item.get("rsn"));
		post.put("nttLink", item.get("nttLink"));
		return post;
	}
	
	/**
	 * 갤러리 아이템 생성 (파일 정보 포함)
	 */
	private Map<String, Object> createGalleryItem(Map<String, Object> item) {
		Map<String, Object> galleryItem = new HashMap<>();
		galleryItem.put("nttSn", item.get("nttSn"));
		galleryItem.put("nttSj", item.get("nttSj"));
		galleryItem.put("nttCn", item.get("nttCn"));
		galleryItem.put("nttLink", item.get("nttLink"));
		galleryItem.put("regId", item.get("regId"));
		galleryItem.put("regNm", item.get("regNm"));
		galleryItem.put("regDt", item.get("regDt"));
		galleryItem.put("regDtChar", item.get("regDtChar"));
		
		// 파일 정보
		galleryItem.put("fileSn", item.get("fileSn"));
		galleryItem.put("fileNm", item.get("fileNm"));
		galleryItem.put("flpth", item.get("flpth"));
		galleryItem.put("thumbFilpth", item.get("thumbFilpth"));
		if(item.get("thumbFilpth") == null) {
			galleryItem.put("thumbFilpth", "/images/sch/co/na/noImg.gif");
		}
		galleryItem.put("rsn", item.get("rsn"));
		
		return galleryItem;
	}
	
	/**
	 * 요청했지만 결과에 없는 게시판들을 빈 객체로 추가
	 */
	private void addMissingBoards(Map<String, Object> finalResult, List<String> requestedBbsIds) {
		for (String requestedBbsId : requestedBbsIds) {
			String trimmedBbsId = requestedBbsId.trim();
			if (!finalResult.containsKey(trimmedBbsId)) {
				Map<String, Object> emptyBbs = new HashMap<>();
				emptyBbs.put("bbsSj", "");
				emptyBbs.put("menuUrl", "");
				emptyBbs.put("nttList", new ArrayList<Map<String, Object>>());
				finalResult.put(trimmedBbsId, emptyBbs);
			}
		}
	}
	
	/**
	 * 메뉴 URL 생성
	 */
	private String buildMenuUrl(String menuTy, String menuUrl, String menuId, String cntntsId) {
		StringBuilder url = new StringBuilder();
		
		switch (menuTy) {
			case "BBS":
				url.append(menuUrl).append("?mi=").append(menuId)
				   .append("&bbsId=").append(cntntsId);
				break;
			case "SUB":
				url.append(menuUrl).append("?mi=").append(menuId)
				   .append("&cntntsId=").append(cntntsId);
				break;
			case "MENU":
				url.append("#");
				break;
			default:
				url.append(menuUrl).append("?mi=").append(menuId);
				break;
		}
		
		return url.toString();
	}
	
	
	/**
     * 웹빌더 템플릿
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String builderTemplates(String sysId, String type, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		if(EgovStringUtil.isEmpty(sysId)) {
    	   		return CommonUtil.alertCloseException(response, "홈페이지 정보를 찾을 수 없습니다.");	
    	   	}
        	
    	   	//사용자 정보 호출
    		Map<String, Object> SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if(SSuserInfo == null) {
    			return CommonUtil.alertCloseException(response, "사용자 정보를 찾을 수 없습니다.");	
    		}
    		
    		// 관리 시스템 리스트 호출
    		List<?> SSmanageList = (List<?>) SystemSchSessionInfo.getSessionInfo(request, SSuserInfo.get("mberId")+"_manageSysList");
    		
    		//권한체크
    		if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList) ) {
    			
    			return "nfu/sch/ap/am/invalidReq";	
    		}
	
		   	model.addAttribute("returnSysId", sysId);
		   	
		   	// type이 없으면 기본값 editor로 세팅
		    if (type == null || type.isEmpty()) {
		        type = "editor";
		        
		        commonMap.put("sysId", sysId);
		        Map<String, Object> wbTemplatInfo = commonService.selectMap("sch_web_builder.selectTmplatInfo", commonMap.getMap());
		        if (wbTemplatInfo == null || wbTemplatInfo.isEmpty()) {
		        	type = "";
		        }
		    }
		    model.addAttribute("type", type);
	    
	    } catch (IOException e) {
	    	CommonLog.debug(e, this.getClass(), "builderTemplates");
	    	return CommonUtil.alertCloseException(response, "알 수 없는 오류가 발생하였습니다.");	
		} catch (SQLException e) {
			CommonLog.debug(e, this.getClass(), "builderTemplates");
			return CommonUtil.alertCloseException(response, "알 수 없는 오류가 발생하였습니다.");	
		} 
        
        return "forward:/apple.jsp";
    }
    
}