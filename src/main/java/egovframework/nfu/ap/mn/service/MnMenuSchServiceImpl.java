package egovframework.nfu.ap.mn.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;
import com.google.gson.JsonObject;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@SuppressWarnings("unchecked")
@Service("MnMenuSchService")
public class MnMenuSchServiceImpl extends EgovAbstractServiceImpl implements MnMenuSchService {
	
	@Resource(name = "commonService")
	CommonService commonService;

	Logger log = Logger.getLogger(this.getClass());
	
	
	/**
	 * 메뉴 리스트 생성
	 * @param list
	 */
	protected String makeMenuList(List<Map<String, Object>> list) {
		
		StringBuffer sb = new StringBuffer();
		
		for (int i = 0; i < list.size(); i++) {
			// 메뉴 레벨
			int menuLevel = Integer.parseInt(list.get(i).get("menuLevel") + "");
			//메뉴타입
			String menuTy = String.valueOf(list.get(i).get("menuTy"));
			// 메뉴 아이디
			String menuId = String.valueOf(list.get(i).get("menuId"));
			// 메뉴 명
			String menuNm = (String) list.get(i).get("menuNm");
			// 상위 메뉴 아이디
			String thisUpperMenuId = String.valueOf(list.get(i).get("upperMenuId"));
			
			// 메뉴 사용여부 
			String useAt = (String) list.get(i).get("useAt");
			if ( useAt.equals("Y") ) {
				useAt = "";
			} else {
				useAt = "<span class='menuNoUse btn_red'>미사용<span>";
			}
			
			//탭 메뉴 여부
			String tabAt = "";
			String tabVisible = "";
			if ( list.get(i).get("tabAt") != null ) {
				  tabAt = (String) list.get(i).get("tabAt");
				  if ( tabAt.equals("Y") ) {
					 	tabVisible= "&nbsp;<img src='/images/sch/ap/mn/icon_tab.png' style='width:40px' />";
				  } else {
					 tabVisible = "";
				 }
					 
			} else {
				tabAt = "N";
				tabVisible = "";
			}
			
			
			int prevMenuLevel = 0;
			
			if (i > 0) {
				prevMenuLevel = Integer.parseInt(list.get(i - 1).get("menuLevel") + "");	
			}
			
			String nextUpperMenuId = "";
			int nextMenuLevel = 0;
			String sysId = String.valueOf(list.get(i).get("sysId"));
			String cntntsId =String.valueOf(list.get(i).get("cntntsId"));
			String url = String.valueOf(list.get(i).get("menuUrl"));
			String link = "";
			String domain = "";
			
			
			Map paramMap = new HashMap<>();
			paramMap.put("sysId",sysId);
			Map domnMap = null;
			try{
				domnMap = commonService.selectMap("sch_mn_menu.selectMainDomnInfo", paramMap);
			} catch (SQLException | IOException e) {
				log.debug(this.getClass().getName() + "[selectMainDomnInfo] " + e.getClass().getName() + " " + e.getMessage());
			}
			
			if(domnMap != null){
				domain = "http://"+AddonUtil.nvlEmpty(""+domnMap.get("sysDomn"));
				
			}else{
				domain= "http://helpsc.cne.go.kr";
			}
				
			if(menuTy.equals("BBS")){
				 link = domain+url+"?mi="+menuId+"&bbsId="+cntntsId;
			}else if(menuTy.equals("SUB")){
				link = domain+url+"?mi="+menuId+"&cntntsId="+cntntsId;
			}else if(menuTy.equals("LINK")){
				link = url;
			}else if(menuTy.equals("MENU")){
				link = domain+"/"+sysId+"/main.do";
			}else{ 
				link = domain+url+"?mi="+menuId;
			}
			
			String menuTyEXCP ="@DATASCHDUL@SCHLSTATE@MENU@VISITORSBOOK@LINK@OPENAPI@RCRITPBLANC@CIVCOMPINFO@";
			if(AddonUtil.basicFind(menuTyEXCP, "@"+ menuTy + "@")){
				menuTy = "";
			}
			String menuTyBtn ="";
			if("".equals(menuTy)){
				menuTyBtn ="&nbsp;<button class='btn_S btn_dark' disabled type='button' data-id='" + menuId + "' data-ty='" + menuTy + "'>관리</button>";
			}else{
				menuTyBtn = "&nbsp;<button class='btn_S btn_blue menuManage clickAble' type='button' data-cn='"+cntntsId+"' data-id='" + menuId + "' data-ty='" + menuTy + "'>관리</button>";	
			}
			String menuInsert = "&nbsp;<button  type='button'  data-id='" + menuId + "' data-level='"+menuLevel+"' class='clickAble btn_S btn_sky btnInsert'>추가</button>";

			
			
			
		
			
			if (i != list.size() - 1) {
				// 다음 순서 메뉴의 상위 메뉴 아이디
				nextUpperMenuId = String.valueOf(list.get(i + 1).get("upperMenuId"));
				// 다음 순서 메뉴의 메뉴 레벨
				nextMenuLevel = Integer.parseInt(list.get(i + 1).get("menuLevel") + "");
			}
			
			if (menuLevel == 1) {
				sb.append("<li id='menuId_" + menuId + "' data-area=" + menuLevel + " data-ty="+ tabAt +" >");
					sb.append("<div><button class='btn_S btn_default' type='button' id='btnSave'>이동</button>"+menuInsert+"&nbsp;<button class='btn_S btn_green menuDetail clickAble' type='button' data-id='" + menuId + "' data-nm='" + menuNm + "'>설정</button>"+menuTyBtn+"&nbsp;&nbsp;<a class=' clickAble' href='"+link+"' target='_blank' data-id='" + menuId + "' data-nm='" + menuNm + "'>" + menuNm + " " + tabVisible+useAt+ "</a></div>");
				// 현재 메뉴가 다음 메뉴의 상위 메뉴가 아닐 경우 닫는다. ( 단일 메뉴 )
				if (!menuId.equals(nextUpperMenuId)) {
					sb.append("</li>");
				}
			
			} else if (menuLevel == 2) {
				// 이전 메뉴의 하위 메뉴 일 때 ul 생성 
				if (menuLevel != prevMenuLevel && menuLevel > prevMenuLevel) {
					sb.append("<ul style='display: none;'>");
				}						
				
				sb.append("	<li id='menuId_" + menuId + "' data-area=" + menuLevel + " data-ty="+ tabAt +" >");
					sb.append("		<div><button class='btn_S btn_default' type='button' id='btnSave'>이동</button>"+menuInsert+"&nbsp;<button class='btn_S btn_green menuDetail clickAble' type='button' data-id='" + menuId + "' data-nm='" + menuNm + "'>설정</button>"+menuTyBtn+"&nbsp;&nbsp;<a class='clickAble' href='"+link+"' target='_blank' data-id='" + menuId + "' data-nm='" + menuNm + "'>" + menuNm + " " + tabVisible+useAt+" </a></div>");
				
				// 현재 메뉴가 다음 메뉴의 상위메뉴가 아닐 경우 닫는다.
				if (!menuId.equals(nextUpperMenuId)) {
					sb.append("		</li>");
					
					// 다음 메뉴가 1차 메뉴 인경우
					if (menuLevel > nextMenuLevel && nextMenuLevel == 1) {
						sb.append("	</ul>");
					}							
					
					// 현재 메뉴의 상위 메뉴와 다음 메뉴의 상위 메뉴가 다를 때 닫는다.
					if (!thisUpperMenuId.equals(nextUpperMenuId)) {
						sb.append("</li>");
					}
				} 
			} else if (menuLevel == 3) {
				// 이전 메뉴의 하위 메뉴 일 때 ul 생성 
				if (menuLevel != prevMenuLevel && menuLevel > prevMenuLevel) {
					sb.append("			<ul style='display: none;'>");
				}
				
				sb.append("<li id='menuId_" + menuId + "' data-area=" + menuLevel + " data-ty="+ tabAt +" >");
					sb.append("	<div><button class='btn_S btn_default' type='button' id='btnSave'>이동</button>"+menuInsert+"&nbsp;<button class='btn_S btn_green menuDetail clickAble' type='button' data-id='" + menuId + "' data-nm='" + menuNm + "'>설정</button>"+menuTyBtn+"&nbsp;&nbsp;<a class='clickAble' href='"+link+"' target='_blank' id='menuNm' data-id='" + menuId + "' data-nm='" + menuNm + "'>" + menuNm + " " + tabVisible+useAt+ "</a></div>");
				
				// 현재 메뉴가 다음 메뉴의 상위메뉴가 아닐 경우 닫는다.
				if (!menuId.equals(nextUpperMenuId)) {
					sb.append("		</li>");
					
					// 다음 메뉴가 1차, 2차 인경우
					if (menuLevel > nextMenuLevel) {
						if ( nextMenuLevel == 0 ||  nextMenuLevel == 1 ) {
							 sb.append("	</ul>");	
							 sb.append("	 </li>");	
							 sb.append("	  </ul>");
							 
						} else {
							sb.append("	</ul>");
						}
					}							
					
					// 현재 메뉴의 상위 메뉴와 다음 메뉴의 상위 메뉴가 다를 때 닫는다.
					if (!thisUpperMenuId.equals(nextUpperMenuId)) {
						sb.append("</li>");
					}
				} 
				
			//} else if ( menuLevel == 4 && tabAt.equals("Y") ) {
			} else if ( menuLevel == 4 ) {
				
				// 이전 메뉴의 하위 메뉴 일 때 ul 생성 
				if (menuLevel != prevMenuLevel && menuLevel > prevMenuLevel) {
					sb.append("			<ul style='display: none;'>");
				}
				
				sb.append("<li id='menuId_" + menuId + "' data-area=" + menuLevel + " data-ty="+ tabAt +" >");
					sb.append("	<div><button class='btn_S btn_default' type='button' id='btnSave'>이동</button>"+menuInsert+"&nbsp;<button class='btn_S btn_green menuDetail clickAble' type='button' data-id='" + menuId + "' data-nm='" + menuNm + "'>설정</button>"+menuTyBtn+"&nbsp;&nbsp;<a class='clickAble' href='"+link+"' target='_blank' id='menuNm' data-id='" + menuId + "' data-nm='" + menuNm + "'>" + menuNm + " " + tabVisible+useAt+ "</a></div>");
				
				// 현재 메뉴가 다음 메뉴의 상위메뉴가 아닐 경우 닫는다.
				if (!menuId.equals(nextUpperMenuId)) {
					sb.append("		</li>");
					
					// 다음 메뉴가 1차, 2차, 3차 인경우
					if (menuLevel > nextMenuLevel) {
						if ( nextMenuLevel == 0 || nextMenuLevel == 1 ) {
							 sb.append("	</ul>");
							 sb.append("	 </li>");	
							 sb.append("	  </ul>");
							 sb.append("	   </li>");	
							 sb.append("	    </ul>");
							 
						} else if ( nextMenuLevel == 2 ) {
							sb.append("	</ul>");
							sb.append("	 </li>");	
							sb.append("	  </ul>");
							
						} else {
							sb.append("	</ul>");
						}
					}							
					
					// 현재 메뉴의 상위 메뉴와 다음 메뉴의 상위 메뉴가 다를 때 닫는다.
					if (!thisUpperMenuId.equals(nextUpperMenuId)) {
						sb.append("</li>");
					}
				} 
				
			//} else if ( menuLevel == 5 && tabAt.equals("Y") ) {
			} else if ( menuLevel == 5 ) {
				
				// 이전 메뉴의 하위 메뉴 일 때 ul 생성 
				if (menuLevel != prevMenuLevel && menuLevel > prevMenuLevel) {
					sb.append("			<ul style='display: none;'>");
				}
				
				sb.append("<li id='menuId_" + menuId + "' data-area=" + menuLevel + " data-ty="+ tabAt +" >");
					sb.append("	<div><button class='btn_S btn_default' type='button' id='btnSave'>이동</button>"+menuInsert+"&nbsp;<button class='btn_S btn_green menuDetail clickAble' type='button' data-id='" + menuId + "' data-nm='" + menuNm + "'>설정</button>"+menuTyBtn+"&nbsp;&nbsp;<a class='clickAble' href='"+link+"' target='_blank' id='menuNm' data-id='" + menuId + "' data-nm='" + menuNm + "'>" + menuNm + " " + tabVisible+useAt+ "</a></div>");
				sb.append("</li>");
					
				if (menuLevel > nextMenuLevel) {
					sb.append("			</ul>");
				}
				
				if (!thisUpperMenuId.equals(nextUpperMenuId)) {
					sb.append("		</li>");
					
					if (menuLevel > nextMenuLevel ) {
							 	 
						 if ( nextMenuLevel == 0 || nextMenuLevel == 1 ) {
							  sb.append("	</ul>");
							  sb.append("	 </li>");	
							  sb.append("	  </ul>");
							  sb.append("	   </li>");	
							  sb.append("	    </ul>");
							  sb.append("	   	 </li>");
							  
						 } else if ( nextMenuLevel == 2 ) {
							 sb.append("	</ul>");
							 sb.append("	 </li>");	
							 sb.append("	  </ul>");
							 sb.append("	   </li>");	
							 
						 } else if (nextMenuLevel == 3 ) {
							 sb.append("	  </ul>");
							 sb.append("	   </li>");	
							 
						 } else {
							 sb.append("");
						 }
					}
				}
			}
			
		}		
		
		return sb.toString();
    }
	
