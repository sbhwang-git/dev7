package egovframework.nfu.utlsch;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Component;

import egovframework.nfu.com.service.CommonService;

@Component
public class CommonMenuAccess {

	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;

	@SuppressWarnings("unchecked")
	public boolean menuAccessCheck(HttpServletRequest request, CommonMap paramMap, String sysId, String menuTy) {
		
		paramMap.put("sysId", sysId);
		paramMap.put("menuTy", menuTy);
		
		// 관리시스템일 경우 접근권한 제어는 jsp단에서 처리하도록 한다. (메뉴정보:jsp관리)
		if(sysId.equals("apple")){
			return true;
		}
		
		if (paramMap.containsKey("bbsId") && paramMap.get("bbsId") != null) {
			paramMap.put("cntntsId", paramMap.get("bbsId"));
		}
		
		HttpSession session = request.getSession();
		
		String menuId = null;
		
		/**
		 * dietDetailView.jsp에 dietUpdateForm에 mi가 있는데 쿼리스트링으로도 mi값을 붙여서 request한다.
		 * 그 결과, mi값이 commonMap에서 mi값을 String[] 객체로 전환하여 캐스팅 에러 발생
		 */
		if (paramMap.get("mi") != null && paramMap.get("mi") instanceof String) {
			menuId = (String) paramMap.get("mi");
		} else {
			//menuId = (String) session.getAttribute(session.getId() + sysId + "mi");
			menuId = (String) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + sysId + "mi");
		}
		
		paramMap.put("menuId", menuId);
		
		// alert 메세지 초기화
		request.setAttribute("menuAccessMsg", "접근 권한이 없습니다.");
		
		try {
			// 사용자 정보 조회
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);

			// 시스템 정보조회
			Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);

			if (menuId != null && !"".equals(menuId)) {
				// 메뉴 정보 조회 (menuId)
				Map<String, Object> menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
				
				if (menuInfo != null) {
					// 메뉴 정보 조회 (sysId, menuTy, cntntsId)
					List<Map<String, Object>> menuInfoList = commonService.selectList("sch_mn_menu.selectMenuInfoByOtherInfo", paramMap.getMap());
					
					if (menuInfoList != null && !menuInfoList.isEmpty()) {
						String checkFlag = "N";
						
						// menuId 유효성 체크 
						for (int k = 0; k < menuInfoList.size(); k++) {
							String checkMenuId = String.valueOf(menuInfoList.get(k).get("menuId"));
							
							if (menuId.equals(checkMenuId)) {
								checkFlag = "Y";
								break;
							}
						}
						
						if ("N".equals(checkFlag)) {
							// 잘못된 menuId
							request.setAttribute("menuAccessMsg", "잘못된 접속 정보입니다.");
							return false;
						}
					} else {
						// 잘못된 menuId
						request.setAttribute("menuAccessMsg", "잘못된 접속 정보입니다.");
						return false;
					}
					
					// 메뉴 접근 권한 체크 (menuInfo)
					if (menuInfo != null && menuInfo.get("conectAuthor") != null) {
						String conectAuthor = (String) menuInfo.get("conectAuthor");
						
						if (!CommonAuth.hasAuthForBbs(userInfo, conectAuthor, sysInfo)) {
							// 메뉴 권한 조회
							List<Map<String, Object>> menuAuthGroupList = commonService.selectList("sch_mn_menu.selectMenuAuthGroupList", paramMap.getMap());
							
							if (menuAuthGroupList != null) {
								// 메뉴 권한 체크
								if (!CommonAuth.hasMenuAccessAuth(userInfo, menuAuthGroupList)) {
									return false;
								}
							} else {
								return false;
							}
						}
					}
				} else {
					if ("N".equals(noneMenuIdAccess(paramMap, userInfo, sysInfo))) {
						return false;
					}
				}
			} else {
				if ("N".equals(noneMenuIdAccess(paramMap, userInfo, sysInfo))) {
					return false;
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[menuAccessCheck] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		return true;
	}
	
	@SuppressWarnings("unchecked")
	public String noneMenuIdAccess(CommonMap paramMap, Map<String, Object> userInfo, Map<String, Object> sysInfo) {
		
		String passFlag = "N";
		
		try {
			// 메뉴 정보 조회 (sysId, menuTy, cntntsId)
			List<Map<String, Object>> menuInfoList = commonService.selectList("sch_mn_menu.selectMenuInfoByOtherInfo", paramMap.getMap());
			
			if (menuInfoList != null && !menuInfoList.isEmpty()) {
				String oriMenuId = (String) paramMap.get("menuId");
				
				// 잘못된 menuId 유효성 체크
				if (oriMenuId != null && !"".equals(oriMenuId)) {
					String menuIdCheckFlag = "N";
					
					for (int k = 0; k < menuInfoList.size(); k++) {
						String checkMenuId = String.valueOf(menuInfoList.get(k).get("menuId"));
						
						if (oriMenuId.equals(checkMenuId)) {
							menuIdCheckFlag = "Y";
							break;
						}
					}
					
					if ("N".equals(menuIdCheckFlag)) {
						return menuIdCheckFlag;
					}
				} else {
					// 페이징 처리시 예외 발생으로 인한 menuId 삭제
					paramMap.remove("menuId");
				}
				
				// 메뉴 접근 권한 체크 (menuInfoList)
				for (int i = 0; i < menuInfoList.size(); i++) {
					String conectAuthor = (String) menuInfoList.get(i).get("conectAuthor");
					
					if (CommonAuth.hasAuthForBbs(userInfo, conectAuthor, sysInfo)) {
						// 메뉴 접근 권한 O
						passFlag = "Y";
						break;
					}
				}
				
				if ("N".equals(passFlag)) {
					// 메뉴 권한 조회
					List<Map<String, Object>> menuAuthGroupList = commonService.selectList("sch_mn_menu.selectMenuAuthGroupList", paramMap.getMap());
					
					if (menuAuthGroupList != null) {
						// 메뉴 권한 체크
						if (CommonAuth.hasMenuAccessAuth(userInfo, menuAuthGroupList)) {
							// 메뉴 접근 권한 X / 메뉴 권한 O
							passFlag = "Y";
						}
					}
				}
			} else {
				// 메뉴 정보 X
				passFlag = "Y";
			}		
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[noneMenuIdAccess] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return passFlag;
	}

}