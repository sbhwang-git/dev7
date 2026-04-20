package egovframework.nfu.utlsch;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Vector;

import javax.servlet.http.HttpServletRequest;

import org.apache.log4j.Logger;

import egovframework.nfu.co.na.web.NANttController;

public class CommonAuth {
	
	final static Logger log = Logger.getLogger(CommonAuth.class);
	
	// 권한체크( 권한시퀀스 )
	public static boolean hasAuth(Map userInfo, String authorSeq){
		try{
			if(userInfo == null || !userInfo.containsKey("authList")){
				return false;
			}
			
			List authList = (List)userInfo.get("authList");
			
			if(authList == null || authList.isEmpty()){
				return false;
			}
			
			for(int idx=0; idx<authList.size(); idx++){
				Map author = (Map)authList.get(idx);
				String compareAuthorSeq = "" + author.get("authorSeq");
				if(compareAuthorSeq !=null && compareAuthorSeq.equals(authorSeq)){
					return true;
				}
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 권한체크( 시스템아이디, 권한코드 )
	public static boolean hasAuth(Map userInfo, String sysId, String authorCode){
		try {
			if(userInfo == null || !userInfo.containsKey("authList")){
				return false;
			}
			
			List authList = (List)userInfo.get("authList");
			
			if(authList == null || authList.isEmpty()){
				return false;
			}
			
			// 홈페이지 운영자 권한 체크
			if(hasHomeAdminAuth(userInfo, sysId)){
				return true;
			}
			
			for(int idx=0; idx<authList.size(); idx++){
				Map author = (Map)authList.get(idx);
				String compareSysId = (String)author.get("sysId");
				// authorCode의 경우, Oracle DB의 TAP_AU_AUTHOR_MANAGE 테이블에서 number type 컬럼이므로 java.math.BigDecimal로 casting이 이루어져야 된다. 
				// 또한 java.math.BigDecimal 클래스는 기본적으로 toString() 메서드를 지원한다.
				// 만약 String type의 값으로 출력하기 위해선 String 값("")을 붙여서 강제 casting이 발생되도록 한다.
				String compareAuthorCode = "" + author.get("authorCode");
				if(compareSysId !=null && compareAuthorCode !=null && compareSysId.equals(sysId) && compareAuthorCode.equals(authorCode)){
					return true;
				}
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 권한체크( 시스템아이디+권한코드 )
	public static boolean hasAuthCode(Map userInfo, String authorCode){
		try {
			if(userInfo == null || !userInfo.containsKey("authList")){
				return false;
			}
			
			List authList = (List)userInfo.get("authList");
			
			if(authList == null || authList.isEmpty()){
				return false;
			}
			
			for(int idx=0; idx<authList.size(); idx++){
				Map author = (Map)authList.get(idx);
				String compareAuthorCode = author.get("sysId")+"="+author.get("authorCode");
				if(compareAuthorCode.equals(authorCode)){
					return true;
				}
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuthCode] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 권한체크(권한코드)
	public static boolean hasAuthOnlyCode(Map userInfo, String authorCode){
		try {
			if(userInfo == null || !userInfo.containsKey("authList")){
				return false;
			}
			
			List authList = (List)userInfo.get("authList");
			
			if(authList == null || authList.isEmpty()){
				return false;
			}
			
			for(int idx=0; idx<authList.size(); idx++){
				Map author = (Map)authList.get(idx);
				String compareAuthorCode = ""+author.get("authorCode");
				if(compareAuthorCode.equals(authorCode)){
					return true;
				}
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuthCode] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 소속체크
	public static boolean hasMber(Map userInfo, String insttCode){
		try {
			// 로그인 확인
			if(userInfo == null || userInfo.isEmpty()){
				return false;
			}
			if(insttCode == null){
				return false;
			}
			String memInsttCode = (String)userInfo.get("insttCode");
			if(insttCode.equals(memInsttCode)){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasMber] "+e.getClass().getName()+" : "+e.getMessage());
		}
		
		return false;
	}
	
	// 소속체크
	public static boolean hasMber(Map userInfo, Map sysInfo){
		try {
			// 로그인 확인
			if(userInfo == null || userInfo.isEmpty()){
				return false;
			}
			if(sysInfo == null || sysInfo.get("insttCode") == null){
				return false;
			}
			String memInsttCode = (String)userInfo.get("insttCode");
			if((sysInfo.get("insttCode").toString()).equals(memInsttCode)){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasMber] "+e.getClass().getName()+" : "+e.getMessage());
		}
		
		return false;
	}
	
	// 권한체크( 게시판 권한체크 )
	public static boolean hasAuthForBbs(Map userInfo, String splitAuth, Map sysInfo){
		try {
			String oriSplitAuth = splitAuth;
			if(splitAuth == null){
				return false;
			}
			splitAuth = ","+splitAuth+",";
			// 전체 허용인 경우 0
			if(splitAuth.indexOf(",common=0,") > -1){
				return true;
			}
			// 로그인 확인
			if(userInfo == null || userInfo.isEmpty()){
				return false;
			}
			
			// 본인인증 1
			if(splitAuth.indexOf(",common=1,") > -1){
				return true;
			}
			
			//사용자 정보 체크
			if ( userInfo.get("mberTy") == null || userInfo.get("insttCode") == null ) {
					return false;
			}
			// 소속확인
			String mberInsttCode = (String)userInfo.get("insttCode");
			if(!sysInfo.get("insttCode").equals(mberInsttCode)){
				// 관리자,운영자 권한체크
				if(CommonAuth.hasHomeAdminAuth(userInfo, sysInfo.get("sysId").toString())){
					return true;
				}else{
					return false;
				}
			}
			// 메인권한체크
			if(hasMainAuthForBbs(userInfo, splitAuth, sysInfo, oriSplitAuth)){
				return true;
			}
			

		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuthForBbs] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	
	public static boolean hasMainAuthForBbs(Map userInfo, String splitAuth, Map sysInfo, String oriSplitAuth){
		// 전체 허용 & 개인정보 입력
		if(splitAuth.indexOf(",common=20,") > -1){
			return true;
		}
		// 관리자,운영자 권한체크
		if(CommonAuth.hasHomeAdminAuth(userInfo, sysInfo.get("sysId").toString())){
			return true;
		}
		
		String mberTy = (String)userInfo.get("mberTy");
		int intMberTy = Integer.parseInt(mberTy);
		
		//회원 구분 조회
		if ( userInfo.get("mberTy") == null ) {
			  return false;
		}
		
		// 일반 2 || 졸업생 7 포함 (관리권한목록 표출시 구분 및 졸업에 대한 구조유지를 위해 해당 타입은 내부적으로 일반타입에 포함하여 유지)
		//if(intMberTy == 2 && splitAuth.indexOf(",common=2,") > -1){
		if((intMberTy == 7 || intMberTy == 2) && splitAuth.indexOf(",common=2,") > -1){
			return true;
		}
		// 직원 3
		if(intMberTy == 3 && splitAuth.indexOf(",common=3,") > -1) {
			return true;
		}
		// 기타회원 4
		/*
		if(intMberTy == 4) {
			return true;
		}
		*/
		// 학생 5
		if(intMberTy == 5 && splitAuth.indexOf(",common=5,") > -1) {
			return true;
		}
		// 학부모 6
		if(intMberTy == 6 && splitAuth.indexOf(",common=6,") > -1) {
			return true;
		}
		// 졸업생 7
		/*
		if(intMberTy == 7 && splitAuth.indexOf(",common=7,") > -1) {
			return true;
		}
		*/
		// 교사 8
		if(intMberTy == 8 && splitAuth.indexOf(",common=8,") > -1) {
			return true;
		}
		
		// 담임교사권한자 체크
		if(splitAuth.indexOf(",common=9,") > -1) {
			//학급홈페이지 관리자 or운영자 권한 체크
			if(userInfo.get("clasAuthorTy") != null){
				String clasAuthorTy = userInfo.get("clasAuthorTy").toString(); 	
				int intAuthorTy = Integer.parseInt(clasAuthorTy);
				if(intAuthorTy == 0 || intAuthorTy == 1){
					return true;
				}
			}
		}
		
		Vector authArr = CommonUtil.GetEleFromString(oriSplitAuth, ",");
		
		// 기타권한
		//if( splitAuth.indexOf(",common=4,") > -1 ) {
			if ( userInfo.get("authList") != null ) {
				 // 회원구분 추가시 조건 추가
				 List authList = (List)userInfo.get("authList");
				// 기타권한
				for(int idx=0; idx<authArr.size(); idx++){
					String vectorAuth = (String)authArr.get(idx);
					for(int idx2=0; idx2<authList.size(); idx2++){
						Map auth = (Map)authList.get(idx2);
						String userAuth = AddonUtil.nvlEmpty(""+auth.get("sysId"))+"="+AddonUtil.nvlEmpty(""+auth.get("authorCode"));
						String userAuthCode = AddonUtil.nvlEmpty(""+auth.get("authorCode"));
						if(vectorAuth.equals(userAuth) || vectorAuth.equals(userAuthCode)){
							return true;
						}
					}
				}
					
			}
		//}
		
		// 그룹
		//if (splitAuth.indexOf(",common=19,") > -1) {
	
			if (userInfo.get("grpList") != null) {
				// 그룹리스트
				List grpList = (List) userInfo.get("grpList");
				// 그룹권한
				for (int idx = 0; idx < authArr.size(); idx++) {
					String vectorAuth = (String) authArr.get(idx);
					for (int idx2 = 0; idx2 < grpList.size(); idx2++) {
						Map grp = (Map) grpList.get(idx2);
						String userGroupAuth = AddonUtil.nvlEmpty(""+grp.get("sysId"))+"="+AddonUtil.nvlEmpty(""+grp.get("groupCode"));
						String userGroupAuthCode = AddonUtil.nvlEmpty(""+grp.get("groupCode"));
						if(vectorAuth.equals(userGroupAuth) || vectorAuth.equals(userGroupAuthCode)) {
							return true;
						}
					}
				}
			}
		//}
		
		//vector clear
		authArr.clear();
		return false;
	}
	
	// 권한체크( 학급홈페이지 게시판 권한체크 )
	public static boolean hasAuthForChBbs(Map userInfo, String splitAuth, Map sysInfo){
		try {
			String oriSplitAuth = splitAuth;
			splitAuth = ","+splitAuth+",";
			//전체 허용인 경우 0
			if(splitAuth.indexOf(",common=0,") > -1){
				return true;
			}
			// 로그인 확인
			if(userInfo == null || userInfo.isEmpty()){
				return false;
			}
			
			// 본인인증 1
			if(splitAuth.indexOf(",common=1,") > -1){
				return true;
			}
			
			// 홈페이지 관리자 권한체크
			if(CommonAuth.hasHomeAdminAuth(userInfo, sysInfo.get("sysId").toString())){
				return true;
			}
			// 회원의 학급홈페이지 아이디 조회
			if( userInfo.get("clasHmpgId") != null){
				String mberClasHmpgId = userInfo.get("clasHmpgId").toString();
				String sysClasHmpgId= sysInfo.get("clasHmpgId").toString();
				// 학급홈페이지 아이디 비교 (학급홈페이지 회원 체크)
				if(!sysClasHmpgId.equals(mberClasHmpgId)){
					return false;
				}
				//학급홈페이지 관리자 or운영자 권한 체크
				if(userInfo.get("clasAuthorTy") != null){
					String clasAuthorTy = userInfo.get("clasAuthorTy").toString(); 	
					int intAuthorTy = Integer.parseInt(clasAuthorTy);
					if(intAuthorTy == 0 || intAuthorTy == 1){
						return true;
					}
				}
				// 회원 승인 여부 체크
				if(userInfo.get("clasConfmAt") != null) {
					String clasConfmAt = (String) userInfo.get("clasConfmAt");
					if ( !clasConfmAt.equals("Y") ) {
						  return false;	
					} 
		
				} 
				// 메인권한체크
				if(hasMainAuthForBbs(userInfo, splitAuth, sysInfo, oriSplitAuth)){
					return true;
				}
				
			  }else if(userInfo.get("clubHmpgId") != null){
				  String mberClubHmpgId = userInfo.get("clubHmpgId").toString();
					String sysClubHmpgId= sysInfo.get("clubHmpgId").toString();
					// 동아리 아이디 비교 (동아리 회원 체크)
					if(!sysClubHmpgId.equals(mberClubHmpgId)){
						return false;
					}
					//동아리 관리자 or운영자 권한 체크
					if(userInfo.get("clubAuthorTy") != null){
						String clubAuthorTy = userInfo.get("clubAuthorTy").toString(); 	
						int intAuthorTy = Integer.parseInt(clubAuthorTy);
						if(intAuthorTy == 0 || intAuthorTy == 1){
							return true;
						}
					}
					// 회원 승인 여부 체크
					if(userInfo.get("clubConfmAt") != null) {
						String clubConfmAt = (String) userInfo.get("clubConfmAt");
						if ( !clubConfmAt.equals("Y") ) {
							  return false;	
						} 
			
					} 
					// 메인권한체크
					if(hasMainAuthForBbs(userInfo, splitAuth, sysInfo, oriSplitAuth)){
						return true;
					}
			  }
		
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAuthForChBbs] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
  }
	
	// CRUD 권한 체크
	public static boolean hasAuthForCrud(Map userInfo, String sysId, List manageList) {
		
		// 로그인 확인
		if (userInfo == null || userInfo.isEmpty()) {
			return false;
		}
		
		// 시스템 아이디 확인
		if (sysId == null || sysId.equals("")) {
			return false;
		}
		
		// 총관리자 확인
		if (hasAdminAuth(userInfo)) {
			return true;
		}
		
		// 통합운영자 확인
		if (hasCombineAuth(userInfo)) {
				
				 //관리 시스템 리스트 호출
				 for ( int idx = 0 ; idx < manageList.size() ; idx++ ) {
					 	Map manageMap = (Map) manageList.get(idx);
					 	if (sysId.equals(manageMap.get("sysId"))) {
					 		return true;
					 	}
				 }
		}
		
		// 홈페이지 운영자 & 관리자 확인
		if (hasAuthCode(userInfo, sysId+"=1") || hasAuthCode(userInfo, sysId+"=2") ) {
			return true;
		}
		
		return false;
	}
	
	// 마스터 권한
	public static boolean hasMasterAuth(Map userInfo){
		try {
			if(hasAuthCode(userInfo, "apple=0")){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasMasterAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 시스템 총관리자 권한
	public static boolean hasSuperAuth(Map userInfo){
		try {
			if(hasAuthCode(userInfo, "apple=1") || hasMasterAuth(userInfo) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasSuperAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 시스템 운영자 권한
	public static boolean hasAdminAuth(Map userInfo){
		try {
			if(hasAuthCode(userInfo, "apple=2") || hasSuperAuth(userInfo) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAdminAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 시스템 통합운영자 권한( 여러 홈페이지 관리 )
	public static boolean hasCombineAuth(Map userInfo){
		try {
			if(hasAuthCode(userInfo, "apple=3") || hasAuthCode(userInfo, "apple=6") || hasAdminAuth(userInfo) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasCombineAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 관리자 시스템 접근권한
	public static boolean hasAppleAuth(Map userInfo){
		try {
			if(hasAuthCode(userInfo, "apple=5") || hasCombineAuth(userInfo) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasAppleAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 홈페이지 관리자 권한
	public static boolean hasHomeSuperAuth(Map userInfo, String sysId){
		try {
			if(hasAuthCode(userInfo, sysId+"=1") || hasCombineAuth(userInfo) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasHomeSuperAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 홈페이지 운영자 권한
	public static boolean hasHomeAdminAuth(Map userInfo, String sysId){
		try {
			if(hasAuthCode(userInfo, sysId+"=2") || hasHomeSuperAuth(userInfo, sysId) ){
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasHomeAdminAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	
	// 게시판 관리권한
	public static boolean hasManageBbsAuth(Map userInfo, Map bbsAuth, Map sysInfo, String bbsPrpos){
		try{
			// 홈페이지 운영자 권한 체크
			if(hasHomeAdminAuth(userInfo, sysInfo.get("sysId").toString())){
				return true;
			}
			
			if(bbsPrpos.equals("CLASHMPG")){ //학급홈페이지 게시판인 경우
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String manageAuthor = (String)bbsAuth.get("manageAuthor");
				if(hasAuthForChBbs(userInfo, manageAuthor, sysInfo)){
					return true;
				}
			}else{ //일반 게시판인 경우
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String manageAuthor = (String)bbsAuth.get("manageAuthor");
				if(hasAuthForBbs(userInfo, manageAuthor, sysInfo)){
					return true;
				}	
			}
			
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasManageBbsAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		
		return false;
	}
	
	// 게시판 기능별 권한
	public static boolean hasBbsAuth(Map userInfo, Map bbsAuth, Map sysInfo, String type, String bbsPrpos,HttpServletRequest request){
		try{
			// 게시판 관리 권한 체크
			if(hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)){
				return true;
			}
			if(bbsPrpos.equals("CLASHMPG")){ //학급홈페이지 게시판인 경우
				CommonMap commonMap = new CommonMap(); 
                // 학급홈페이지 기본검증 및 아이디획득
                String clasHmpgId = NANttController.getClasHmpgId(""+request.getParameter("clasHmpgId"),commonMap);
                // 학급홈페이지 정보획득
				Map clasHmpgInfo = NANttController.getClasHmpgInfo(request, clasHmpgId,commonMap);
				Map SchMberInfo = NANttController.getSSchMberInfo(request, clasHmpgId,commonMap);
				
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String typeAuthor = (String)bbsAuth.get(type);
				if((","+typeAuthor+",").indexOf(",common=1,") > -1 
						&& hasAuthForChBbs(userInfo, typeAuthor, clasHmpgInfo)){
					return true;
				}
				else if(hasAuthForChBbs(SchMberInfo, typeAuthor, clasHmpgInfo)){
					return true;
				}
			}else if(bbsPrpos.equals("CLUBHMPG")){
				CommonMap commonMap = new CommonMap(); 
                // 동아리 기본검증 및 아이디획득
                String clubHmpgId = NANttController.getClubHmpgId(""+request.getParameter("clubHmpgId"),commonMap);
                // 동아리 정보획득
				Map clubHmpgInfo = NANttController.getClubHmpgInfo(request, clubHmpgId,commonMap);
				Map SchMberInfo = NANttController.getSSchMberInfo(request, clubHmpgId,commonMap);
				
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String typeAuthor = (String)bbsAuth.get(type);
				if((","+typeAuthor+",").indexOf(",common=1,") > -1 
						&& hasAuthForChBbs(userInfo, typeAuthor, clubHmpgInfo)){
					return true;
				}
				else if(hasAuthForChBbs(SchMberInfo, typeAuthor, clubHmpgInfo)){
					return true;
				}
			}else{ //일반 게시판인 경우
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String typeAuthor = (String)bbsAuth.get(type);
				if(hasAuthForBbs(userInfo, typeAuthor, sysInfo)){
					return true;
				}	
			}
			
		} catch (NullPointerException | IOException | SQLException e) {
			log.debug("CommonAuth [hasBbsAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	/*
	// 게시판 기능별 권한
	public static boolean hasBbsAuth(Map userInfo, Map bbsAuth, Map sysInfo, String type, String bbsPrpos){
		try{
			// 게시판 관리 권한 체크
			if(hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)){
				return true;
			}

			if(bbsPrpos.equals("CLASHMPG")){ //학급홈페이지 게시판인 경우
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String typeAuthor = (String)bbsAuth.get(type);
				if(hasAuthForChBbs(userInfo, typeAuthor, sy`sInfo)){
					return true;
				}
			}else{ //일반 게시판인 경우
				// 관리권한 유무 ( 기능별 권한 && 소속 )
				String typeAuthor = (String)bbsAuth.get(type);
				if(hasAuthForBbs(userInfo, typeAuthor, sysInfo)){
					return true;
				}	
			}
			
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasBbsAuth] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return false;
	}
	*/
	// 온라인 신청 관리자 권한
	public static boolean hasReqstAdminAuth(Map userInfo, String sysId) {

		try {
			if (hasAuthCode(userInfo, sysId + "=11") || hasHomeSuperAuth(userInfo, sysId)) {
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [hasReqstAdminAuth] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		return false;
	}
	
	// 시설물 사용신청 관리자 권한
	public static boolean rentfcltsAdminAuth(Map userInfo, String sysId) {

		try {
			if (hasAuthCode(userInfo, sysId + "=15") || hasHomeSuperAuth(userInfo, sysId)) {
				return true;
			}
		} catch (NullPointerException e) {
			log.debug("CommonAuth [rentfcltsAdminAuth] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		return false;
	}
		
	// 메뉴 권한 체크
	@SuppressWarnings("unchecked")
	public static boolean hasMenuAccessAuth(Map<String, Object> userInfo, List<Map<String, Object>> menuAuthGroupList) {
		
		String returnFlag = "N";

		if (userInfo != null) {
			List<String> menuAuthList = new ArrayList<String>();
			List<String> menuGroupList = new ArrayList<String>();
			
			for (int k = 0; k < menuAuthGroupList.size(); k++) {
				String authorNo = String.valueOf(menuAuthGroupList.get(k).get("authorNo"));
				String authorTy = (String) menuAuthGroupList.get(k).get("authorTy");
				
				if ("A".equals(authorTy)) {
					menuAuthList.add(authorNo);
				}
				
				if ("G".equals(authorTy)) {
					menuGroupList.add(authorNo);
				}
			}
			
			if (menuAuthList != null) {
				List<Map<String, Object>> userAuthList = (List<Map<String, Object>>) userInfo.get("authList");

				if (userAuthList != null) {
					for (int i = 0; i < userAuthList.size(); i++) {
						String authCode = String.valueOf(userAuthList.get(i).get("authorCode"));
						
						if (menuAuthList.contains(authCode)) {
							returnFlag = "Y";
							break;
						}
					}
				}
			}
			
			if ("Y".equals(returnFlag))
				return true;
			
			if (menuGroupList != null) {
				List<Map<String, Object>> userGroupList = (List<Map<String, Object>>) userInfo.get("grpList");

				if (userGroupList != null) {
					for (int j = 0; j < userGroupList.size(); j++) {
						String groupCode = String.valueOf(userGroupList.get(j).get("groupCode"));
						
						if (menuGroupList.contains(groupCode)) {
							returnFlag = "Y";
							break;
						}
					}
				}
			}
		}

		if ("Y".equals(returnFlag)) {
			return true;
		} else {
			return false;
		}
	}	
	// 학급홈페이지 접근 권한 체크
	public static boolean hasChHmpgAuth(Map userInfo, String sysId, Map chAuthor) {
		if(userInfo == null || sysId.isEmpty()) {
			return false;
		}
		try {
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        if(!CommonAuth.hasHomeAdminAuth(userInfo, sysId)) { // 관리자가 아닌경우
    	        if ( chAuthor != null){ // 학급홈페이지 회원인 경우
    	            //학급홈페이지 회원 소유 권한 체크
    	            if ( chAuthor.get("clasAuthorTy") != null){ // 회원소유권한이 있는 경우
    	                String authorTy = chAuthor.get("clasAuthorTy").toString();
    	
    	                //담임 외 접근 불가
    	                if ( !authorTy.equals("0") && !authorTy.equals("1")){ // 담임권한이 아닌경우
    	                	return false;
    	                }
    	            }
    	            else { // 회원소유권한이 없는 경우
    	            	return false;
    	            }
    	        }
    	        else { // 학급홈페이지 회원이 아닌 경우
    	        	return false;
    	        }
	        }
		} catch (NullPointerException e) {
			log.debug("CommonAuth [rentfcltsAdminAuth] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		return true;
	}
}