	/**
	 * 게시판 경로
	 * @param menuId
	 */
	protected void updateBbsCours(String menuId) {
		Map<String, Object> coursMap = new HashMap<String, Object>();
		coursMap.put("menuId", menuId);
		
		try {
			coursMap = commonService.selectMap("sch_mn_menu.selectMenuInfo", coursMap);
			if(coursMap !=null){
				
			String menuTy = AddonUtil.nvlEmpty((String)coursMap.get("menuTy"));
			
			if (menuTy.equals("BBS")) {
				Map<String, Object> tempMap = new HashMap<String, Object>();
				
				tempMap.put("bbsId", coursMap.get("cntntsId"));
				tempMap.put("sysId", coursMap.get("sysId"));
				
				Map<String, Object> updateBbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", tempMap);
				
				if (updateBbsInfo != null) {
					List<Map<String, String>> bbsCoursList = commonService.selectList("sch_mn_menu.selectBbsCoursList", tempMap);
					String oriBbsCours = "";
					
					if (bbsCoursList != null) {
						for (int j = 0; j < bbsCoursList.size(); j++) {
							if ((bbsCoursList.size() - 1) == j) {
								oriBbsCours += bbsCoursList.get(j).get("menuNavi");									
							} else {
								oriBbsCours += bbsCoursList.get(j).get("menuNavi") + "|";
							}
						}
					}
					
					updateBbsInfo.put("menuCours", oriBbsCours);
					commonService.updateQuery("sch_bm_bbs.updateBbsInfo", updateBbsInfo);
				}
			}   
			}
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[updateBbsCours] " + e.getClass().getName() + " " + e.getMessage());
		}
    }
	
	
	protected void insertBasicBbsInfo(HttpServletRequest request, CommonMap commonMap){
    	
    	// 동아리 게시판 아이디 설정
		try {
			String newBbsId = (String)commonService.selectObject("sch_bm_bbs.selectSeqBbsId", null);
			//동아리 아이디 검증 및 입력
			String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
   	 	    if(!nvlClubHmpgId.equals("")){
   	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
   	 	    }
   	 	    
   	 	    // 신규 게시판 아이디 설정
			commonMap.put("bbsId", newBbsId);
			
			// 사용자 정보
			Map userMap = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			if ( userMap == null ){
 					commonMap.put("resultAt", "N");
 				
 			} else {
 				
 				commonMap.put("bbsPrpos","CLUBHMPG");
				commonMap.put("columnNmNo","번호");
				commonMap.put("columnNmCo","조회수");
				commonMap.put("columnNmRegNm","작성자");
				commonMap.put("columnNmRegDt","작성일");
				commonMap.put("indvdlinfoColctAgreUseAt","N");
				commonMap.put("infoProvdAgreUseAt","N");
				commonMap.put("flterUseAt","N");
				commonMap.put("smsUseAt","N");
				commonMap.put("emailUseAt","N");
				commonMap.put("ownerListUseAt","N");
				commonMap.put("nttCnEssntlAt","N");
				commonMap.put("editrUseAt","Y");
				commonMap.put("fileLmttSize","10");
				commonMap.put("fileMxmCo","10");
				commonMap.put("pageNttCo","10");
				commonMap.put("newNttNtcnHour","24");
				commonMap.put("listFileDwldAt","N");
				commonMap.put("confmUseAt","N");
				commonMap.put("stsfdgUseAt","N");
				commonMap.put("cvplAt","N");
				commonMap.put("replyAt","N");
				commonMap.put("prfaceUseAt","N");
				commonMap.put("annymtyUseAt","N");
				commonMap.put("clsdrUseAt","N");
				commonMap.put("ipinPage","N");
				commonMap.put("registPdUseAt","N");
				commonMap.put("answerTy","N");
				commonMap.put("noticeAt","N");
				commonMap.put("secretUseAt","Y");
				commonMap.put("sttusUseAt","N");
 				
 				// 시스템 아이디 설정
				String sysId = (String)commonMap.get("sysId");
				// 사용자 정보 설정
				commonMap.put("regId", userMap.get("mberId"));
				commonMap.put("regNm", userMap.get("mberNm"));
				commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
				
				// 게시판 생성
				commonService.insertQuery("sch_bm_bbs.insertBbsInfo", commonMap.getMap());
				
				// 동아리 게시판 등록
				commonService.insertQuery("sch_cb_clubHmpg.insertChBbsInfo", commonMap.getMap());
				
				/** 게시판 권한설정 시작 **/
				String authorSn = (String) commonService.selectObject("sch_au_author.selectSeqAuthorSn", null);
				commonMap.put("authorSn", authorSn);
                commonMap.put("authorNm", "[게시판] " + commonMap.get("bbsSj") + "(" + newBbsId + ") 관리자");
                commonMap.put("manageAuthor", sysId + "=" + authorSn);
                commonMap.put("updtAuthor", sysId + "=" + authorSn);
                commonMap.put("deleteAuthor", sysId + "=" + authorSn);
                
                if(commonMap.get("bbsSj").equals("공지사항")){
                	commonMap.put("writAuthor", "common=9");
                }else{
                	commonMap.put("writAuthor", "common=5,common=6,common=9");
                }
                
                commonMap.put("readngAuthor", "common=0");
                commonMap.put("listAuthor", "common=0");
                commonMap.put("answerAuthor", "common=5,common=6,common=9");
                commonMap.put("secretAuthor", "common=9");
                commonMap.put("prntngAuthor", "common=5,common=6,common=9");
				
				// 댓글 쓰기권한 부재시 버튼숨김 처리
				if(commonMap.get("answerButtonIndictAt") == null)
					commonMap.put("answerButtonIndictAt", "Y");
				
				// 쓰기권한 부재시 버튼숨김 처리
				if(commonMap.get("writButtonIndictAt") == null)
					commonMap.put("writButtonIndictAt", "Y");
				
                // 공통게시판 권한 등록시 필수값 설정
				commonMap = AddonUtil.insertBbsAuthorDefaultValueSetting(commonMap);
                
				//동아리 게시판 권한 입력
				commonService.insertQuery("sch_bm_bbs.insertBbsAuthor", commonMap.getMap());
				
 			}
			
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertBasicBbsInfo] " + e.getClass().getName() + " " + e.getMessage());
		}
    	
    	
    }
	
	public void menuAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		
		Gson gson = new Gson();
		JsonObject jsonObj = new JsonObject();
		String accessFlag = "N";
		
		// 사용자 정보 조회
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);

		// 시스템 정보조회
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);

		try {
			// 메뉴 정보
			Map<String, Object> menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
			
			if (menuInfo != null && menuInfo.get("conectAuthor") != null) {
				String authReturnMenuUrl = "";
				String menuUrl = "";
				String menuTy = "";
				String conectAuthor = "";
				String cntntsId = "";
				String cnncMenuId = String.valueOf(menuInfo.get("cnncMenuId"));
				
				if (cnncMenuId != null && !cnncMenuId.equals("") && !cnncMenuId.equals("null")) {					
					paramMap.put("menuId", cnncMenuId);
					
					// 연결 메뉴 정보
					Map<String, Object> cnncMenuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
					
					if (cnncMenuInfo != null && cnncMenuInfo.get("conectAuthor") != null) {
						menuTy = (String) cnncMenuInfo.get("menuTy");
						conectAuthor = (String) cnncMenuInfo.get("conectAuthor");
						menuUrl = (String) cnncMenuInfo.get("menuUrl") + "?mi=" + cnncMenuInfo.get("menuId");
						cntntsId = String.valueOf(cnncMenuInfo.get("cntntsId"));
					}
				} else {
					menuTy = (String) menuInfo.get("menuTy");
					conectAuthor = (String) menuInfo.get("conectAuthor");
					menuUrl = (String) menuInfo.get("menuUrl") + "?mi=" + menuInfo.get("menuId");
					cntntsId = String.valueOf(menuInfo.get("cntntsId"));
				}
				authReturnMenuUrl = menuUrl;
				if(conectAuthor.indexOf("common=0")<0){
					if(userInfo == null){
						String [] conectAuthorList = conectAuthor.split(",");
						for (int i =0; i<conectAuthorList.length; i++){
							if(conectAuthorList[i].equals("common=1")){
								accessFlag = "C";
								menuUrl = "/"+sysId+"/common/certification.do";
								break;
							}else{
								accessFlag = "I";
								menuUrl = "/"+sysId+"/common/combLogin.do";
							}
						}	
					}else if(!CommonAuth.hasAuthForBbs(userInfo, conectAuthor, sysInfo)){
						// 메뉴 권한 조회
						List<Map<String, Object>> menuAuthGroupList = commonService.selectList("sch_mn_menu.selectMenuAuthGroupList", paramMap.getMap());
						if (menuAuthGroupList.size()>0) {
							// 메뉴 권한 체크
							if (CommonAuth.hasMenuAccessAuth(userInfo, menuAuthGroupList)) {
								accessFlag = "Y";
							}else{
								accessFlag = "F";
								menuUrl = "/"+sysId+"/common/comAuthFail.do";
							}
						}else{
							accessFlag = "Y";
						}
					}else{
						accessFlag = "Y";
					}
				}else{
					accessFlag = "Y";
				}
				if(accessFlag.equals("Y")){
					if ("SUB".equals(menuTy)) {
						menuUrl += "&cntntsId=" + CommonUtil.nvl(cntntsId);
					} else if ("BBS".equals(menuTy)) {
						menuUrl += "&bbsId=" + CommonUtil.nvl(cntntsId);
					}
				}else{
					if ("SUB".equals(menuTy)) {
						authReturnMenuUrl += "&cntntsId=" + CommonUtil.nvl(cntntsId);
					} else if ("BBS".equals(menuTy)) {
						authReturnMenuUrl += "&bbsId=" + CommonUtil.nvl(cntntsId);
					}
					// 권한체크페이지에서 로그인 이동 후에 로그인 성공할 경우 리턴할 페이지정보저장
	            	HttpSession session = request.getSession();
	            	session.setAttribute("authReturnUrl",authReturnMenuUrl);
				}
				jsonObj.addProperty("menuUrl", gson.toJson(menuUrl));
			}
			
			jsonObj.addProperty("accessVal", gson.toJson(accessFlag));
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[menuAccess] " + e.getClass().getName() + " " + e.getMessage());
		}
		
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(jsonObj);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[menuAccess] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}	
	
}
