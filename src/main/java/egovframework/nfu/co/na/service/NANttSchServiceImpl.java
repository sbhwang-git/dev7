package egovframework.nfu.co.na.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.PrivateKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.Set;
import java.util.UUID;
import java.util.Vector;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.collections.MapUtils;
import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.google.gson.Gson;
import com.ibm.icu.util.Calendar;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.ad.sms.service.SmsSchService;
import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.co.na.web.NANttController;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonPcrypto;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@SuppressWarnings({"rawtypes", "unchecked"})
@Service("NANttSchService")
public class NANttSchServiceImpl extends EgovAbstractServiceImpl implements NANttSchService {
	private static final Logger log = Logger.getLogger(NANttSchServiceImpl.class);

	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonSchService")
	private CommonSchService commonSchService;
	
	@Resource(name = "SmsSchService")
	private SmsSchService SmsSchService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Autowired
	private CommonMenuAccess commonMenuAccess;
	
	private static String accessMenuTy = "BBS";

	public static final int KEY_SIZE = 2048;
	
	public String selectAutoNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {
		String year = getSrchClasYear("" + paramMap.get("srchClasYear"));
		Vector vcClasSaveKey = AddonUtil.GetEleFromString(
				(CommonUtil.decryptAes("" + paramMap.get("clasSaveKey"))).replaceAll("_gnscho#ol" + year + "_", "#"),
				"#");
		String clasHmpgId = "";
		String clasTmplatId = "";
		String bbsId = "";
	    String regex = "[0-9]+";
	
		for (int i = 0; i < vcClasSaveKey.size(); i++) {
			if (i == 0) {
				clasHmpgId = AddonUtil.nvlEmpty("" + vcClasSaveKey.get(i));
			} else if (i == 1) {
				clasTmplatId = AddonUtil.nvlEmpty("" + vcClasSaveKey.get(i));
			} else if (i == 2) {
				bbsId = AddonUtil.nvlEmpty("" + vcClasSaveKey.get(i));
			}
		}

		if (!clasHmpgId.matches(regex) || !clasTmplatId.matches(regex) || !bbsId.matches(regex)) {
			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
		}
		
		if (clasHmpgId.equals("") || clasTmplatId.equals("") || bbsId.equals("")) {
			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
		}
		
		paramMap.put("clasHmpgId", clasHmpgId);
		paramMap.put("clasTmplatId", clasTmplatId);
		paramMap.put("bbsId", bbsId);
		request.setAttribute("bbsExclArim", "Y");

		return selectNttList(request, response, paramMap, sysID, model);
	}
	
	/**
	 * 학교조회년도 보정 *AddonCommon*
	 * @param srchClasYear
	 * @return
	 */
	protected String getSrchClasYear(String srchClasYear) {
		// 현재 년도 입력
		if (AddonUtil.nvlEmpty(srchClasYear).equals("")) {
			String year = CommonUtil.getYear();
			// 매해 1,2월의 경우 지난년도의 학급이 유지됨으로 자동변경
			if (AddonUtil.find(CommonUtil.getMonth(), "/01") || AddonUtil.find(CommonUtil.getMonth(), "/02")) {
				year = "" + (Integer.parseInt(year) - 1);
			}
			srchClasYear = year;
		}
		return srchClasYear;
	}
	
	public String selectNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		String returnPage = null; // 리턴페이지 설정
		String bbsPage = null; // 게시판페이지 설정
		try {

			// 검색
			model.addAttribute("srchMap", paramMap.getMap());
			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId")) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
			if (paramMap.get("bbsId").equals("") || paramMap.get("bbsId") == null) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");
			}

			// 게시판 정보 조회
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			if (bbsInfo == null || bbsInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");
			}
			paramMap.put("ntcePdEstbsAt", bbsInfo.get("ntcePdEstbsAt"));
			// 게시판 용도 조회
			String bbsPrpos = bbsInfo.get("bbsPrpos").toString();
			// 주제별 게시판 타입유무
			String subjectBbsTyAt = "N";
			if (bbsInfo.get("bbsTy").equals("SUBJECTALBUM") || bbsInfo.get("bbsTy").equals("SUBJECTBOARD")
					|| bbsInfo.get("bbsTy").equals("SUBJECTMOVIE")) {
				subjectBbsTyAt = "Y";
			}
			request.setAttribute("subjectBbsTyAt", subjectBbsTyAt);

			// 주제별 게시판 리스트
			String subjectId = AddonUtil.nvlEmpty("" + paramMap.get("subjectId"));
			if (!subjectId.equals("")) {
				paramMap.put("subjectBbsId", paramMap.get("subjectId"));
				model.addAttribute("subjectBbsId", paramMap.get("subjectBbsId"));
			}

			String listAuthor = AddonUtil.nvlEmpty(bbsAuth.get("listAuthor") + "");
			// 세부주제별게시판에 접근한경우 열람권한으로 목록권한을 대체하여 처리한다.
			if (subjectBbsTyAt.equals("Y") && !subjectId.equals("")) {
				listAuthor = AddonUtil.nvlEmpty(bbsAuth.get("readngAuthor") + "");
				bbsAuth.put("listAuthor", listAuthor);
			}
			// 게시판 리스트 권한이 전체일경우 x
			if (!listAuthor.equals("") && listAuthor.indexOf("common=0") == -1) {
				// 사용자 정보 조회
				Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

				// 시스템 정보조회
				Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
				String returnUrl = "";

				if (userInfo == null) {
					// 본인인증 안내페이지
					if (listAuthor.indexOf("common=1") > -1 && listAuthor.indexOf("common=19") <= -1) {
						returnUrl = "/" + sysID + "/common/certification.do";
					} else {
						// 통합로그인 안내페이지
						returnUrl = "/" + sysID + "/common/combLogin.do";
					}
				} else if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "listAuthor", bbsPrpos, request)) {
					returnUrl = "/" + sysID + "/common/comAuthFail.do";
				}
				if (!returnUrl.equals("")) {
					// 권한체크페이지에서 로그인 이동 후에 로그인 성공할 경우 리턴할 페이지정보저장
					HttpSession session = request.getSession();
					String bbsId = AddonUtil.nvlEmpty("" + paramMap.get("bbsId"));
					String menuId = AddonUtil.nvlEmpty(
							"" + session.getAttribute(SystemSchSessionInfo.getSessionId(request) + sysID + "mi"));
					String paramBbsId = "";
					String paramMenuId = "";
					String paramSubjectId = "";
					String authReturnUrl = "";
					if (!bbsId.equals("")) {
						paramBbsId = "?bbsId=" + bbsId;
					}
					if (!menuId.equals("")) {
						paramMenuId = "&mi=" + menuId;
					}
					if (!subjectId.equals("")) {
						paramSubjectId = "&subjectId=" + subjectId;
					}

					if (!paramBbsId.equals("")) {
						authReturnUrl = "/" + sysID + "/na/ntt/selectNttList.do?bbsId=" + bbsId;
						if (!paramMenuId.equals("")) {
							authReturnUrl += paramMenuId;
						}
						if (!paramSubjectId.equals("")) {
							authReturnUrl += paramSubjectId;
						}
					}
					session.setAttribute("authReturnUrl", authReturnUrl);
					session.setAttribute(SystemSchSessionInfo.getSessionId(request) + sysID + "mn", null);
					session.setAttribute(SystemSchSessionInfo.getSessionId(request) + sysID + "mi", null);
					session.setAttribute(SystemSchSessionInfo.getSessionId(request) + sysID + "null_menuInfo", null);
					session.setAttribute("baseMenuId", null);
					request.setAttribute(sysID + "_" + null + "_menuLoc", null);
					return "forward:" + returnUrl;
				}
			}
			// 학급홈페이지 게시판 : 메뉴접근 권한 체크 x
			if (!bbsInfo.get("bbsPrpos").equals("CLUBHMPG") && !bbsInfo.get("bbsPrpos").equals("CLASHMPG")
					&& !bbsInfo.get("bbsId").equals("3000350")) {
				if (!commonMenuAccess.menuAccessCheck(request, paramMap, sysID, accessMenuTy)) {
					return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
				}
			}
			// 사용자 정보 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if(userInfo != null && paramMap.get("bbsId") != null) {
				userInfo.put("chkBbsId", paramMap.get("bbsId"));
				/**
				 * redis에서 session 변경 감지를 하지 못하여 chkBbsId가 미존재
				 * insertNttPage에서 '유효하지 않은 접근입니다.' 오류 발생
				 * FIXME spring.session.redis.flush-mode=immediatete 설정 시 아래 코드 불필요
				 */
				request.getSession().setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(userInfo));
			}

			// 사용자 정보 조회
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			// 시스템 정보조회
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);

			// 삭제,이동 이력 조회
			String nttChghst = AddonUtil.nvlEmpty((String) bbsInfo.get("nttChghst"));
			if (nttChghst.equals("Y")) {
				paramMap.put("nttChghst", "Y");
			}

			// 조회순 클릭 조회
			String nttInqire = AddonUtil.nvlEmpty((String) bbsInfo.get("nttInqire"));
			if (nttInqire.equals("Y")) {
				model.addAttribute("nttInqire", nttInqire);
			}
			String nttUniqueAt = AddonUtil.nvlEmpty((String) bbsInfo.get("nttUniqueAt"));
			if (nttUniqueAt.equals("Y")) {
				paramMap.put("nttUniqueAt", nttUniqueAt);
			}

			// 페이지당 출력 게시물 갯수
			int listCo = 10;
			if (paramMap.get("listCo") == null) {

				// 게시판 설정값 : 페이지당 출력 게시물 갯수
				if (bbsInfo.get("pageNttCo") != null) {
					listCo = Integer.parseInt(bbsInfo.get("pageNttCo").toString());

				} else {
					listCo = 10;
				}

			} else {
				listCo = Integer.parseInt(paramMap.get("listCo").toString());
			}
			model.addAttribute("listCo", listCo);
			model.addAttribute("bbsInfo", bbsInfo);

			model.addAttribute("bbsAuth", bbsAuth);

			// 게시판 추가항목 조회
			paramMap.put("listUseAt", "Y");
			paramMap.put("useAt", "Y");
			List bbsAdit = commonService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
			model.addAttribute("bbsAdit", bbsAditSetup(bbsAdit));

			// 비공개글
			if (bbsInfo.get("clsdrUseAt").equals("Y")) {

				String excpClsdrMberId = "";
				if (userInfo != null && userInfo.get("mberId") != null) {
					if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						excpClsdrMberId = (String) userInfo.get("mberId");
					}
				} else {
					// 비회원
					if (bbsInfo.get("replyAt") != null && bbsInfo.get("replyAt").equals("Y")) {
						paramMap.put("excpClsdrNtt", "Y");

					} else {
						excpClsdrMberId = "N";
					}
				}
				paramMap.put("excpClsdrMberId", excpClsdrMberId);
			}

			// 1:1 민원(관리자 및 글쓴이만 리스트에 표시)
			if (AddonUtil.nvlEmpty(bbsInfo.get("cvplAt") + "").equals("Y")) {
				String srchRegId = "";
				if (userInfo != null && userInfo.get("mberId") != null) {
					if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						srchRegId = (String) userInfo.get("mberId");
					}
				} else {
					srchRegId = "N";
				}
				paramMap.put("srchRegId", srchRegId);
			}

			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG") || bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}

			// 게시판 권한 체크
			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG")) {
				String bbsExclArim = AddonUtil.nvlEmpty(request.getAttribute("bbsExclArim") + "", "N");

				/* 모바일유무 */
				String mobileAt = getMobileCheck(request);

				if (mobileAt.equals("Y") && AddonUtil.nvlEmpty((String) bbsInfo.get("noticeSe"), "").equals("D")) {
					bbsExclArim = mobileAt;
					request.setAttribute("bbsExclArim", bbsExclArim);
				}

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cv/tmplat/" + clasTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));
			} else if (bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cb/tmplat/" + clubTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));
			}
			if (userInfo != null
					&& CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
				model.addAttribute("writAuthor", "Y");
			} else {
				model.addAttribute("writAuthor", "N");
			}
			if (AddonUtil.nvlEmpty((String) bbsInfo.get("registPdUseAt")).equals("Y")) {
				if (bbsInfo.get("registPdCheck").equals("Y")) {
					model.addAttribute("registPdCheck", "N");
				} else {
					model.addAttribute("registPdCheck", "Y");
				}
			} else {
				model.addAttribute("registPdCheck", "N");
			}
			// 본인인증 글쓰기 체크 로그인하지 않은상태이고 본인인증권한인경우

			String[] writAuthor = AddonUtil.nvlEmpty(((String) bbsAuth.get("writAuthor")) + "").split(",");
			if (userInfo == null) {
				if (writAuthor != null) {
					for (int i = 0; i < writAuthor.length; i++) {
						if (writAuthor[i].equals("common=1")) {
							model.addAttribute("pccWriteAuth", "Y");
							break;
						} else {
							model.addAttribute("pccWriteAuth", "N");
						}
					}
				}
			} else {
				model.addAttribute("pccWriteAuth", "N");
			}

			/*
			 * if (userInfo == null && bbsAuth.get("writAuthor") != null &&
			 * bbsAuth.get("writAuthor").toString().equals("common=1")) {
			 * model.addAttribute("PccUerInfo", "N"); } else {
			 * model.addAttribute("PccUerInfo", "Y"); }
			 */
			// 본인인증 글쓰기 체크 로그인하지 않은상태이고 본인인증권한인경우

			// 관리권한
			String manageBbsAuthAt = "N";
			if (userInfo != null && CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
				model.addAttribute("manageYn", "Y");
				manageBbsAuthAt = "Y";
			} else {
				model.addAttribute("manageYn", "N");
			}

			// 댓글 쓰기권한 버튼보임 처리
			if (AddonUtil.nvlEmpty(bbsAuth.get("answerButtonIndictAt") + "").equals("Y")) {
				// paramMap.put("answerButtonIndictAt", "N");
				model.addAttribute("answerButtonIndictAt", "N");
			}

			// 쓰기권한 버튼보임 처리
			if (bbsAuth.get("writButtonIndictAt") != null && bbsAuth.get("writButtonIndictAt").equals("Y")) {
				// paramMap.put("writButtonIndictAt", "N");
				model.addAttribute("writButtonAt", "Y");
			} else {
				// 글쓰기 권한 체크
				if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
					model.addAttribute("writButtonAt", "Y");
				}

			}

			// 게시판 타입 조회
			String bbsTy = (String) bbsInfo.get("bbsTy");
			paramMap.put("bbsTy", bbsTy);

			// 예외게시판 체크용 아이디
			String exceptionBbsId = AddonUtil.nvlEmpty(paramMap.get("bbsId").toString(), "0");
			// 공지사항게시판
			if (exceptionBbsId.equals("3000350")) {
				if (userInfo != null && CommonAuth.hasAdminAuth(userInfo)) {
					bbsPage = "nttNoticeList.jsp";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

			}
			// 관리시스템 추가게시판 (1~100까지)
			// 파일업로드게시판(10), 학교요청사항 게시판(20)-미사용
			else if (Integer.parseInt(exceptionBbsId) <= 100) {
				if (userInfo != null && CommonAuth.hasAdminAuth(userInfo)) {
					bbsPage = "nttFileUploadList.jsp";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}
			}
			// 사진게시판, 템플릿게시판
			else if (bbsTy.equals("PIC") || bbsTy.equals("IMG") || bbsTy.equals("SUBJECTALBUM")
					|| bbsTy.equals("PICVOD")) {
				bbsPage = "nttPicList.jsp";
			}
			// 갤러리, 동영상게시판
			else if (bbsTy.equals("GAL") || bbsTy.equals("GALVOD")) {
				bbsPage = "nttGalList.jsp";
			} else if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE")) {
				bbsPage = "nttVodList.jsp";
			} else if (bbsTy.equals("VODALBUM")) {
				bbsPage = "nttVodAlbum.jsp";
			} else if (bbsTy.equals("STTEMNT")) {
				String listAt = AddonUtil.nvlEmpty("" + paramMap.get("list"));
				if (listAt.equals("Y")) {
					bbsPage = "nttSttemntList.jsp";

				} else {
					bbsPage = "nttSttemntInfo.jsp";
					String sttemntCn = (String) bbsInfo.get("sttemntCn");
					sttemntCn = WebFilterUtil.getSecReverseTxt(sttemntCn);
					model.addAttribute("sttemntCn", sttemntCn);
				}
			}

			// FAQ 게시판
			else if (bbsTy.equals("FAQ")) {

				// 게시판 관리 권한 체크
				if (CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
					model.addAttribute("authorAt", "Y");
				} else {
					model.addAttribute("authorAt", "N");
				}
				bbsPage = "nttFaqList.jsp";

				// 일반 게시판
			} else {
				bbsPage = "nttList.jsp";
			}

			// bbsTy이 주제별 게시판이면
			if (paramMap.get("subjectId") == null && (bbsInfo.get("bbsTy").equals("SUBJECTALBUM")
					|| bbsInfo.get("bbsTy").equals("SUBJECTBOARD") || bbsInfo.get("bbsTy").equals("SUBJECTMOVIE"))) {

				paramMap.put("sysId", sysID);
				paramMap.put("bbsId", paramMap.get("bbsId"));
				Map subjectBbsList = commonService.selectPageList("sch_bm_bbs_subject.selectBbsSubjectListSql2",
						paramMap.getMap(), listCo, request);
				model.addAttribute("subjectBbsList", subjectBbsList);

				model.addAttribute("mi", paramMap.get("mi"));

				bbsPage = "subjectNttList.jsp";
			}

			model.addAttribute("content", "nfu/sch/co/na/" + bbsPage);
			
			/** 승인 게시판 체크 */
			if (bbsInfo.get("confmUseAt") != null) {

				// 승인 게시판 체크
				NANttController.confmBbsChk(userInfo, sysID, (String) bbsInfo.get("confmUseAt"), bbsAuth, paramMap.getMap());
				model.addAttribute("manageAt", paramMap.get("manageAt"));

			} else {
				paramMap.put("confmUseAt", null);
				paramMap.put("manageAt", null);
				model.addAttribute("manageAt", null);
			}
			/** 승인 게시판 체크 종료 */

			/** 게시물 리스트 호출 시작 */
			Map nttListPaging = new HashMap();
			if (userInfo != null && CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
				paramMap.put("manageAt", "Y");
			} else {
				paramMap.put("manageAt", "N");
			}
			
			// 공지게시 설정게시판 체크
			if (bbsInfo.get("bbsId").toString().equals("3000410") || bbsInfo.get("bbsId").toString().equals("5076590")
					|| bbsInfo.get("bbsId").toString().equals("5035641")) {
				// 게시물 리스트 조회

				paramMap.put("srchRegId", null);

				List noticeList = commonService.selectList("sch_na_ntt.selectNttNoticeList", paramMap.getMap());
				paramMap.put("noticeAt", "Y");

				// 일반 게시물 리스트 조회
				if (bbsTy.equals("NORMAL") || bbsTy.equals("SUBJECTBOARD") || bbsTy.equals("STTEMNT")) {

					if (AddonUtil.nvlEmpty(bbsInfo.get("cvplAt") + "").equals("Y")) {
						String srchRegId = "";
						if (userInfo != null && userInfo.get("mberId") != null) {
							if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
								srchRegId = (String) userInfo.get("mberId");
							}
						} else {
							srchRegId = "N";
						}
						paramMap.put("srchRegId", srchRegId);
					}

					// 답글게시판 체크
					if (bbsInfo.get("replyAt") != null && bbsInfo.get("replyAt").toString().equals("Y")) {
						nttListPaging = commonService.selectPageList("sch_na_ntt.selectReplyNttList", paramMap.getMap(),
								listCo, request);
					} else {
						nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo, request);
					}

					// FAQ
				} else if (bbsTy.equals("FAQ")) {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo,
							request);

					// 사진, 갤러리, 동영상 게시물 조회
				} else {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttTyList", paramMap.getMap(), listCo, request);
				}
				model.addAttribute("noticeList", noticeList);

			} else if (bbsInfo.get("noticeAt") != null && bbsInfo.get("noticeAt").equals("Y")) {
				// 게시물 리스트 조회
				List noticeList = commonService.selectList("sch_na_ntt.selectNttNoticeList", paramMap.getMap());
				paramMap.put("noticeAt", "Y");

				// 일반 게시물 리스트 조회
				if (bbsTy.equals("NORMAL") || bbsTy.equals("SUBJECTBOARD")) {
					// 답글게시판 체크
					if (bbsInfo.get("replyAt") != null && bbsInfo.get("replyAt").toString().equals("Y")) {
						nttListPaging = commonService.selectPageList("sch_na_ntt.selectReplyNttList", paramMap.getMap(),
								listCo, request);
					} else {
						nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo, request);
					}

					// FAQ
				} else if (bbsTy.equals("FAQ")) {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo,
							request);

					// 사진, 갤러리, 동영상 게시물 조회
				} else {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttTyList", paramMap.getMap(), listCo, request);
				}

				// 공지글 게시글 설정보정
				noticeList = transNttInfo(noticeList, bbsInfo, userInfo, manageBbsAuthAt, "N");
				model.addAttribute("noticeList", noticeList);

			} else {
				// 게시물 리스트 조회
				paramMap.put("noticeAt", "N");

				// 일반 게시물 리스트 조회
				if (bbsTy.equals("NORMAL") || bbsTy.equals("SUBJECTBOARD") || bbsTy.equals("STTEMNT")) {
					// 답글게시판 체크
					if (bbsInfo.get("replyAt") != null && bbsInfo.get("replyAt").toString().equals("Y")) {
						nttListPaging = commonService.selectPageList("sch_na_ntt.selectReplyNttList", paramMap.getMap(),
								listCo, request);

					} else {

						nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo, request);

					}

					// FAQ
				} else if (bbsTy.equals("FAQ")) {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttList", paramMap.getMap(), listCo,
							request);

					// 사진, 갤러리, 동영상 게시물 조회
				} else {
					nttListPaging = commonService.selectPageList("sch_na_ntt.selectNttTyList", paramMap.getMap(), listCo, request);
				}
			}
			
			// "N"
			// 일반게시판 -> 익명게시판
			//

			// 게시물 내용 태그처리
			if (bbsTy.equals("GAL") || bbsTy.equals("VOD")) {

				if (nttListPaging.get("list") != null) {
					// 게시글 설정보정
					List nttList = (List) nttListPaging.get("list");
					nttListPaging.put("list", transNttInfo(nttList, bbsInfo, userInfo, manageBbsAuthAt, "N"));
				}

				model.addAttribute("nttListPaging", nttListPaging);

			} else {

				// new 태그 부착
				if (nttListPaging.get("list") != null) {
					// 게시글 설정보정
					List nttList = (List) nttListPaging.get("list");
					nttListPaging.put("list", transNttInfo(nttList, bbsInfo, userInfo, manageBbsAuthAt, "Y"));
				}
				model.addAttribute("nttListPaging", nttListPaging);
			}
			
			/** 게시물 리스트 호출 종료 */
			// 게시판 용도 조회 ( 리턴페이지 설정 목적 )
			if (bbsInfo.get("bbsPrpos").toString().equals("CLASHMPG")) {
				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cv/tmplat/" + clasTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else if (bbsInfo.get("bbsPrpos").toString().equals("CLUBHMPG")) {
				// 동아리 게시판 용도 조회 ( 리턴페이지 설정 목적 )
				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cb/tmplat/" + clubTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));
			} else {
				// 리턴페이지 설정
				returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
			}
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNttList] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[selectNttList] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return returnPage;
	}
	
	/**
	 * 게시판 추가컬럼 설정
	 * 
	 * @param bbsAdit
	 * @return
	 */
	protected List bbsAditSetup(List bbsAdit) {
		if (bbsAdit == null) {
			return null;
		}
		List bbsAditList = new ArrayList<>();
		for (int i = 0; bbsAdit != null && i < bbsAdit.size(); i++) {
			Map nttAdit = (Map) bbsAdit.get(i);
			String strTypeValue = "" + nttAdit.get("aditValue");
			if (nttAdit.get("aditTy") != null) {
				if (nttAdit.get("aditTy").equals("SELECT") || nttAdit.get("aditTy").equals("YEAR")) {
					if (nttAdit.get("aditTy").equals("YEAR")) {
						strTypeValue = CommonUtil.makeCbDataFrYear(strTypeValue);
					}
					Vector veCbData = CommonUtil.getCbData(strTypeValue);
					nttAdit.put("aditColSelest", veCbData);
				}
			}
			bbsAditList.add(nttAdit);
		}
		return bbsAditList;
	}
	
	/**
	 * 모바일유무 체크
	 * @param request
	 * @return
	 */
	protected String getMobileCheck(HttpServletRequest request) {
		/* 모바일유무 */
		String mobileAt = "N";
		String userAgent = AddonUtil.nvlEmpty((String) request.getHeader("User-Agent"));
		String getClientOS = AddonUtil.getClientOS(userAgent);
		if (getClientOS.equals("iphone") || getClientOS.equals("ipad") || getClientOS.equals("ipod")
				|| getClientOS.equals("android")) {
			mobileAt = "Y";
		}
		request.setAttribute("mobileAt", mobileAt);
		return mobileAt;
	}
	
	/**
	 * 학급홈페이지 게시판 정보 조회
	 * @param paramMap
	 * @return
	 * @throws IOException
	 * @throws SQLException
	 */
	protected Map getChBbsInfo(CommonMap paramMap) throws IOException, SQLException {
		return commonService.selectMap("sch_cv_clashmpg.selectChBbsInfo", paramMap.getMap());
	}
	
	/**
	 * 학급홈페이지 템플릿아이디검증
	 * @param chBbsInfo
	 * @return
	 */
	protected String checkClasTmplatId(Map chBbsInfo) {
		return AddonUtil.nvlEmpty("" + chBbsInfo.get("clasTmplatId"), "00081");
	}

	/**
	 * 동아리 게시판 정보 조회
	 * @param paramMap
	 * @return
	 * @throws IOException
	 * @throws SQLException
	 */
	protected Map selectCbChBbsInfo(CommonMap paramMap) throws IOException, SQLException {
		return commonService.selectMap("sch_cb_clubHmpg.selectChBbsInfo", paramMap.getMap());
	}

	/**
	 * 동아리 템플릿아이디검증
	 * @param chBbsInfo
	 * @return
	 */
	protected String checkClubTmplatId(Map chBbsInfo) {
		return AddonUtil.nvlEmpty("" + chBbsInfo.get("clubTmplatId"), "00081");
	}
	
	/**
	 * 학급홈페이지 기본정보 조회 및 셋팅
	 * @param request
	 * @param model
	 * @param commonMap
	 * @param chBbsInfo
	 * @param sysId
	 * @throws IOException
	 * @throws SQLException
	 */
	protected void settingClasHmpgInfo(HttpServletRequest request, ModelMap model, CommonMap commonMap, Map chBbsInfo,
			String sysId) throws IOException, SQLException {
		// 시스템아이디 입력
		commonMap.put("sysId", sysId);
		// 학급홈페이지 아이디 검증 및 입력
		String clasHmpgId = AddonUtil.nvlEmpty("" + chBbsInfo.get("clasHmpgId"));
		if (!clasHmpgId.equals("")) {
			commonMap.put("clasHmpgId", clasHmpgId);
			request.setAttribute("clasHmpgId", clasHmpgId);
			request.setAttribute("selHmpgId", "&clasHmpgId=" + clasHmpgId);
		}
		// 학급홈페이지 연도 검증 및 입력
		String clasYear = AddonUtil.nvlEmpty("" + chBbsInfo.get("clasYear"));
		if (!clasYear.equals("")) {
			commonMap.put("srchClasYear", clasYear);
			request.setAttribute("clasYear", clasYear);
		}
		Map clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());
		HttpSession session = request.getSession();
		session.setAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclasHmpgInfo_" + commonMap.get("clasHmpgId"), null);
		session.setAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclasHmpgInfo_" + commonMap.get("clasHmpgId"),
				clasHmpgInfo);
		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		// 학급홈페이지 회원 여부 및 권한 체크
		String mberId = "HOMEPAGE(ANY)";
		if (mberInfo != null) {
			mberId = AddonUtil.nvlEmpty("" + mberInfo.get("mberId"));
		}
		commonMap.put("clasMberId", mberId);
		Map chMberInfo = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
		if (chMberInfo != null) {
			model.addAttribute("chMberInfo", chMberInfo);
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clasHmpgId"), null);
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clasHmpgId"),
					chMberInfo);

		} else {
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clasHmpgId"), null);
			model.addAttribute("chMberInfo", null);
		}
	}
	
	/**
	 * 동아리 기본정보 조회 및 셋팅
	 * @param request
	 * @param model
	 * @param commonMap
	 * @param chBbsInfo
	 * @param sysId
	 * @throws IOException
	 * @throws SQLException
	 */
	protected void settingClubHmpgInfo(HttpServletRequest request, ModelMap model, CommonMap commonMap, Map chBbsInfo,
			String sysId) throws IOException, SQLException {
		// 시스템아이디 입력
		commonMap.put("sysId", sysId);
		// 학급홈페이지 아이디 검증 및 입력
		String clubHmpgId = AddonUtil.nvlEmpty("" + chBbsInfo.get("clubHmpgId"));
		if (!clubHmpgId.equals("")) {
			commonMap.put("clubHmpgId", clubHmpgId);
			request.setAttribute("clubHmpgId", clubHmpgId);
			request.setAttribute("selHmpgId", "&clubHmpgId=" + clubHmpgId);
		}
		Map clubHmpgInfo = commonService.selectMap("sch_cb_club.selectClubHmpgInfo", commonMap.getMap());
		HttpSession session = request.getSession();
		session.setAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclubHmpgInfo_" + commonMap.get("clubHmpgId"), null);
		session.setAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclubHmpgInfo_" + commonMap.get("clubHmpgId"),
				clubHmpgInfo);
		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		// 학급홈페이지 회원 여부 및 권한 체크
		String mberId = "HOMEPAGE(ANY)";
		if (mberInfo != null) {
			mberId = AddonUtil.nvlEmpty("" + mberInfo.get("mberId"));
		}
		commonMap.put("clubMberId", mberId);
		Map chMberInfo = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());
		if (chMberInfo != null) {
			model.addAttribute("chMberInfo", chMberInfo);
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clubHmpgId"), null);
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clubHmpgId"),
					chMberInfo);

		} else {
			session.setAttribute(
					SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + commonMap.get("clubHmpgId"), null);
			model.addAttribute("chMberInfo", null);
		}
	}
	
	/**
	 * 게시글 설정보정
	 * @param nttList
	 * @param bbsInfo
	 * @param userInfo
	 * @param manageBbsAuthAt
	 * @param newTagAt
	 * @return
	 */
	protected List transNttInfo(List nttList, Map bbsInfo, Map userInfo, String manageBbsAuthAt, String newTagAt) {
		if (nttList.size() > 0) {
			String newTag = "";
			// 게시물 리스트 호출
			List newNttList = new ArrayList();
			for (int nt = 0; nt < nttList.size(); nt++) {
				Map nttMap = (Map) nttList.get(nt);
				newTag = "";

				// new 태그 부착 체크
				if (newTagAt.equals("Y") && nttMap.get("regDt") != null && nttMap.get("regDt") != "") {
					String strRegDt = (String) nttMap.get("regDate");
					int iNewHours = Integer.parseInt("" + bbsInfo.get("newNttNtcnHour"));
					if (AddonUtil.getTimeInterval(AddonUtil.getDateH(), strRegDt) <= iNewHours) {
						newTag = "<b class=\"btn_S btn_blue\">새글</b>";
					}
					nttMap.put("newTag", newTag);
				}

				// 게시물 내용 체크
				if (nttMap.get("nttCn") != null && nttMap.get("nttCn") != "") {
					String nttCn = (String) nttMap.get("nttCn");
					// 웹필터 사용
					if (bbsInfo.get("editrUseAt").equals("Y")) {
						nttCn = WebFilterUtil.getSecReverseTxt(nttCn);
						// 웹필터 사용 X
					} else {
						nttCn = CommonUtil.getTextareaPrint(nttCn);
					}
					nttMap.put("nttCn", nttCn);
				}
				// 익명게시판이고 관리권한이 없는 경우
				if((AddonUtil.nvlEmpty(bbsInfo.get("annymtyUseAt")+"").equals("Y")|| AddonUtil.nvlEmpty(nttMap.get("nttAnnymtyUseAt")+"").equals("Y")) && manageBbsAuthAt.equals("N")){
					// 본인글이 아닌경우 익명으로 변경
					String getRegId = AddonUtil.nvlEmpty("" + nttMap.get("regId"));
					String userRegId = "";
					if (userInfo != null) {
						userRegId = "" + userInfo.get("mberId");
					}
					if (!getRegId.equals(userRegId)) {
						nttMap.put("regNm", "***");

					}
				}
				newNttList.add(nttMap);
			}
			nttList = newNttList;
		}
		return nttList;
	}
	
	public String insertNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		String returnPage = ""; // 리턴 페이지 설정
		String bbsPage = ""; // 게시판 페이지 설정

		try {

			HttpSession session = request.getSession();

			// 자동 글 등록 방지를 위해 세션 값 셋팅
			KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
			generator.initialize(KEY_SIZE);

			KeyPair keyPair = generator.genKeyPair();
			PrivateKey privateKey = keyPair.getPrivate();
			//RedisSessionConfig serializer가 해당 객체를 직렬화 하지 못하여 base64로 인코딩한 값을 넣음
			String privateKey2base64 = Base64.getEncoder().encodeToString(privateKey.getEncoded());
			
			// 세션에 공개키의 문자열을 키로하여 개인키를 저장한다.
			session.setAttribute("_NanttRsaPrivateKey_", privateKey2base64);
			// 자동글 등록방지 END

			// 주제별 게시판 리스트
			if (paramMap.get("subjectId") != null) {
				paramMap.put("subjectBbsId", paramMap.get("subjectId"));
				model.addAttribute("subjectBbsId", paramMap.get("subjectBbsId"));
			}

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId")) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
			model.addAttribute("RQbbsId", paramMap.get("bbsId").toString());

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}

			// 사용자정보
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 사용자 정보 조회
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			// 게시판 정보 조회
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");
			}
			model.addAttribute("RQbbsInfo", bbsInfo);

			// 학급홈페이지 게시판 : 메뉴접근 권한 체크 x
			if (!bbsInfo.get("bbsPrpos").equals("CLUBHMPG") && !bbsInfo.get("bbsPrpos").equals("CLASHMPG")
					&& !bbsInfo.get("bbsId").equals("3000350")) {
				if (!commonMenuAccess.menuAccessCheck(request, paramMap, sysID, accessMenuTy)) {
					return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
				}
			}

			// 답글 게시판 체크
			if (paramMap.get("upperNttSn") != null && bbsInfo.get("replyAt").toString().equals("Y")) {
				model.addAttribute("upperNttSn", paramMap.get("upperNttSn"));
				Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
				if (nttInfo != null) {
					String upperNttSj = AddonUtil.nvlEmpty("" + nttInfo.get("nttSj"));
					model.addAttribute("upperNttSj", upperNttSj);
				}

			}

			// 게시판 타입 조회
			String bbsTy = (String) bbsInfo.get("bbsTy");

			// 게시판 타입 별 관리자의 파일 용량 리스트 조회
			if (bbsTy != null) {
				paramMap.put("bbsTy", bbsInfo.get("bbsTy"));
				Map fileSizeInfo = commonService.selectMap("sch_na_ntt.selectFileSizeInfo", paramMap.getMap());
				model.addAttribute("fileSizeInfo", fileSizeInfo);
			}
			
			if("NORMAL".equals(bbsTy) || "PIC".equals(bbsTy)) {
				String tempUseAt = Objects.toString(paramMap.get("tempUseAt"), "");
				// 임시저장 버튼 노출 여부
				model.addAttribute("tempSaveAt", "Y");
				
				if(!tempUseAt.isEmpty()) {
					String chkBbsId = Objects.toString(userInfo.get("chkBbsId"), "");
					
					if(!chkBbsId.equals(paramMap.get("bbsId"))) {
						return CommonUtil.alertException(response, "유효하지 않은 접근입니다.");	
					}
					
					Map tempMap = new HashMap();
					tempMap.put("regId", (userInfo != null && userInfo.get("mberId") != null) ? userInfo.get("mberId").toString() : "");
					tempMap.put("bbsId", paramMap.get("bbsId"));
					
					// 임시저장 게시글 조회
					Map tempNttInfo = commonService.selectMap("sch_na_ntt.selectTempNttInfo", tempMap);
					
					// 임시저장 여부 확인
					if("Y".equals(tempUseAt)) {
						model.addAttribute("tempNttInfo", tempNttInfo);
					}
					else if("N".equals(tempUseAt) && tempNttInfo != null){
						// 임시저장된 게시물 불러오기 취소한 경우 삭제
						deleteTempNttInfo(tempNttInfo);
					}
				}
			}

			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG") || bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}

			// 게시판 용도 조회 ( 게시판 권한 체크, 리턴페이지 설정 목적 )
			String bbsPrpos = bbsInfo.get("bbsPrpos").toString();
			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));

					if (AddonUtil.nvlEmpty((String) bbsInfo.get("noticeSe")).equals("D")) {
						returnPage = "nfu/sch/co/cv/cvHmpgNttArimInsert";
					} else {
						// 리턴페이지 설정
						returnPage = "nfu/sch/co/cv/tmplat/" + clasTmplatId + "/subLayout";
					}
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {
				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cb/tmplat/" + clubTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}
				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else { // 일반 홈페이지 게시판인 경우

				// 게시판 추가항목 조회
				paramMap.put("useAt", "Y");
				List bbsAdit = commonService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
				model.addAttribute("RQbbsAdit", bbsAditSetup(bbsAdit));

				// 리턴 페이지 설정
				returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
			}

			// 공지사항 분류값
			if(bbsTy.equals("NORMAL")) {
				String noticeSe = AddonUtil.nvlEmpty(""+bbsInfo.get("noticeSe"));
				String cvplAt = AddonUtil.nvlEmpty(""+bbsInfo.get("cvplAt"));
				String sysId = AddonUtil.nvlEmpty(""+bbsInfo.get("sysId"));
				if(noticeSe.equals("N") && cvplAt.equals("N") && bbsPrpos.equals("HOMEPAGE") && !sysId.equals("dreameon")) {
					model.addAttribute("noticeYn", "Y");
				} else {
					model.addAttribute("noticeYn", "N");
				}
			}
			
			// 게시판 타입 호출
			bbsTy = (String) bbsInfo.get("bbsTy");
			// 동영상게시판 일 경우
			if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")) {
				bbsPage = "nttVodInsert.jsp";
			} else if (bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
				bbsPage = "nttPicVodInsert.jsp";
			} else if (bbsTy.equals("STTEMNT")) {
				bbsPage = "nttSttemntInsert.jsp";
			} else {

				// 일반,사진,갤러리 게시판일 경우
				bbsPage = "nttInsert.jsp";
			}
			model.addAttribute("content", "nfu/sch/co/na/" + bbsPage);

			// 게시판 권한 조회
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 글쓰기 권한 체크
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
				// 본인인증 체크
				if (userInfo == null && bbsAuth.get("writAuthor") != null
						&& bbsAuth.get("writAuthor").toString().equals("common=1")) {
					String returnTy = iPinPageChk(bbsInfo, model);
					return returnTy;
				} else {
					return CommonUtil.alertException(response, bbsAuth.get("writMssage").toString());
				}
			}

			if (userInfo != null && CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
				model.addAttribute("manageYn", "Y");
			} else {
				model.addAttribute("manageYn", "N");
			}
			/** 승인 게시판 체크 */
			if (bbsInfo.get("confmUseAt") != null) {

				// 승인 게시판 체크
				NANttController.confmBbsChk(userInfo, sysID, (String) bbsInfo.get("confmUseAt"), bbsAuth, paramMap.getMap());
				model.addAttribute("manageAt", paramMap.get("manageAt"));
				model.addAttribute("confmBeginDt", paramMap.get("confmBeginDt"));
				model.addAttribute("confmEndDt", paramMap.get("confmEndDt"));

			} else {
				paramMap.put("confmUseAt", null);
				paramMap.put("manageAt", null);
				model.addAttribute("manageAt", null);
			}
			/** 승인 게시판 체크 종료 */

			// 공지가능여부 권한체크
			/*
			 * if (CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo,
			 * bbsPrpos) && bbsInfo.get("noticeAt").equals("Y")) {
			 * model.addAttribute("noticeAt", "Y"); } else {
			 * model.addAttribute("noticeAt", "N"); }
			 */
			if (bbsInfo.get("noticeAt").equals("Y")) {
				model.addAttribute("noticeAt", "Y");
			} else if (CommonAuth.hasSuperAuth(userInfo) && (bbsInfo.get("bbsId").toString().equals("3000410")
					|| bbsInfo.get("bbsId").toString().equals("5076590")
					|| bbsInfo.get("bbsId").toString().equals("5035641"))) {
				model.addAttribute("noticeAt", "Y");
			} else {
				model.addAttribute("noticeAt", "N");
			}

			if(!AddonUtil.nvlEmpty(""+paramMap.get("copyNttSn")).equals("")) {
				Map nttMap  = new HashMap();
				nttMap.put("nttSn",paramMap.get("copyNttSn"));
				Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", nttMap);
				
				if(nttInfo != null) {
					String nttInfoCn="";
					if (nttInfo.get("nttCn") != null) {
						 nttInfoCn = nttInfo.get("nttCn").toString();
						if (bbsInfo.get("editrUseAt").equals("Y")) {
							nttInfoCn = WebFilterUtil.getSecReverseTxt(nttInfoCn);
						} else {
							nttInfoCn = CommonUtil.getTextareaPrint(nttInfoCn);
						}
					}
					nttInfo.put("nttCn", nttInfoCn);
					model.addAttribute("copyNttInfo",nttInfo);
				}
				
			}
			
			if (bbsInfo.get("bbsId").toString().equals("3000350")) {
				// 기관 리스트 호출
				List insttList = commonService.selectList("sch_sm_sys.selectInsttList", paramMap.getMap());
				model.addAttribute("insttList", insttList);

				// 공통 팝업 적용 지역 (기관 리스트 호출)
				List delInsttList = commonService.selectList("sch_sm_sys.selectInsttSmList", paramMap.getMap());
				model.addAttribute("delInsttList", delInsttList);

				List fondList = commonService.selectList("sch_sm_sys.selectFondList", paramMap.getMap());
				if (fondList != null && fondList.size() > 0) {
					Map fondInfo = new HashMap<>();
					String fondInfoAll = "";
					for (int i = 0; fondList.size() > i; i++) {
						fondInfo = (Map) fondList.get(i);
						if (i == 0) {
							fondInfoAll = fondInfo.get("fond") + "";
						} else {
							fondInfoAll += "," + fondInfo.get("fond");
						}
					}
					model.addAttribute("noticeSysFondAll", fondInfoAll);
					model.addAttribute("fondList", fondList);
				}

			}

			String noticeSDt = CommonUtil.getDate();
			String noticeSYear = "" + ((Calendar.getInstance()).get(Calendar.YEAR) + 3);
			model.addAttribute("RQnoticeSDt", noticeSDt);
			model.addAttribute("RQnoticeYear", noticeSYear);

			// 파일저장소경로
			// String fileSavePath = sysInfo.get("sysId") + "/ntt/" +
			// paramMap.get("bbsId").toString();
			// bbs/files/연도/그룹코드(유,초,중,고,특수,기타)/시스템아이디/na/bbs_게시판아이디/ntt_게시물시퀀스
			String fileSavePath = "bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/"
					+ sysInfo.get("sysId") + "/ntt/" + paramMap.get("bbsId").toString();
			model.addAttribute("fileSavePath", fileSavePath);

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertNttPage] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[insertNttPage] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return returnPage;
	}
	
	/**
	 * 임시 게시글 데이터 삭제
	 *
	 * @param paramMap
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	protected void deleteTempNttInfo(Map paramMap) throws IOException, SQLException {
		List<Map> fileList = commonService.selectList("sch_na_ntt.selectTempNttFileList", paramMap);

		for(int i = 0; i < fileList.size(); i++) {
			Map fileInfo = fileList.get(i);
			// 파일 삭제
			String fileTy = (String) fileInfo.get("fileTy");

			// 사진 ,갤러리 게시판 일 경우 썸네일 파일 삭제
			if (fileTy.equals("img")) {
				// 썸네일 파일삭제
				String thumbPath = fileInfo.get("thumbFilpth").toString();
				commonFileService.fileDelete(thumbPath);

				// 첨부파일 삭제
				String filePath = fileInfo.get("flpth").toString();
				//경로 필터링
				filePath = WebFilterUtil.getFilePathFilter(filePath);
				
				commonFileService.fileDelete(filePath);

			} else {
				// 첨부파일 삭제
				String filePath = fileInfo.get("flpth").toString();
				//경로 필터링
				filePath = WebFilterUtil.getFilePathFilter(filePath);
				
				commonFileService.fileDelete(filePath);
			}
			
			// 임시게시글 파일 데이터 삭제
			commonService.deleteQuery("sch_na_ntt.deleteTempNttFile", fileInfo);
		}
		
		// 임시 게시글 삭제
		commonService.deleteQuery("sch_na_ntt.deleteTempNttInfo", paramMap);
	}
	
	/**
	 * 본인인증 페이지 체크
	 * @param bbsInfo
	 * @param model
	 * @return
	 */
	protected String iPinPageChk(Map bbsInfo, ModelMap model) {

		// 본인인증 페이지 타입 호출 ( main / login )
		//String ipinPage = AddonUtil.nvlEmpty((String) bbsInfo.get("ipinPage"), "login");

		// 시스템 아이디 설정
		String sysId = (String) bbsInfo.get("sysId");

		// 로그인페이지
		/*
		 * if (ipinPage.equals("login")) { model.addAttribute("nttReturnUrl",
		 * "/" + sysId + "/lo/login/loginPage.do");
		 * 
		 * // 메인페이지 } else { model.addAttribute("nttReturnUrl", "/" + sysId +
		 * "/main.do"); }
		 */
		model.addAttribute("nttReturnUrl", "/" + sysId + "/common/certification.do");
		return "nfu/sch/co/na/nttReturnUrl";
	}
	
	/**
	 * SMS발송 전화번호 체크
	 * 
	 * @param commonmap
	 * @return
	 */
	public boolean checkValidation(CommonMap commonmap) {

		String call_to = Objects.toString(commonmap.get("call_to"), "");
		String call_from = Objects.toString(commonmap.get("call_from"), "");

		// callTo, callFrom 둘다 9자리 이상
		if (call_to.length() < 9 || call_from.length() < 9) {
			return false;
		}

		// 수신번호는 10자리 이상
		if (call_to.length() < 10) {
			return false;
		}

		// callTo, callFrom 둘다 첫째자리는 무조건 0 체크
		if (call_to.startsWith("0") && call_from.startsWith("0")) {
			if (!call_to.startsWith("055")) {
				return true;
			} else {
				return false;
			}
		} else {
			return false;
		}
	}
	
	public String selectNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {
		String returnPage = ""; // 리턴 페이지 설정
		String bbsPage = "";// 게시판 페이지 설정

		try {

			HttpSession session = request.getSession();

			// 자동 글 등록 방지를 위해 세션 값 셋팅
			KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
			generator.initialize(KEY_SIZE);

			KeyPair keyPair = generator.genKeyPair();
			PrivateKey privateKey = keyPair.getPrivate();
			//RedisSessionConfig serializer가 해당 객체를 직렬화 하지 못하여 base64로 인코딩한 값을 넣음
			String privateKey2base64 = Base64.getEncoder().encodeToString(privateKey.getEncoded());

			// 세션에 공개키의 문자열을 키로하여 개인키를 저장한다.
			session.setAttribute("_NanttRsaPrivateKey_", privateKey2base64);
			// 자동글 등록방지 END

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("nttSn")) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}

			// 게시물 정보
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
			if (nttInfo == null || nttInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시물이 존재하지않습니다.");
			}

			// 이동 게시물 체크
			if (nttInfo.get("beforeId") != null && !nttInfo.get("beforeId").equals("")) {
				Map<String, Object> tempMap = new HashMap<String, Object>();

				tempMap.put("bbsId", nttInfo.get("beforeId"));
				tempMap.put("sysId", sysID);

				String oriBbsNm = "";
				List<Map<String, Object>> coursList = commonService.selectList("sch_mn_menu.selectBbsCoursList", tempMap);

				for (int i = 0; i < coursList.size(); i++) {
					if ((coursList.size() - 1) == i) {
						oriBbsNm += coursList.get(i).get("menuNavi");
					} else {
						oriBbsNm += coursList.get(i).get("menuNavi") + ", ";
					}
				}

				model.addAttribute("oriBbsNm", oriBbsNm);
			}

			String bbsId = nttInfo.get("bbsId").toString();
			paramMap.put("bbsId", bbsId);
			paramMap.put("sysId", sysID);

			// 게시판 정보
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");
			}

			// 게시판 첨부파일 번역 정보
			Map atchTransInfo = commonService.selectMap("sch_bm_bbs.selectAtchTransInfo", paramMap.getMap());
			model.addAttribute("atchTransInfo", atchTransInfo);

			//교직원 여부 체크 => 행정에서는 로그인할때 세션에 만들어줌 학교는 없어서 주석처리
//			if ("Y".equals(bbsInfo.get("edcAt"))) {
//				Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
//				if (memInfo != null) {
//					if (!CommonAuth.hasHomeSuperAuth(memInfo, sysID)) {
//						if ("null".equals(memInfo.get("pkiDn"))) {
//							return CommonUtil.alertException(response, "교직원 전용 메뉴 입니다.", "/" + sysID + "/main.do");
//						}
//					}
//				} else {
//					return CommonUtil.alertException(response, "로그인을 해주세요.", "/" + sysID + "/main.do");
//				}
//			}
			
			// 게시판 타입 조회
			String bbsTy = bbsInfo.get("bbsTy").toString();
			// VOD 파일업로드체크
			if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")
					|| bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
				// String getUrl =
				// AddonUtil.nvlEmpty(""+nttInfo.get("aditCol2"));
				// boolean fileUploadCheck = true;
				// if(getUrl !=""){
				// URL url = new URL(getUrl);
				// try {
				// InputStream is = url.openStream ();
				// is = new BufferedInputStream (is);
				// Reader reader = new InputStreamReader(is);
				// if (reader.read() == -1) {
				// fileUploadCheck = false;
				// }
				// } catch (Exception e) {
				// fileUploadCheck = false;
				// }
				// }else{
				// fileUploadCheck = false;
				// }
				//
				// nttInfo.put("fileUploadCheck", fileUploadCheck);
			}
			model.addAttribute("RQnttInfo", nttInfo);

			// 학급홈페이지 게시판 : 메뉴접근 권한 체크 x
			if (!bbsInfo.get("bbsPrpos").equals("CLUBHMPG") && !bbsInfo.get("bbsPrpos").equals("CLASHMPG")
					&& !bbsId.equals("3000350")) {
				if (!commonMenuAccess.menuAccessCheck(request, paramMap, sysID, accessMenuTy)) {
					return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
				}
			}

			// 좋아요, 싫어요 정보 조회
			// 삭제,이동 이력 조회
			String nttStsfdg = AddonUtil.nvlEmpty((String) bbsInfo.get("nttStsfdg"));
			if (nttStsfdg.equals("Y")) {
				model.addAttribute("nttStsfdg", nttStsfdg);
			}

			// 사진게시판, 갤러리
			if (bbsTy.equals("PIC") || bbsTy.equals("GAL") || bbsTy.equals("SUBJECTALBUM")) {
				bbsPage = "nttPicInfo.jsp";
			} else if (bbsTy.equals("IMG")) {
				bbsPage = "nttImgInfo.jsp";
			}
			// 동영상
			else if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")) {
				bbsPage = "nttVodInfo.jsp";
			}
			// 동영상
			else if (bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
				bbsPage = "nttPicVodInfo.jsp";
			}
			// 음악게시판
			else if (bbsTy.equals("MUSIC")) {
				bbsPage = "nttMusicInfo.jsp";
			}
			// 일반 게시판
			else {
				bbsPage = "nttInfo.jsp";
			}
			model.addAttribute("content", "nfu/sch/co/na/" + bbsPage);

			// 게시글 태그 처리 ( 에디터 사용시 )
			String nttInfoCn = null;
			if (nttInfo.get("nttCn") != null) {
				nttInfoCn = nttInfo.get("nttCn").toString();
				// PostgreSQL bytea 데이터가 \x로 시작하는 16진수 문자열인 경우 처리
			    if (nttInfoCn.startsWith("\\x")) {
			        try {
			            // \x 제거하고 16진수 문자열 추출
			            String hexStr = nttInfoCn.substring(2);
			            // 16진수 문자열을 바이트 배열로 변환
			            byte[] bytes = new byte[hexStr.length() / 2];
			            for (int i = 0; i < hexStr.length(); i += 2) {
			                bytes[i / 2] = (byte) Integer.parseInt(hexStr.substring(i, i + 2), 16);
			            }
			            // 바이트 배열을 UTF-8 문자열로 변환
			            nttInfoCn = new String(bytes, StandardCharsets.UTF_8);
			        } catch (NullPointerException e) {
			            // 변환 실패 시 원래 문자열 사용
			        	log.debug(" NANttSchServiceImpl[selectNttInfo] NullPointerException : "+e.getMessage());
			        } catch (Exception e) {
			            // 변환 실패 시 원래 문자열 사용
			        	log.debug(" NANttSchServiceImpl[selectNttInfo] Exception : "+e.getMessage());
			        }
			    }

				if (bbsInfo.get("editrUseAt").equals("Y")) {
					nttInfoCn = WebFilterUtil.getSecReverseTxt(nttInfoCn);
				} else {
					nttInfoCn = CommonUtil.getTextareaPrint(nttInfoCn);
				}

			}
			model.addAttribute("nttInfoCn", nttInfoCn);

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG") || bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}
			// 게시판 용도 조회 ( 게시판 권한 체크, 리턴페이지 설정 목적 )
			String bbsPrpos = bbsInfo.get("bbsPrpos").toString();
			String bbsExclArim = "N";
			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				/* 모바일유무 */
				String mobileAt = getMobileCheck(request);

				if (mobileAt.equals("Y") && AddonUtil.nvlEmpty((String) bbsInfo.get("noticeSe"), "").equals("D")) {
					bbsExclArim = mobileAt;
					request.setAttribute("bbsExclArim", bbsExclArim);
				}

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					if (AddonUtil.nvlEmpty((String) bbsInfo.get("noticeSe")).equals("D")) {
						returnPage = "nfu/sch/co/cv/cvHmpgNttArimInfo";
					} else {
						// 리턴페이지 설정
						returnPage = "nfu/sch/co/cv/tmplat/" + clasTmplatId + "/subLayout";
					}
					switch (sysID) {
					case "apple": // 관리시스템에서는 일반 게시판으로 처리
						returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
						break;
					}
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}
				String clasHmpgId = AddonUtil.nvlEmpty("" + chBbsInfo.get("clasHmpgId"));
				if (clasHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {

				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cb/tmplat/" + clubTmplatId + "/subLayout";
					switch (sysID) {
					case "apple": // 관리시스템에서는 일반 게시판으로 처리
						returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
						break;
					}
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = AddonUtil.nvlEmpty("" + chBbsInfo.get("clubHmpgId"));
				if (clubHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else { // 일반 홈페이지 게시판인 경우
				// 리턴 페이지 설정
				returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
			}

			// 모바일 알림장 예외처리
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 글열람 권한
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "readngAuthor", bbsPrpos, request)
					&& !bbsExclArim.equals("Y")) {

				if (userInfo == null) {
					// 본인인증 페이지 체크
					if (bbsAuth.get("readngAuthor") != null
							&& bbsAuth.get("readngAuthor").toString().equals("common=1")) {
						String returnTy = iPinPageChk(bbsInfo, model);
						return returnTy;
					}

					// 공지글일 경우 제외
					if (!AddonUtil.nvlEmpty("" + nttInfo.get("noticeAt")).equals("Y")) {
						return CommonUtil.alertException(response, bbsAuth.get("readngMssage").toString());
					}

				} else {

					// 본인게시물 여부 확인
					if (!userInfo.get("mberId").equals(nttInfo.get("regId"))) {
						// 공지글일 경우 제외
						if (!AddonUtil.nvlEmpty("" + nttInfo.get("noticeAt")).equals("Y")) {
							return CommonUtil.alertException(response, bbsAuth.get("readngMssage").toString());
						}
					}

				}

				// 본인인증 체크
			} else {

				if (userInfo == null && bbsAuth.get("readngAuthor") != null
						&& bbsAuth.get("readngAuthor").toString().equals("common=1")) {
					String returnTy = iPinPageChk(bbsInfo, model);
					return returnTy;
				}

			}
			// 비밀글 열람시 상위 게시물 아이디 조회
			String upperNttNum = AddonUtil.nvlEmpty("" + paramMap.get("upperNttNum"));
			String upperRegId = "";
			if (!upperNttNum.equals("")) {
				Map selectMap = new HashMap<>();
				selectMap.put("nttSn", upperNttNum);
				Map upperNttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", selectMap);
				if (upperNttInfo != null) {
					upperRegId = (String) upperNttInfo.get("regId");
				}
			}
			// 비밀글 체크 ( 민원게시판인 경우, 모든 게시물 비밀글로 체크 )
			if (nttInfo.get("secretAt").equals("Y") || bbsInfo.get("cvplAt").equals("Y")) {
				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "secretAuthor", bbsPrpos, request)) {
					if (userInfo == null || !userInfo.get("mberId").equals(nttInfo.get("regId"))
							&& !userInfo.get("mberId").equals(upperRegId)) {
						// 공지글일 경우 제외
						if (!AddonUtil.nvlEmpty("" + nttInfo.get("noticeAt")).equals("Y")) {
							return CommonUtil.alertException(response, bbsAuth.get("secretMssage").toString());
						}
					}

				}
			}

			/** 승인 게시판 체크 */
			if (bbsInfo.get("confmUseAt") != null) {
				// 승인 게시판 체크
				NANttController.confmBbsChk(userInfo, sysID, (String) bbsInfo.get("confmUseAt"), bbsAuth, paramMap.getMap());
				// 관리자 여부 체크
				model.addAttribute("manageAt", paramMap.get("manageAt"));
			}
			/** 승인 게시판 종료 */

			// 비공개 체크
			if (bbsInfo.get("clsdrUseAt").equals("Y") && nttInfo.get("clsdrAt").equals("Y")) {
				if (userInfo != null) {
					if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						if (!userInfo.get("mberId").equals(nttInfo.get("regId"))) {
							// 공지글일 경우 제외
							if (!AddonUtil.nvlEmpty("" + nttInfo.get("noticeAt")).equals("Y")) {
								return CommonUtil.alertException(response, bbsAuth.get("readngMssage") + "");
							}
						}
					}
				} else {
					// 공지글일 경우 제외
					if (!AddonUtil.nvlEmpty("" + AddonUtil.nvlEmpty("" + nttInfo.get("noticeAt"))).equals("Y")) {
						return CommonUtil.alertException(response, bbsAuth.get("readngMssage") + "");
					}
				}
			}

			// 진행상태 (게시판 관리자 이상)
			if (bbsInfo.get("sttusUseAt").equals("Y")) {
				if (userInfo != null) {
					if (CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						model.addAttribute("sttusYn", "Y");
					} else {
						model.addAttribute("sttusYn", "N");
					}
				} else {
					model.addAttribute("sttusYn", "N");
				}
			}

			// 열람자 아이디( 로그인 한 경우 )
			if (userInfo != null) {
				model.addAttribute("RQmberId", userInfo.get("mberId"));
			} else {
				model.addAttribute("RQmberId", "N");
			}
			model.addAttribute("RQbbsId", bbsId);

			// 게시판 정보 조회
			model.addAttribute("RQbbsInfo", bbsInfo);

			// 공지가능여부 권한체크
			if (bbsInfo.get("noticeAt").equals("Y")) {
				model.addAttribute("noticeAt", "Y");
			} else {
				model.addAttribute("noticeAt", "N");
			}

			// 익명설정 게시글 보기권한체크
			String annymtyViewAuthAt = "N";
			if (userInfo != null) {
				// 게시글등록기간설정시
				if (AddonUtil.nvlEmpty((String) bbsInfo.get("registPdUseAt")).equals("Y")) {
					// 게시판 관리 권한 체크
					if (CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						model.addAttribute("authorAt", "Y");
						annymtyViewAuthAt = "Y";
					} else {
						model.addAttribute("authorAt", "N");
					}
				} else {
					if (CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)
							|| AddonUtil.nvlEmpty((String) nttInfo.get("regId")).equals(userInfo.get("mberId"))) {
						model.addAttribute("authorAt", "Y");
						annymtyViewAuthAt = "Y";
					} else {
						model.addAttribute("authorAt", "N");
					}
				}

			}

			// 익명 설정 체크
			if (((bbsInfo.get("annymtyUseAt") != null && bbsInfo.get("annymtyUseAt").equals("Y"))
					|| (bbsInfo.get("annymtyUseAt") != null && !bbsInfo.get("annymtyUseAt").equals("Y")
							&& nttInfo.get("nttAnnymtyUseAt") != null && nttInfo.get("nttAnnymtyUseAt").equals("Y"))) && annymtyViewAuthAt.equals("N")) {
				String regNm = (String) nttInfo.get("regNm");
				regNm = "***";

				String getRegId = AddonUtil.nvlEmpty("" + nttInfo.get("regId"));
				String userRegId = "";
				if (userInfo != null) {
					userRegId = "" + userInfo.get("mberId");
				}
				if (!getRegId.equals(userRegId)) {
					nttInfo.put("regNm", regNm);
				}
			}
			if (AddonUtil.nvlEmpty(bbsInfo.get("annymtyUseAt") + "").equals("Y")
					|| AddonUtil.nvlEmpty(nttInfo.get("nttAnnymtyUseAt") + "").equals("Y")) {
				paramMap.put("annymtyUseAt", "Y");
				paramMap.put("nttannymtyUseAt", "Y");
			}

			// 게시판 추가항목 조회
			paramMap.put("useAt", "Y");
			List bbsAdit = commonService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
			model.addAttribute("RQbbsAdit", bbsAditSetup(bbsAdit));
			model.addAttribute("RQbbsAdit", bbsAditUpsate(bbsAdit, nttInfo));

			// 공유된 공지사항 게시물파일 조회
			if (!AddonUtil.nvlEmpty(nttInfo.get("noticeUpperSn") + "").equals("")) {
				paramMap.put("noticeUpperSn", nttInfo.get("noticeUpperSn") + "");
			}

			// 댓글권한
			if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "answerAuthor", bbsPrpos, request)
					|| (userInfo != null && userInfo.get("mberId").equals(nttInfo.get("regId")))) {
				model.addAttribute("answerYn", "Y");
			} else {
				model.addAttribute("answerYn", "N");
				model.addAttribute("answerMssage", bbsAuth.get("answerMssage").toString());
			}
			String[] answerAuthor = AddonUtil.nvlEmpty(((String) bbsAuth.get("answerAuthor")) + "").split(",");

			if (userInfo == null) {
				if (answerAuthor != null) {
					for (int i = 0; i < answerAuthor.length; i++) {
						if (answerAuthor[i].equals("common=1")) {
							model.addAttribute("pccWriteAuth", "Y");
							break;
						} else {
							model.addAttribute("pccWriteAuth", "N");
						}
					}
				}
			} else {
				model.addAttribute("pccWriteAuth", "N");
			}

			// 수정권한
			if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "updtAuthor", bbsPrpos, request)
					|| (userInfo != null && userInfo.get("mberId").equals(nttInfo.get("regId")))) {
				model.addAttribute("updtYn", "Y");
			} else {
				model.addAttribute("updtYn", "N");
			}

			// 삭제권한
			if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "deleteAuthor", bbsPrpos, request)
					|| (userInfo != null && userInfo.get("mberId").equals(nttInfo.get("regId")))) {
				model.addAttribute("deleteYn", "Y");
			} else {
				model.addAttribute("deleteYn", "N");
			}

			// 게시판 권한 체크
			if (userInfo != null
					&& CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
				model.addAttribute("writAuthor", "Y");
			} else {
				model.addAttribute("writAuthor", "N");
			} /** 게시물 이동 목록 **/
			// 관리자 모든 게시판 목록 호출
			paramMap.put("bbsTy", bbsTy);
			if (bbsPrpos.equals("HOMEPAGE")) {
				if (CommonAuth.hasHomeAdminAuth(userInfo, sysID)) {
					List bbsMoveList = commonService.selectList("sch_mn_menu.selectMoveBbsCoursList", paramMap.getMap());

					model.addAttribute("moveList", bbsMoveList);
					model.addAttribute("manageYn", "Y");
				} else if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "manageAuthor", bbsPrpos, request)) {

					model.addAttribute("manageYn", "Y");
					// 게시물 이동
					paramMap.put("sysId", sysID);
					List bbsMoveList = commonService.selectList("sch_mn_menu.selectMoveBbsCoursList", paramMap.getMap());
					List bbsList = new ArrayList<>();
					bbsAuth.clear();

					for (int i = 0; i < bbsMoveList.size(); i++) {
						bbsAuth = (Map) bbsMoveList.get(i);
						if (CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
							bbsList.add(bbsMoveList.get(i));
						}
					}
					model.addAttribute("moveList", bbsList);

				} else {
					model.addAttribute("manageYn", "N");
				}
			} else if (bbsPrpos.equals("CLASHMPG")) {
				//String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (CommonAuth.hasHomeAdminAuth(userInfo, sysID)
						|| CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "manageAuthor", bbsPrpos, request)) {
					List bbsMoveList = commonService.selectList("sch_mn_menu.selectMoveClasBbsList", paramMap.getMap());
					model.addAttribute("moveList", bbsMoveList);
					model.addAttribute("manageYn", "Y");
				} else {
					model.addAttribute("manageYn", "N");
				}
			} else {
				//String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (CommonAuth.hasHomeAdminAuth(userInfo, sysID)
						|| CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "manageAuthor", bbsPrpos, request)) {
					List bbsMoveList = commonService.selectList("sch_mn_menu.selectMoveClubBbsList", paramMap.getMap());
					model.addAttribute("moveList", bbsMoveList);
					model.addAttribute("manageYn", "Y");
				} else {
					model.addAttribute("manageYn", "N");
				}
			}

			if (bbsInfo.get("bbsId").toString().equals("3000350")) {
				
				List insttList = commonService.selectList("sch_sm_sys.selectInsttList", paramMap.getMap());
				model.addAttribute("insttList", insttList);
				String noticeApplcArea = nttInfo.get("noticeApplcArea") + "";
				String[] noticeApplcAreaList = null;
				if (!AddonUtil.nvlEmpty(noticeApplcArea).equals("")) {
					if (noticeApplcArea.contains(",")) {
						noticeApplcAreaList = noticeApplcArea.split(",");
					} else {
						noticeApplcAreaList = new String[1];
						noticeApplcAreaList[0] = noticeApplcArea;
					}
					model.addAttribute("noticeApplcAreaYCount", noticeApplcAreaList.length);

				}

				// 공지 시작일
				if (!AddonUtil.nvlEmpty(nttInfo.get("noticeBeginDt") + "").equals("")) {
					model.addAttribute("RQnoticeSDt",
							("" + nttInfo.get("noticeBeginDt")).substring(0, 10).replaceAll("-", "/"));
				}
				// 공지 종료일
				if (!AddonUtil.nvlEmpty(nttInfo.get("noticeEndDt") + "").equals("")) {
					model.addAttribute("RQnoticeEDt",
							("" + nttInfo.get("noticeEndDt")).substring(0, 10).replaceAll("-", "/"));
				}

				
				String[] srchNttAddSysIdList = null;
				Map srchMap = new HashMap<>();
				String srchNttAddSysId = AddonUtil.nvlEmpty(""+nttInfo.get("aditCol9"));
				if(!srchNttAddSysId.equals("")){
					if (srchNttAddSysId.contains(",")) {
						srchNttAddSysIdList = srchNttAddSysId.split(",");
					} else {
						srchNttAddSysIdList = new String[1];
						srchNttAddSysIdList[0] = srchNttAddSysId;
					}
					srchMap.put("srchNttAddSysIdList",srchNttAddSysIdList);
					List addList = commonService.selectList("sch_sm_sys.selectInsttSmList", srchMap);
					model.addAttribute("addList", addList);
				}
				
				srchNttAddSysIdList = null;
				String srchNttDelSysId = AddonUtil.nvlEmpty(""+nttInfo.get("aditCol10"));
				if(!srchNttDelSysId.equals("")){
					if (srchNttDelSysId.contains(",")) {
						srchNttAddSysIdList = srchNttDelSysId.split(",");
					} else {
						srchNttAddSysIdList = new String[1];
						srchNttAddSysIdList[0] = srchNttDelSysId;
					}
					srchMap.put("srchNttAddSysIdList",srchNttAddSysIdList);
					List delList = commonService.selectList("sch_sm_sys.selectInsttSmList", srchMap);
					model.addAttribute("delList", delList);;
				}
				
				List fondList = commonService.selectList("sch_sm_sys.selectFondList", paramMap.getMap());
				if (fondList != null && fondList.size() > 0) {
					Map fondInfo = new HashMap<>();
					String fondInfoAll = "";
					for (int i = 0; fondList.size() > i; i++) {
						fondInfo = (Map) fondList.get(i);
						if (i == 0) {
							fondInfoAll = fondInfo.get("fond") + "";
						} else {
							fondInfoAll += "," + fondInfo.get("fond");
						}
					}
					model.addAttribute("noticeSysFondAll", fondInfoAll);
					model.addAttribute("fondList", fondList);
				}
			}
			if (!MapUtils.isEmpty(userInfo)) {
				paramMap.put("mberId", AddonUtil.nvlEmpty(userInfo.get("mberId") + ""));
			}
			// 댓글리스트 및 댓글첨부파일
			List answerList = commonService.selectList("sch_na_ntt.selectNttAnswerList", paramMap.getMap());
			List newAnswerList = new ArrayList<>();
			for (int i = 0; i < answerList.size(); i++) {
				Map answerMap = (Map) answerList.get(i);
				if (answerMap.get("answerUseAt").equals("N")) {
					answerMap.put("answerCn", "삭제된 게시물입니다.");
				}
				newAnswerList.add(answerMap);
			}
			model.addAttribute("RQanswerList", newAnswerList);
			// 게시판 관리자 댓글 관련 권한 체크
			paramMap.put("bbsAnswerManageCheck", "N");
			List bbsManageList = commonService.selectList("sch_au_author.selectAuthorMberList", paramMap.getMap());
			if (bbsManageList.size() == 1) {
				model.put("bbsAnswerManageCheck", "Y");
			}

			// 이전글
			Map prevNttInfo = commonService.selectMap("sch_na_ntt.selectPrevNttInfo", paramMap.getMap());
			model.addAttribute("RQprevNttInfo", prevNttInfo);

			// 다음글
			Map nextNttInfo = commonService.selectMap("sch_na_ntt.selectNextNttInfo", paramMap.getMap());
			model.addAttribute("RQnextNttInfo", nextNttInfo);

			// 조회수 증가
			commonService.updateQuery("sch_na_ntt.updateNttRdcnt", paramMap.getMap());

			switch (sysID) {
			case "apple": // 관리시스템에서 접근했는지를 표시
				model.addAttribute("isApple", true);
				model.addAttribute("dataId", paramMap.getMap().get("data_id"));
				model.addAttribute("isCombine", CommonAuth.hasCombineAuth(userInfo));
				break;
			}

			// 파일리스트 조회
			List nttFileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
			if (nttFileList.size() > 0) {
				for (int i = 0; i < nttFileList.size(); i++) {
					EgovMap fileMap = (EgovMap) nttFileList.get(i);
					/*
					 * // 문서변환솔루션 선언 - ywhan20140424, kbj20171107, ywhan20180916
					 * ConvertToHtml convert = new ConvertToHtml(); String
					 * realPath = CommonGlobals.getProperty("Globals.WebRoot");
					 * // 변환대상 파일의 절대경로 String inputFile =
					 * realPath+fileMap.get("flpth"); // 변환된 HTML 파일 저장경로 String
					 * outputPath = realPath + "/upload/temp/convertToHtml"; //
					 * 생성할 HTML의 파일명 (ex: sample => sample.htm 파일 생성됨) String
					 * resultName =
					 * CommonUtil.encryptAes(fileMap.get("bbsId")+"_"+fileMap.
					 * get("nttSn")+"_"+fileMap.get("fileSn")); // HTML의 TITLE
					 * String titleName = ""+fileMap.get("fileNm");
					 * 
					 * // 저장경로에 월별 폴더 생성 outputPath =
					 * convert.makeMonthDir(outputPath,sysID); // 문서호출용-저장파일명
					 * String saveFileName = resultName; // 문서호출용-저장경로 String
					 * saveFilePath =
					 * CommonUtil.getMonth().replace("/","")+"/"+sysID+"/";
					 * 
					 * // 변환실행 int outputValue =
					 * convert.convertToHtml(inputFile, outputPath, resultName,
					 * titleName);
					 * 
					 * // 해당 파일경로 String realDocPath = ""; boolean
					 * realDocPathView = false; if(outputValue == 0) { // 실제
					 * 문서변환 성공유무를 지정된 파일존재유무로 판단 File transFile = new
					 * File(outputPath+"/"+resultName+".view.htm"); File
					 * transFile2 = new File(outputPath+"/"+resultName+".xml");
					 * if(transFile.exists() || (!transFile.exists() &&
					 * transFile2.exists())){ // 생성된 실제파일경로 realDocPath =
					 * outputPath.replaceAll(realPath,"")+"/"+resultName+
					 * ".view.htm"; realDocPathView = true; } } // 문서호출용-저장파일명
					 * fileMap.put("saveFileName",saveFileName); // 문서호출용-저장경로
					 * fileMap.put("saveFilePath",saveFilePath);
					 * fileMap.put("realDocPath",realDocPath);
					 * fileMap.put("realDocPathView",realDocPathView);
					 */
					String dwldUrl = AddonUtil.nvlEmpty("" + fileMap.get("dwldUrl"));
					// 파일다운로드키 입력 : 이관 등의 이유로 누락된 경우
					if (dwldUrl.equals("") || dwldUrl.equals("1111")) {
						CommonMap commonMap = new CommonMap();
						dwldUrl = CommonUtil.encryptAes("" + fileMap.get("fileSn"));
						fileMap.put("dwldUrl", dwldUrl);
						commonMap.put("dwldUrl", dwldUrl);
						commonMap.put("fileSn", "" + fileMap.get("fileSn"));
						commonService.updateQuery("sch_na_ntt.updateDwldUrl", commonMap.getMap());
					}
				}
			}
			model.addAttribute("RQnttFileList", nttFileList);
			
			// 게시물 스크랩 여부 체크
			String scrpAt = "N";
			
			if(userInfo != null) {
				paramMap.put("regId", userInfo.get("mberId").toString());
				int dplCnt = (int) commonService.selectObject("sch_mp_mypage.selectNttScrpDplCheck", paramMap.getMap());
				if(dplCnt > 0) {
					scrpAt = "Y";
				} else {
					scrpAt = "N";
				}				
			}
			
 			model.addAttribute("scrpAt", scrpAt);

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[selectNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}

		return returnPage;
	}
	
	protected List bbsAditUpsate(List bbsAdit, Map nttInfo) {
		if (bbsAdit == null) {
			return null;
		}
		if (nttInfo == null) {
			return null;
		}
		List bbsAditList = new ArrayList<>();
		for (int i = 0; bbsAdit != null && i < bbsAdit.size(); i++) {
			Map nttAdit = (Map) bbsAdit.get(i);
			String strTypeValue = "" + nttAdit.get("aditValue");
			if (nttAdit.get("aditTy") != null) {
				if (nttAdit.get("aditTy").equals("SELECT") || nttAdit.get("aditTy").equals("YEAR")) {
					if (nttAdit.get("aditTy").equals("YEAR")) {
						strTypeValue = CommonUtil.makeCbDataFrYear(strTypeValue);
					}
					Vector veCbData = CommonUtil.getCbData(strTypeValue);
					nttAdit.put("aditColSelest", veCbData);
				} else if (nttAdit.get("aditTy").equals("TELNO")) {
					String strValue = "" + nttInfo.get("aditCol" + nttAdit.get("colNm"));
					Vector veTelno = CommonUtil.GetEleFromString(strValue, "-");
					nttAdit.put("aditColTelno", veTelno);
				} else if (nttAdit.get("aditTy").equals("LINK")) {
					String strValue = "" + nttInfo.get("aditCol" + nttAdit.get("colNm"));
					Vector veLink = CommonUtil.GetEleFromString(strValue, ";");
					nttAdit.put("aditColLink", veLink);
				}
			}
			bbsAditList.add(nttAdit);
		}
		return bbsAditList;
	}
	
	public void selectNttCnInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		// 게시물 내용 설정
		String nttCn = "";

		try {

			// 게시물 정보 호출
			Map nttCnInfo = commonService.selectMap("sch_na_ntt.selectNttCnInfo", paramMap.getMap());
			if (nttCnInfo != null) {
				// 게시물 내용 체크
				if (nttCnInfo.get("nttCn") != null) {
					nttCn = (String) nttCnInfo.get("nttCn");

					// 웹필터 태그 처리
					nttCn = WebFilterUtil.getSecReverseTxt(nttCn);

				} else {
					nttCn = "";
				}

			} else {
				nttCn = "";
			}
			paramMap.put("nttCn", nttCn);

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttInfo");
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String result = gson.toJson(paramMap.getMap());

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttCnInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}

		return;

	}
	
	public String selectConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		try {

			// 검색
			model.addAttribute("srchMap", paramMap.getMap());

			// 사용자 정보 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			if (userInfo == null || userInfo.isEmpty()) {
				return CommonUtil.alertException(response, "사용자 정보가 존재하지않습니다.");

			} else {
				paramMap.put("mberId", userInfo.get("mberId"));
			}

			// 게시판 정보 조회
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");

			} else {
				model.addAttribute("bbsInfo", bbsInfo);
				paramMap.put("bbsId", bbsInfo.get("bbsId"));
			}

			// 조회 기간 설정 ( 시작일 )
			if (paramMap.get("confmBeginDt") == null) {
				paramMap.put("confmBeginDt", CommonUtil.getMonthFirst());
			}

			model.addAttribute("confmBeginDt", paramMap.get("confmBeginDt"));
			// 조회 기간 설정 ( 종료일 )
			if (paramMap.get("confmEndDt") == null) {
				paramMap.put("confmEndDt", CommonUtil.getMonthEnmt());
			}
			model.addAttribute("confmEndDt", paramMap.get("confmEndDt"));

			// 페이지당 출력 게시물 갯수
			int listCo = 10;
			if (paramMap.get("listCo") == null) {

				// 게시판 설정값 : 페이지당 출력 게시물 갯수
				if (bbsInfo.get("pageNttCo") != null) {
					listCo = Integer.parseInt(bbsInfo.get("pageNttCo").toString());

				} else {
					listCo = 10;
				}

			} else {
				listCo = Integer.parseInt(paramMap.get("listCo").toString());
			}
			model.addAttribute("listCo", listCo);

			Map nttConfmAtPaging = commonService.selectPageList("sch_na_ntt.selectConfmAtList", paramMap.getMap(), listCo,
					request);
			model.addAttribute("nttConfmAtPaging", nttConfmAtPaging);

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttList");
		}

		model.addAttribute("content", "nfu/sch/co/na/nttConfmAt.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void insertNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		
		// 공지사항 꿈이온 등록 전용 map
        CommonMap commonMap = new CommonMap();

		try {
			HttpSession session = request.getSession();
			
			// 자동글등록방지END
			PrivateKey privateKey = null;
			
			String privateKey2Base64 = (String) session.getAttribute("_NanttRsaPrivateKey_");
			
			if(!EgovStringUtil.isEmpty(privateKey2Base64)) {
				byte[] keyBytes = Base64.getDecoder().decode(privateKey2Base64);
				privateKey = KeyFactory.getInstance("RSA").generatePrivate(new PKCS8EncodedKeySpec(keyBytes));
			}
			
			session.removeAttribute("_NanttRsaPrivateKey_"); // 키의 재사용을 막는다. 항상
																// 새로운 키를 받도록
																// 강제.
			if (privateKey == null) {
				retMap.put("resultAt", "P");
			} else {
				retMap.put("resultAt", "N");
			}
			// 자동글등록방지END

			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				retMap.put("resultAt", "E");
				return;
			}

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "S");
				return;
			}

			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 사용자 정보 조회
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG") || bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}

			if (userInfo == null) {
				retMap.put("resultAt", "M");
				return;
			}

			// 게시판 용도 조회 ( 게시판 권한 체크 목적 )
			// 게시판 용도 조회
			String bbsPrpos = bbsInfo.get("bbsPrpos").toString();
			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clasLimit");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {

				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clubLimit");
					return;
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			}

			if (userInfo != null) {
				// 글쓰기 권한
				Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
					retMap.put("resultAt", "X");
				}

				// 사용자 정보 등록
				paramMap.put("regId", userInfo.get("mberId"));
				paramMap.put("regNm", userInfo.get("mberNm"));
				paramMap.put("regIp", CommonUtil.getPublicIpByUser(request));

				/** 승인 게시판 체크 */
				if (paramMap.get("confmUseAt") != null) {
					// 승인 게시판 체크
					NANttController.confmBbsChk(userInfo, sysID, (String) paramMap.get("confmUseAt"), bbsAuth, paramMap.getMap());
					if (paramMap.get("manageAt") != null) {
						// 관리자 여부
						String manageAt = (String) paramMap.get("manageAt");
						if (manageAt.equals("Y")) {
							// 승인 여부 설정 : 게시판, 홈페이지 관리자는 자동 승인
							paramMap.put("confmAt", "Y");
							paramMap.put("confmDt", CommonUtil.getDate());
							paramMap.put("confmMberId", userInfo.get("mberId"));
							paramMap.put("confmMberNm", userInfo.get("mberNm"));

						} else {
							// 승인 여부 설정
							paramMap.put("confmAt", "N");
						}

					} else {
						// 승인 여부 설정
						paramMap.put("confmAt", "N");
					}
				}
				/** 승인 게시판 종료 */

			}
			
			//easycerti uprivacy safer 개인정보필터링 체크
			/*Map privacyMap = CommonUprivacySafer.PrivacyCheck(request, response, paramMap, sysID, userInfo);
			if(privacyMap != null && Objects.toString(privacyMap.get("resultPriv"),"").equals("Y")) {
				retMap.put("resultAt", "UP");
				retMap.put("resultMsg", privacyMap.get("resultString").toString());
				response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); // 500 강제 설정
				
				return;
			}*/
			
			// 임시저장 게시물 유무 확인
			Object tempNttSn = commonService.selectObject("sch_na_ntt.selectTempNttSn", paramMap.getMap());
			Object nttSn = null;
			// 임시저장된 게시물이 있고 임시저장된 게시물을 불러온 후 저장한 경우
			if(tempNttSn != null && "Y".equals(paramMap.get("tempUseAt"))){
				nttSn = tempNttSn;
				paramMap.put("nttSn", nttSn);
			}
			else {
				// 신규 게시물 시퀀스 조회
				nttSn = commonService.selectObject("sch_na_ntt.selectSeqNttSn", paramMap.getMap());
				paramMap.put("nttSn", nttSn);
			}
			

			// 게시판 타입 체크
			String bbsTy = paramMap.get("bbsTy").toString();
			// VOD 파일처리
			if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")
					|| bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
				paramMap.put("aditCol1", paramMap.get("thumbnail_url"));
				paramMap.put("aditCol2", paramMap.get("vod_url"));
			}
			// VOD 파일처리 완료

			// 민원 사용여부 체크
			String cvplAt = paramMap.get("cvplAt").toString();

			// 민원 사용여부 체크
			if (cvplAt.equals("Y")) {

				// 공지기능 사용여부 체크
				if (paramMap.get("noticeAt") != null) {
					String noticeAt = paramMap.get("noticeAt").toString();

					// 공지설정 시, 비밀글 사용 'N'
					if (noticeAt.equals("Y")) {
						paramMap.put("secretAt", "N");
					} else {
						paramMap.put("secretAt", "Y");
					}

				}
			}

			if (AddonUtil.nvlEmpty(retMap.get("resultAt")).equals("N")) {

				// 게시판 유니크 번호 조회
				// UniqueSnAdd 값이랑 게시물에 있는 nttUniqueSn max 값과 비교
				int nttUniqueSn = (int) commonService.selectObject("sch_na_ntt.selectNttUniqueSnMax", paramMap.getMap());
				paramMap.put("nttUniqueSn", nttUniqueSn + 1);

				// 필수값 설정
				if (paramMap.get("clsdrAt") == null || paramMap.get("clsdrAt").toString().equals("")) {
					paramMap.put("clsdrAt", "N");
				}

				if (bbsInfo.get("bbsId").toString().equals("3000350")) {

					// 공지사항 적용 학교 등록정보
					if (paramMap.getArrToStr("noticeTrgetSe") != null) {
						String noticeTrgetSe = paramMap.getArrToStr("noticeTrgetSe");
						String noticeTrgetSeArr[] = noticeTrgetSe.split(",");
						if (noticeTrgetSe.indexOf("all") > -1) {
							paramMap.put("noticeTrgetSe", "all");
						} else {
							// 체크한 기관 리스트 조회
							String noticeTrgetSeList = "";
							for (int i = 0; i < noticeTrgetSeArr.length; i++) {
								if (i == 0) {
									noticeTrgetSeList = noticeTrgetSeList + noticeTrgetSeArr[i];
								} else {
									noticeTrgetSeList = noticeTrgetSeList + "," + noticeTrgetSeArr[i];
								}
							}
							paramMap.put("noticeTrgetSe", noticeTrgetSeList);
						}
					}
					
					if(paramMap.getArrToStr("addInstt") != null){
						String addInstt = paramMap.getArrToStr("addInstt");
						String addInsttSeArr[] = addInstt.split(",");
						String addInsttSeList = "";
						for (int i = 0; i < addInsttSeArr.length; i++) {
							if (i == 0) {
								addInsttSeList = addInsttSeList + addInsttSeArr[i];
							} else {
								addInsttSeList = addInsttSeList + "," + addInsttSeArr[i];
							}
						}
						paramMap.put("aditCol9", addInsttSeList);
					}
					if(paramMap.getArrToStr("delInstt") != null){
						String delInstt = paramMap.getArrToStr("delInstt");
						String delInsttSeArr[] = delInstt.split(",");
						String delInsttSeList = "";
						for (int i = 0; i < delInsttSeArr.length; i++) {
							if (i == 0) {
								delInsttSeList = delInsttSeList + delInsttSeArr[i];
							} else {
								delInsttSeList = delInsttSeList + "," + delInsttSeArr[i];
							}
						}
						paramMap.put("aditCol10", delInsttSeList);
					}
					
					

					if (paramMap.getArrToStr("noticeSysFond") != null
							&& paramMap.getArrToStr("noticeSysFond").indexOf(",") > 0) {
						paramMap.put("noticeSysFond", paramMap.getArrToStr("noticeSysFond"));
					}

				}
				
				String tempAt = Objects.toString(paramMap.get("tempAt"), "N");
				String histGroupSeq = "";
				String nhistGroupSeq = "";
				
				if(tempAt.equals("Y")) {
					// 임시저장
					// 임시저장 게시물 확인
					int cnt = (int)commonService.selectObject("sch_na_ntt.selectTempNttCnt", paramMap.getMap());
					if(cnt == 0) {
						// 임시 저장 게시물 등록
						commonService.insertQuery("sch_na_ntt.insertTempNttInfo", paramMap.getMap());
					}
					else {
						// 임시 저장 게시물 수정
						commonService.updateQuery("sch_na_ntt.updateTempNttInfo", paramMap.getMap());
					}
				}
				else {
					// 임시저장한 게시물 데이터 삭제
					if(tempNttSn != null) {
						Map tempMap = new HashMap();
						tempMap.put("regId", userInfo.get("mberId"));
						tempMap.put("bbsId", paramMap.get("bbsId"));
						
						Map tempNttInfo = commonService.selectMap("sch_na_ntt.selectTempNttInfo", tempMap);
						// 임시저장 게시글 있고 임시저장된 게시글을 불러오기 한 후 저장한 경우
						if(tempNttInfo != null && "Y".equals(paramMap.get("tempUseAt"))){
							// 임시 게시글 삭제
							commonService.deleteQuery("sch_na_ntt.deleteTempNttInfo", tempMap);
						}
					}
					
					// 게시물등록
					int ret = commonService.insertQuery("sch_na_ntt.insertNttInfo", paramMap.getMap());

					histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
					paramMap.put("histGroupSeq", histGroupSeq);

					// 게시물 이력 등록
					paramMap.put("histTy", "I");
					paramMap.put("insertType", "ntt");
					paramMap.put("histUserId", "" + userInfo.get("mberId"));
					paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
					paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
					paramMap.put("bbsId", request.getParameter("bbsId"));
					int hret = commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());
					
					// 정상 등록 시
					if(ret > 0 && hret > 0) {
						// 학교 공지사항 등록 시 꿈이온 공지사항 등록 로직
						String aditCol13 = AddonUtil.nvlEmpty(String.valueOf(paramMap.get("aditCol13")));	// 꿈이온 등록 여부
						if(aditCol13.equals("Y")) {
				            // 기존 게시물 정보 다 가져오기
				            commonMap.putAll(paramMap.getMap());
							// 신규 게시물 시퀀스 조회
							Object newNttSn = commonSchService.selectObject("sch_na_ntt.selectSeqNttSn", commonMap.getMap());
							commonMap.put("nttSn", newNttSn);
							commonMap.put("noticeUpperSn", Integer.parseInt(paramMap.get("nttSn").toString()));
							// 서버 체크
							String bbsId = "6000001";
							commonMap.put("bbsId", bbsId);
							
							// 익명여부(임시로 N)
							commonMap.put("nttAnnymtyUseAt", "N");
							
							// 꿈이온 공지사항 등록
							int nret = commonSchService.insertQuery("sch_na_ntt.insertNttInfo", commonMap.getMap());
							
							if(nret > 0) {
								nhistGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
								commonMap.put("histGroupSeq", nhistGroupSeq);
								
								// 꿈이온 공지사항 등록 이력 등록
								commonMap.put("histTy", "I");
								commonMap.put("insertType", "ntt");
								commonMap.put("histUserId", "" + userInfo.get("mberId"));
								commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
								commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
								commonMap.put("bbsId", bbsId);
								
								commonService.insertQuery("sch_fr_system.insertNttHistInfo", commonMap.getMap());
							}
						}
					}
				}
				
				// 파일업로드
				MultipartRequest multipartReq = (MultipartRequest) request;
				// paramMap.put("fileSavePath", sysID + "/na/" +"bbs_"
				// +paramMap.get("bbsId")+"/"+"ntt_"+paramMap.get("nttSn"));
				paramMap.put("fileSavePath",
						"bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/"
								+ sysInfo.get("sysId") + "/ntt/" + paramMap.get("bbsId") + "/" + "ntt_"
								+ paramMap.get("nttSn"));
				List fileList = null;

				if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")
						|| bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
					// 게시판 동영상 : 동영상파일, 대표이미지 업로드
					List vodList = commonFileService.fileUpload(request, multipartReq.getFiles("file"),
							paramMap.getMap());
					fileList = commonFileService.fileUpload(request, multipartReq.getFiles("imgFile"),
							paramMap.getMap());
					for (int vo = 0; vo < vodList.size(); vo++) {
						fileList.add(vodList.get(vo));
					}

				} else {
					// 일반, 사진, 갤러리 게시판 파일업로드
					fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
				}

				if (multipartReq.getFiles("file").size() > 0 && fileList == null) {
					// 파일업로드 에러발생시 조치
				}

				for (int idx = 0; fileList != null && idx < fileList.size(); idx++) {
					Map fileMap = (Map) fileList.get(idx);
					String newFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", null);

					String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
					
					fileMap.put("bbsId", paramMap.get("bbsId"));
					fileMap.put("nttSn", nttSn);
					fileMap.put("fileSn", newFileSn);
					fileMap.put("fileNm", fileMap.get("orignlFileNm"));
					fileMap.put("flpth", filePath);
					fileMap.put("dwldCo", "0");
					fileMap.put("dwldUrl", CommonUtil.encryptAes(newFileSn));
					fileMap.put("extsn", fileMap.get("fileExtsn"));

					if (fileMap.get("fileType").equals("img")) {
						// 썸네일 파일 경로 = /upload/sysId/na/bbsId/thumb/thumb_파일이름
						fileMap.put("thumbFilpth", "/upload_sch/" + paramMap.get("fileSavePath") + "/thumb/thumb_"
								+ fileMap.get("streFileNm"));

					} else {
						fileMap.put("thumbFilpth", "");
					}

					String fileType = "ect";
					String imgFileType = globalsProperties.getProperty("Globals.imgFileType");
					String docFileType = globalsProperties.getProperty("Globals.docFileType");
					String vodFileType = globalsProperties.getProperty("Globals.vodFileType");

					if (imgFileType != null && imgFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
						fileType = "img";

					} else if (docFileType != null && docFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
						fileType = "doc";

					} else if (vodFileType != null && vodFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
						fileType = "vod";
					}
					fileMap.put("fileTy", fileType);
					fileMap.put("fileType", fileType);
					
					if(tempAt.equals("Y")) {
						// 임시 게시물 파일 등록
						commonService.insertQuery("sch_na_ntt.insertTempNttFile", fileMap);
					}
					else {
						// 게시물 파일 등록
						int ret = commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap);

						// 게시물 파일 이력 등록
						fileMap.put("histTy", "I");
						fileMap.put("histUserId", "" + userInfo.get("mberId"));
						fileMap.put("histUserNm", "" + userInfo.get("mberNm"));
						fileMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
						fileMap.put("insertType", "file");
						fileMap.put("histGroupSeq", histGroupSeq);
						int hret = commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap);
						
						// 정상 등록 시
						if(ret > 0 && hret > 0) {
							// 학교 공지사항 등록 시 꿈이온 공지사항 첨부파일 등록 로직
							String aditCol13 = AddonUtil.nvlEmpty(String.valueOf(paramMap.get("aditCol13")));	// 꿈이온 등록 여부
							if(aditCol13.equals("Y")) {
								// 새로운 게시물을 담을 map 생성
					            Map fileMap2 = new HashMap();
					            // 기존 게시물 정보 다 가져오기
					            fileMap2.putAll(fileMap);
					            // nttSn 새로 담기
					            fileMap2.put("nttSn", commonMap.get("nttSn"));
								// 서버 체크
								String bbsId = "6000001";
								// bbsId 새로 담기
								fileMap2.put("bbsId", bbsId);

								// fileSn 새로 담기
								String nFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", null);
								fileMap2.put("fileSn", nFileSn);
								fileMap2.put("dwldUrl", CommonUtil.encryptAes(nFileSn));
								
								// 꿈이온 공지사항 첨부파일 등록
								int nret = commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap2);

								if(nret > 0) {
									// 꿈이온 공지사항 첨부파일 이력 등록
									fileMap2.put("histTy", "I");
									fileMap2.put("histUserId", "" + userInfo.get("mberId"));
									fileMap2.put("histUserNm", "" + userInfo.get("mberNm"));
									fileMap2.put("histUserIp", CommonUtil.getPublicIpByUser(request));
									fileMap2.put("insertType", "file");
									fileMap2.put("histGroupSeq", nhistGroupSeq);
									fileMap2.put("bbsId", bbsId);
									
									commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap2);
								}
								
							}
						}
						
					}
				}
				
				//SMS사용시 관리자에게 전송
				if(bbsInfo != null) {
					String smsUseAt = Objects.toString(bbsInfo.get("smsUseAt"),"");
					if(smsUseAt.equals("Y")) {
						String title = Objects.toString(bbsInfo.get("menuCours"),"");
						if(title.equals("")) {
							title = Objects.toString(bbsInfo.get("bbsSj"),"");
						}
						String upperNttSn = Objects.toString(paramMap.get("upperNttSn"),"");
						String smsTxt = Objects.toString(bbsInfo.get("smsTxt"), "");
						String callFrom = Objects.toString(bbsInfo.get("callFrom"), "");	// 발신자 번호
						String callTo = "";		// 수신자 번호
						
						if(Objects.toString(bbsInfo.get("replyAt"),"").equals("Y") && !upperNttSn.equals("0")) {
							smsTxt = Objects.toString(bbsInfo.get("smsTxt"), "");
							
							// 답글 작성시 답글의 부모글에게 전송
							Map tmpMap = new HashMap<>();
							tmpMap.put("nttSn", upperNttSn);
							Map upperNttInfo = commonSchService.selectMap("sch_na_ntt.selectSmsInfo", tmpMap);
							if(upperNttInfo != null && Objects.toString(upperNttInfo.get("smsAt"),"").equals("Y") && !Objects.toString(upperNttInfo.get("smsSendTel"),"").equals("")) {
								if(smsTxt.equals("")) {
									smsTxt = "[" + title + "]" + "답글이 등록되었습니다.";
								}
								// SMS 전화번호 복호화
								String upperSmsSendTel = Objects.toString(upperNttInfo.get("smsSendTel"),"");
								if(!upperSmsSendTel.equals("")) {
									upperSmsSendTel = CommonPcrypto.decrypt(upperSmsSendTel);
									callTo = upperSmsSendTel;
									callTo = callTo.replaceAll("-", "");
								}
							}
							
							if(!callFrom.equals("") && !callTo.equals("")) {
								paramMap.put("call_from", callFrom);
								paramMap.put("sms_txt", smsTxt);
								paramMap.put("msg_type", "4");
								paramMap.put("sendMsgType", "SMS");
								paramMap.put("sendMberid", sysID + "_" + paramMap.get("bbsId"));
								
								paramMap.put("call_to", callTo);
								
								if (checkValidation(paramMap)) {
									if (paramMap.get("sms_txt").toString().getBytes().length > 90) {
										paramMap.put("msg_type", "6");
										paramMap.put("sendMsgType", "LMS");
									}
									SmsSchService.nuri2SendSmsMMS(paramMap.getMap());
								}
							}
							
						}else{
							// 일반글등록시 게시판 관리에 등록된 수신 번호로 전송
							smsTxt = "[" + title + "]" + "게시물이 등록되었습니다.";
							
							callTo = Objects.toString(bbsInfo.get("callTo"), ""); // 수신자 번호
							callTo = CommonPcrypto.decrypt(callTo);
							callTo = callTo.replaceAll("-", "");
							
							if(!callFrom.equals("") && !callTo.equals("")) {
								paramMap.put("sysId", sysID);
								paramMap.put("call_from", callFrom);
								paramMap.put("sms_txt", smsTxt);
								paramMap.put("msg_type", "4");
								paramMap.put("sendMsgType", "SMS");
								paramMap.put("sendMberid", sysID + "_" + paramMap.get("bbsId"));
								
								paramMap.put("call_to", callTo);
								
								if (checkValidation(paramMap)) {
									if (paramMap.get("sms_txt").toString().getBytes().length > 90) {
										paramMap.put("msg_type", "6");
										paramMap.put("sendMsgType", "LMS");
									}
									SmsSchService.nuri2SendSmsMMS(paramMap.getMap());
								}
							}
						}
						
					}
				}
				
				if(!tempAt.equals("Y") && "Y".equals(paramMap.get("tempUseAt"))) {
					// 등록 시 임시 게시글 파일 정보 옮기기
					List<Map> tempFileList = commonService.selectList("sch_na_ntt.selectTempNttFileList", paramMap.getMap());
					
					if(tempFileList.size() > 0) {
						commonService.deleteQuery("sch_na_ntt.deleteTempNttFileList", paramMap.getMap());
						
						for(int i = 0; i < tempFileList.size(); i++) {
							Map fileMap = tempFileList.get(i);
							
							// 게시물 파일 등록
							commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap);

							// 게시물 파일 이력 등록
							fileMap.put("histTy", "I");
							fileMap.put("histUserId", "" + userInfo.get("mberId"));
							fileMap.put("histUserNm", "" + userInfo.get("mberNm"));
							fileMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
							fileMap.put("insertType", "file");
							fileMap.put("histGroupSeq", histGroupSeq);
							commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap);
						}
					}
				}
				
				retMap.put("resultAt", "Y");
			}
			retMap.put("bbsId", paramMap.get("bbsId") != null ? paramMap.get("bbsId").toString() : "");

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[insertNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			
			if(out != null) {
				out.print(json);
				out.flush();
				out.close();
			}
		}

	}
	
	public String updateNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		String returnPage = ""; // 리턴 페이지 설정
		String bbsPage = "";// 게시판 페이지 설정

		try {

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("nttSn")) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}

			// 게시물 정보
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
			if (nttInfo == null || nttInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시물이 존재하지않습니다.");
			}

			model.addAttribute("RQnttInfo", nttInfo);
			String bbsId = nttInfo.get("bbsId").toString();
			paramMap.put("bbsId", bbsId);

			// 공지기간 설정
			String noticeSYear = "" + ((Calendar.getInstance()).get(Calendar.YEAR) + 3) + "/12/31";

			// 공지 시작일
			if (AddonUtil.nvlEmpty(nttInfo.get("noticeBeginDt") + "").equals("")) {
				model.addAttribute("RQnoticeSDt", ("" + nttInfo.get("regDt")).substring(0, 10).replaceAll("-", "/"));
			} else {
				model.addAttribute("RQnoticeSDt",
						("" + nttInfo.get("noticeBeginDt")).substring(0, 10).replaceAll("-", "/"));
			}
			// 공지 종료일
			if (AddonUtil.nvlEmpty(nttInfo.get("noticeEndDt") + "").equals("")) {
				model.addAttribute("RQnoticeEDt", noticeSYear);
			} else {
				model.addAttribute("RQnoticeEDt",
						("" + nttInfo.get("noticeEndDt")).substring(0, 10).replaceAll("-", "/"));
			}
			// 공지기간 설정

			// 게시판 정보
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				return CommonUtil.alertException(response, "게시판이 존재하지않습니다.");
			}

			// 학급홈페이지 게시판 : 메뉴접근 권한 체크 x
			if (!bbsInfo.get("bbsPrpos").equals("CLUBHMPG") && !bbsInfo.get("bbsPrpos").equals("CLASHMPG")
					&& !bbsId.equals("3000350")) {
				if (!commonMenuAccess.menuAccessCheck(request, paramMap, sysID, accessMenuTy)) {
					return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
				}
			}

			// 게시판 타입 조회
			String bbsTy = (String) bbsInfo.get("bbsTy");

			// 게시판 타입 별 관리자의 파일 용량 리스트 조회
			if (bbsTy != null) {
				paramMap.put("bbsTy", bbsInfo.get("bbsTy"));
				Map fileSizeInfo = commonService.selectMap("sch_na_ntt.selectFileSizeInfo", paramMap.getMap());
				model.addAttribute("fileSizeInfo", fileSizeInfo);
			}

			// 동영상 게시판 일 경우
			if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")) {
				bbsPage = "nttVodUpdate.jsp";
			} else if (bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
				bbsPage = "nttPicVodUpdate.jsp";
			} else {
				bbsPage = "nttUpdate.jsp";
			}
			model.addAttribute("content", "nfu/sch/co/na/" + bbsPage);

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			if (bbsInfo.get("bbsPrpos").equals("CLASHMPG") || bbsInfo.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}

			// 게시판 용도 조회 (권한체크, 리턴페이지 설정 목적 )
			String bbsPrpos = bbsInfo.get("bbsPrpos").toString();
			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					if (AddonUtil.nvlEmpty((String) bbsInfo.get("noticeSe")).equals("D")) {
						returnPage = "nfu/sch/co/cv/cvHmpgNttArimModifiy";
					} else {
						// 리턴페이지 설정
						returnPage = "nfu/sch/co/cv/tmplat/" + clasTmplatId + "/subLayout";
					}
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {

				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
					// 리턴페이지 설정
					returnPage = "nfu/sch/co/cb/tmplat/" + clubTmplatId + "/subLayout";
				} else {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", bbsInfo.get("bbsId"));

			} else { // 일반 홈페이지 게시판인 경우

				// 게시판 추가항목 조회
				paramMap.put("useAt", "Y");
				List bbsAdit = commonService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
				model.addAttribute("RQbbsAdit", bbsAdit);

				// 리턴 페이지 설정
				returnPage = CommonUtil.getSubLayoutPathBySysID(request, sysID);
			}

			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
			// 수정권한
			if (userInfo != null) {

				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "updtAuthor", bbsPrpos, request)) {
					if (!userInfo.get("mberId").equals(nttInfo.get("regId"))) {
						model.addAttribute("manageYn", "N");
						return CommonUtil.alertException(response, bbsAuth.get("readngMssage") + "");
					}
				} else {
					model.addAttribute("manageYn", "Y");
				}
			} else {
				return CommonUtil.alertException(response, bbsAuth.get("readngMssage") + "");
			}
			model.addAttribute("RQbbsId", bbsId);

			// 게시판 정보 조회
			model.addAttribute("RQbbsInfo", bbsInfo);

			// 게시판 추가항목 조회
			paramMap.put("useAt", "Y");
			List bbsAdit = commonService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
			model.addAttribute("RQbbsAdit", bbsAditUpsate(bbsAdit, nttInfo));

			// 공지가능여부 권한체크
			/*
			 * if ( CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo,
			 * bbsPrpos) && bbsInfo.get("noticeAt").equals("Y")) {
			 * model.addAttribute("noticeAt", "Y"); } else {
			 * model.addAttribute("noticeAt", "N"); }
			 */
			if (bbsInfo.get("noticeAt").equals("Y")) {
				model.addAttribute("noticeAt", "Y");
			} else if (CommonAuth.hasSuperAuth(userInfo) && (bbsInfo.get("bbsId").toString().equals("3000410")
					|| bbsInfo.get("bbsId").toString().equals("5076590")
					|| bbsInfo.get("bbsId").toString().equals("5035641"))) {
				model.addAttribute("noticeAt", "Y");
			} else {
				model.addAttribute("noticeAt", "N");
			}

			// 파일리스트 조회
			List<Map> nttFileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
			model.addAttribute("RQnttFileList", nttFileList);

			// 현재 들어간 파일의 사이즈
			int sumFileSize = 0;
			for (int i = 0; i < nttFileList.size(); i++) {
				sumFileSize = sumFileSize + Integer.parseInt(nttFileList.get(i).get("fileSize").toString());
			}
			model.addAttribute("sumFileSize", sumFileSize);

			if (bbsInfo.get("bbsId").toString().equals("3000350")) {

				List insttList = commonService.selectList("sch_sm_sys.selectInsttList", paramMap.getMap());
				model.addAttribute("insttList", insttList);

				String noticeApplcArea = nttInfo.get("noticeApplcArea") + "";
				String[] noticeApplcAreaList = null;
				if (!AddonUtil.nvlEmpty(noticeApplcArea).equals("")) {
					if (noticeApplcArea.contains(",")) {
						noticeApplcAreaList = noticeApplcArea.split(",");
					} else {
						noticeApplcAreaList = new String[1];
						noticeApplcAreaList[0] = noticeApplcArea;
					}
					model.addAttribute("noticeApplcAreaYCount", noticeApplcAreaList.length);

				}
				String[] srchNttAddSysIdList = null;
				Map srchMap = new HashMap<>();
				String srchNttAddSysId = AddonUtil.nvlEmpty(""+nttInfo.get("aditCol9"));
				if(!srchNttAddSysId.equals("")){
					if (srchNttAddSysId.contains(",")) {
						srchNttAddSysIdList = srchNttAddSysId.split(",");
					} else {
						srchNttAddSysIdList = new String[1];
						srchNttAddSysIdList[0] = srchNttAddSysId;
					}
					srchMap.put("srchNttAddSysIdList",srchNttAddSysIdList);
					List addList = commonService.selectList("sch_sm_sys.selectInsttSmList", srchMap);
					model.addAttribute("addList", addList);
				}
				
				srchNttAddSysIdList = null;
				String srchNttDelSysId = AddonUtil.nvlEmpty(""+nttInfo.get("aditCol10"));
				if(!srchNttDelSysId.equals("")){
					if (srchNttDelSysId.contains(",")) {
						srchNttAddSysIdList = srchNttDelSysId.split(",");
					} else {
						srchNttAddSysIdList = new String[1];
						srchNttAddSysIdList[0] = srchNttDelSysId;
					}
					srchMap.put("srchNttAddSysIdList",srchNttAddSysIdList);
					List delList = commonService.selectList("sch_sm_sys.selectInsttSmList", srchMap);
					model.addAttribute("delList", delList);;
				}
				
				
				List fondList = commonService.selectList("sch_sm_sys.selectFondList", paramMap.getMap());
				if (fondList != null && fondList.size() > 0) {
					Map fondInfo = new HashMap<>();
					String fondInfoAll = "";
					for (int i = 0; fondList.size() > i; i++) {
						fondInfo = (Map) fondList.get(i);
						if (i == 0) {
							fondInfoAll = fondInfo.get("fond") + "";
						} else {
							fondInfoAll += "," + fondInfo.get("fond");
						}
					}
					model.addAttribute("noticeSysFondAll", fondInfoAll);
					model.addAttribute("fondList", fondList);
				}
			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateNttPage] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[updateNttPage] " + e.getClass().getName() + " : " + e.getMessage());
		}

		// 시스템 정보조회
		Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
		// 파일저장소경로
		// String fileSavePath = sysInfo.get("sysId") + "/ntt/" +
		// paramMap.get("bbsId").toString();
		// bbs/files/연도/그룹코드(유,초,중,고,특수,기타)/시스템아이디/na/bbs_게시판아이디/ntt_게시물시퀀스
		String fileSavePath = "bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/"
				+ sysInfo.get("sysId") + "/ntt/" + paramMap.get("bbsId").toString();
		model.addAttribute("fileSavePath", fileSavePath);

		return returnPage;
	}
	
	public void updateNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		
		// 공지사항 꿈이온 등록 전용 map
        CommonMap commonMap = new CommonMap();
        
		try {
			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn")) {
				retMap.put("resultAt", "E");
			}

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "E");
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			if (paramMap.get("bbsPrpos").equals("CLASHMPG") || paramMap.get("bbsPrpos").equals("CLUBHMPG")) {
				// 총관리자 이상시 해당 정보 수정
				if (userInfo == null && SSmberInfo_apple != null) {
					if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
						userInfo = SSmberInfo_apple;
					}
				}
			}
			

			//easycerti uprivacy safer 개인정보필터링 체크
			/*Map privacyMap = CommonUprivacySafer.PrivacyCheck(request, response, paramMap, sysID, userInfo);
			if(privacyMap != null && Objects.toString(privacyMap.get("resultPriv"),"").equals("Y")) {
				retMap.put("resultAt", "UP");
				retMap.put("resultMsg", privacyMap.get("resultString").toString());
				response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); // 500 강제 설정
				
				return;
			}*/

			// 게시판 용도 조회 ( 게시판 권한 체크 목적 )
			String bbsPrpos = paramMap.get("bbsPrpos").toString();

			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clasLimit");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", paramMap.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {

				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clubLimit");
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", paramMap.get("bbsId"));
			}

			// 수정 권한
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			if (nttInfo == null || userInfo == null || bbsAuth == null || bbsPrpos == null
					|| (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "updtAuthor", bbsPrpos, request)
							&& nttInfo.get("regId") != null && !nttInfo.get("regId").equals(userInfo.get("mberId")))) {

				retMap.put("resultAt", "X");

			} else {

				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
				String nhistGroupSeq = "";

				// 게시물 이력 등록
				paramMap.put("histTy", "U");
				paramMap.put("insertType", "ntt");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("bbsId", request.getParameter("bbsId"));
				paramMap.put("histGroupSeq", histGroupSeq);

				// 게시판 타입 체크
				String bbsTy = paramMap.get("bbsTy").toString();

				// 민원 사용여부 체크
				String cvplAt = paramMap.get("cvplAt").toString();

				// 민원 게시판 체크
				if (cvplAt.equals("Y")) {

					// 민원게시판 && 공지기능 사용여부 체크
					if (paramMap.get("noticeAt") != null) {
						String noticeAt = paramMap.get("noticeAt").toString();

						// 공지설정 시, 비밀글 사용 'N'
						if (noticeAt.equals("Y")) {
							paramMap.put("secretAt", "N");
						} else {
							paramMap.put("secretAt", "Y");
						}

					}

				}

				if (AddonUtil.nvlEmpty(retMap.get("resultAt")).equals("N")) {

					// 필수값 설정
					if (paramMap.get("clsdrAt") == null || paramMap.get("clsdrAt").toString().equals("")) {
						paramMap.put("clsdrAt", "N");
					}

					// VOD 파일처리
					if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")
							|| bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {
						paramMap.put("aditCol1", paramMap.get("thumbnail_url"));
						paramMap.put("aditCol2", paramMap.get("vod_url"));
					}
					// 게시물 이력 등록
					commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

					if ("3000350".equals(paramMap.get("bbsId") + "")) {
						// 공지사항 적용 학교 등록정보
						if (paramMap.getArrToStr("noticeTrgetSe") != null) {
							String noticeTrgetSe = paramMap.getArrToStr("noticeTrgetSe");
							String noticeTrgetSeArr[] = noticeTrgetSe.split(",");
							if (noticeTrgetSe.indexOf("all") > -1) {
								paramMap.put("noticeTrgetSe", "all");
							} else {
								// 체크한 기관 리스트 조회
								String noticeTrgetSeList = "";
								for (int i = 0; i < noticeTrgetSeArr.length; i++) {
									if (i == 0) {
										noticeTrgetSeList = noticeTrgetSeList + noticeTrgetSeArr[i];
									} else {
										noticeTrgetSeList = noticeTrgetSeList + "," + noticeTrgetSeArr[i];
									}
								}
								paramMap.put("noticeTrgetSe", noticeTrgetSeList);
							}
						}

						if(paramMap.getArrToStr("addInstt") != null){
							String addInstt = paramMap.getArrToStr("addInstt");
							String addInsttSeArr[] = addInstt.split(",");
							String addInsttSeList = "";
							for (int i = 0; i < addInsttSeArr.length; i++) {
								if (i == 0) {
									addInsttSeList = addInsttSeList + addInsttSeArr[i];
								} else {
									addInsttSeList = addInsttSeList + "," + addInsttSeArr[i];
								}
							}
							paramMap.put("aditCol9", addInsttSeList);
						}
						if(paramMap.getArrToStr("delInstt") != null){
							String delInstt = paramMap.getArrToStr("delInstt");
							String delInsttSeArr[] = delInstt.split(",");
							String delInsttSeList = "";
							for (int i = 0; i < delInsttSeArr.length; i++) {
								if (i == 0) {
									delInsttSeList = delInsttSeList + delInsttSeArr[i];
								} else {
									delInsttSeList = delInsttSeList + "," + delInsttSeArr[i];
								}
							}
							paramMap.put("aditCol10", delInsttSeList);
						}
						
						if (paramMap.getArrToStr("noticeSysFond") != null
								&& paramMap.getArrToStr("noticeSysFond").indexOf(",") > 0) {
							paramMap.put("noticeSysFond", paramMap.getArrToStr("noticeSysFond"));
						}

					}
					// 게시물수정
					int ret = commonService.updateQuery("sch_na_ntt.updateNttInfo", paramMap.getMap());
					
					// 정상 작동 시
					if(ret > 0) {
						// 학교 공지사항 수정 시 꿈이온 공지사항 수정 로직
						String aditCol13 = AddonUtil.nvlEmpty(String.valueOf(paramMap.get("aditCol13")));	// 꿈이온 등록 여부
						if(aditCol13.equals("Y")) {
				            // 기존 게시물 정보 다 가져오기
				            commonMap.putAll(paramMap.getMap());
							// 꿈이온 게시물 sn 조회
				            Map nttNoticeInfo = commonService.selectMap("sch_na_ntt.selectNttNoticeInfo", commonMap.getMap());
				            if(nttNoticeInfo != null) {
				            	commonMap.put("updateAt", "Y"); // 수정 여부
				            	
					            Object newNttSn = nttNoticeInfo.get("nttSn");
								commonMap.put("nttSn", newNttSn);
								commonMap.put("noticeUpperSn", Integer.parseInt(paramMap.get("nttSn").toString()));
								// 서버 체크
								String bbsId = "6000001";
								commonMap.put("bbsId", bbsId);
								
								// 꿈이온 공지사항 수정
								int nret = commonSchService.updateQuery("sch_na_ntt.updateNttInfo", commonMap.getMap());
								
								if(nret > 0) {
									nhistGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
									commonMap.put("histGroupSeq", nhistGroupSeq);
									
									// 꿈이온 공지사항 수정 이력 등록
									commonMap.put("histTy", "U");
									commonMap.put("insertType", "ntt");
									commonMap.put("histUserId", "" + userInfo.get("mberId"));
									commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
									commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
									commonMap.put("bbsId", bbsId);
									
									commonService.insertQuery("sch_fr_system.insertNttHistInfo", commonMap.getMap());
								}
				            } else {
				            	commonMap.put("updateAt", "N");
				            }
						}
					}
					
					// 파일업로드
					MultipartRequest multipartReq = (MultipartRequest) request;
					// paramMap.put("fileSavePath", sysID + "/na/" +"bbs_"
					// +paramMap.get("bbsId")+"/"+"ntt_"+paramMap.get("nttSn"));
					
					String insttGrad = sysInfo.get("insttGrad") != null ? sysInfo.get("insttGrad").toString() : "";
					String sysId     = sysInfo.get("sysId") != null ? sysInfo.get("sysId").toString() : "";
					String bbsId     = paramMap.get("bbsId") != null ? paramMap.get("bbsId").toString() : "";
					String nttSn     = paramMap.get("nttSn") != null ? paramMap.get("nttSn").toString() : "";

					String pathStr = "bbs/files/" + CommonUtil.getYear() + "/" + insttGrad + "/"
					                + sysId + "/ntt/" + bbsId + "/ntt_" + nttSn;

					paramMap.put("fileSavePath", pathStr);
					
					List fileList = null;

					if (bbsTy.equals("VOD") || bbsTy.equals("SUBJECTMOVIE") || bbsTy.equals("VODALBUM")
							|| bbsTy.equals("PICVOD") || bbsTy.equals("GALVOD")) {

						// 게시판 동영상 : 동영상파일, 대표이미지 업로드
						paramMap.put("fileType", "vod");
						List vodList = commonFileService.fileUpload(request, multipartReq.getFiles("file"),
								paramMap.getMap());
						paramMap.put("fileType", "img");
						fileList = commonFileService.fileUpload(request, multipartReq.getFiles("imgFile"),
								paramMap.getMap());

						if (vodList.size() > 0) {
							for (int vo = 0; vo < vodList.size(); vo++) {
								fileList.add(vodList.get(vo));
							}
						}

					} else {
						// 일반, 사진, 갤러리 게시판 파일업로드
						fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"),
								paramMap.getMap());
					}

					if (multipartReq.getFiles("file").size() > 0 && fileList == null) {
						// 파일업로드 에러발생시 조치
					}

					for (int idx = 0; fileList != null && idx < fileList.size(); idx++) {
						Map fileMap = (Map) fileList.get(idx);
						String newFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn",
								paramMap.getMap());
						Object fileStreCours = fileMap.get("fileStreCours");
						String filePath = "";

						if (fileStreCours != null) {
							filePath = fileStreCours.toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						}

						String currNttSn = "0";
						if (nttInfo != null) {
							currNttSn = nttInfo.get("nttSn").toString();
						}

						fileMap.put("bbsId", paramMap.get("bbsId"));
						fileMap.put("nttSn", currNttSn);
						fileMap.put("fileSn", newFileSn);
						fileMap.put("fileNm", fileMap.get("orignlFileNm"));
						fileMap.put("flpth", filePath);
						fileMap.put("dwldCo", "0");
						fileMap.put("dwldUrl", CommonUtil.encryptAes(newFileSn));
						fileMap.put("extsn", fileMap.get("fileExtsn"));

						if (fileMap.get("fileType").equals("img")) {
							// 썸네일 파일 경로 =
							// /upload/sysId/na/bbsId/thumb/thumb_파일이름
							fileMap.put("thumbFilpth", "/upload_sch/" + paramMap.get("fileSavePath") + "/thumb/thumb_"
									+ fileMap.get("streFileNm"));

						} else {
							fileMap.put("thumbFilpth", "");
						}

						String fileType = "ect";
						String imgFileType = globalsProperties.getProperty("Globals.imgFileType");
						String docFileType = globalsProperties.getProperty("Globals.docFileType");
						String vodFileType = globalsProperties.getProperty("Globals.vodFileType");

						if (imgFileType != null && imgFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
							fileType = "img";

						} else if (docFileType != null
								&& docFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
							fileType = "doc";

						} else if (vodFileType != null
								&& vodFileType.indexOf("|" + fileMap.get("fileExtsn") + "|") > -1) {
							fileType = "vod";
						}

						fileMap.put("fileTy", fileType);
						fileMap.put("fileType", fileType);

						// 게시물 등록
						int fret = commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap);

						// 게시물 파일 이력 등록
						fileMap.put("histTy", "I");
						fileMap.put("histUserId", "" + userInfo.get("mberId"));
						fileMap.put("histUserNm", "" + userInfo.get("mberNm"));
						fileMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
						fileMap.put("insertType", "file");
						fileMap.put("histGroupSeq", histGroupSeq);
						int hfret = commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap);
						
						// 정상 등록 시
						if(fret > 0 && hfret > 0) {
							// 학교 공지사항 수정 시 꿈이온 공지사항 첨부파일 등록 로직
							String aditCol13 = AddonUtil.nvlEmpty(String.valueOf(paramMap.get("aditCol13")));	// 꿈이온 등록 여부
							if(aditCol13.equals("Y") && commonMap.get("updateAt").equals("Y")) {
								// 새로운 게시물을 담을 map 생성
					            Map fileMap2 = new HashMap();
					            // 기존 게시물 정보 다 가져오기
					            fileMap2.putAll(fileMap);
					            // nttSn 새로 담기
					            fileMap2.put("nttSn", commonMap.get("nttSn"));
					            
								// 서버 체크
								String bbsIdChk = "6000001";
								// bbsId 새로 담기
								fileMap2.put("bbsId", bbsIdChk);
								
								// fileSn 새로 담기
								String nFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", null);
								fileMap2.put("fileSn", nFileSn);
								fileMap2.put("dwldUrl", CommonUtil.encryptAes(nFileSn));
								
								// 꿈이온 공지사항 파일 등록
								int nret = commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap2);

								if(nret > 0) {
									// 꿈이온 공지사항 첨부파일 등록 이력 등록
									fileMap2.put("histTy", "I");
									fileMap2.put("histUserId", "" + userInfo.get("mberId"));
									fileMap2.put("histUserNm", "" + userInfo.get("mberNm"));
									fileMap2.put("histUserIp", CommonUtil.getPublicIpByUser(request));
									fileMap2.put("insertType", "file");
									fileMap2.put("histGroupSeq", nhistGroupSeq);
									fileMap2.put("bbsId", bbsIdChk);
									
									commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap2);
								}
								
							}
						}
					}

					retMap.put("resultAt", "Y");
				}
				retMap.put("bbsId", "" + paramMap.get("bbsId"));
			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[updateNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}

	}
	
	public void bndeUpdateNtt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		//String bbsId = "";
		//String menuId = "";
		try {
			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn") || !paramMap.containsKey("menuId")) {
				retMap.put("resultAt", "E");
			}

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			//bbsId = (String) paramMap.get("bbsId");
			//menuId = (String) paramMap.get("menuId");

			if (sysInfo == null) {
				retMap.put("resultAt", "E");
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 게시판 용도 조회 ( 게시판 권한 체크 목적 )
			String bbsPrpos = paramMap.get("bbsPrpos").toString();
			String nttSn = paramMap.getArrToStr("nttSn");
			String regNm = "";
			String regDt = "";
			String trnsferUpdtDt = "";
			String nttHour = "";
			String nttMinute = "";

			String nttRdcnt = "";
			Map updatMap = new HashMap();

			// 수정 권한
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 관리권한
			if (userInfo != null && bbsAuth != null && bbsPrpos != null && CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {

				// 필수값 설정
				if (paramMap.get("clsdrAt") == null || paramMap.get("clsdrAt").toString().equals("")) {
					paramMap.put("clsdrAt", "N");
				}

				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);

				// 게시물 이력 등록
				paramMap.put("histTy", "U");
				paramMap.put("insertType", "ntt");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("bbsId", request.getParameter("bbsId"));
				paramMap.put("histGroupSeq", histGroupSeq);

				if (nttSn != null) {

					String nttSnArr[] = nttSn.split(",");

					if (nttSnArr.length > 0) {
						for (int i = 0; i < nttSnArr.length; i++) {
							regNm = AddonUtil.nvlEmpty(paramMap.get("regNm_" + nttSnArr[i]) + "");
							regDt = AddonUtil.nvlEmpty(paramMap.get("regDt_" + nttSnArr[i]) + "");
							nttHour = AddonUtil.nvlEmpty(paramMap.get("nttHour_" + nttSnArr[i]) + "");
							nttMinute = AddonUtil.nvlEmpty(paramMap.get("nttMinute_" + nttSnArr[i]) + "");
							nttRdcnt = AddonUtil.nvlEmpty(paramMap.get("nttRdcnt_" + nttSnArr[i]) + "");
							if (regDt.equals("")) {
								trnsferUpdtDt = AddonUtil.nvlEmpty(paramMap.get("trnsferUpdtDt_" + nttSnArr[i]) + "");
								trnsferUpdtDt = trnsferUpdtDt + " " + nttHour + ":" + nttMinute;
								updatMap.put("trnsferUpdtDt", trnsferUpdtDt);
							} else {
								regDt = regDt + " " + nttHour + ":" + nttMinute;
								updatMap.put("regDt", regDt);
							}

							updatMap.put("nttSn", nttSnArr[i]);
							updatMap.put("regNm", regNm);
							updatMap.put("nttRdcnt", nttRdcnt);
							paramMap.put("nttSn", nttSnArr[i]);
							// 게시물 이력 등록
							commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

							// 게시물수정
							commonService.updateQuery("sch_na_ntt.updateNttbnde", updatMap);
							updatMap = new HashMap();
						}
					}
					retMap.put("resultAt", "Y");
				}
			}
			retMap.put("bbsId", "" + paramMap.get("bbsId"));
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[bndeUpdateNtt] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[bndeUpdateNtt] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}
	}
	
	public void updateNttConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		int ret = 0;
		PrintWriter out = null;
		//HashMap<String, String> retMap = new HashMap<String, String>();
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			// 게시판 권한 조회
			if (paramMap.get("bbsId") == null) {
				ret = 0;

			} else {
				// 글열람 권한
				Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
				// 승인게시판 관리 체크
				NANttController.confmBbsChk(userInfo, (String) paramMap.get("confmUseAt"), sysID, bbsAuth, paramMap.getMap());
				if (paramMap.get("manageAt") == null) {
					ret = 0;
				} else {
					String manageAt = (String) paramMap.get("manageAt");
					if (manageAt.equals("N")) {
						ret = 0;

					} else {

						// 게시물 승인 처리
						paramMap.put("confmMberId", "" + userInfo.get("mberId"));
						paramMap.put("confmMberNm", "" + userInfo.get("mberNm"));
						ret += commonService.updateQuery("sch_na_ntt.updateNttConfmAt", paramMap.getMap());

						// 게시물 이력 등록
						String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq",
								null);
						paramMap.put("histGroupSeq", histGroupSeq);
						paramMap.put("histTy", "U");
						paramMap.put("insertType", "ntt");
						paramMap.put("histUserId", "" + userInfo.get("mberId"));
						paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
						paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
						paramMap.put("histGroupSeq", histGroupSeq);
						paramMap.put("bbsId", request.getParameter("bbsId"));
						ret += commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

					}
				}
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateNttConfmAt");
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(ret);
			out.print(json);
			if (out != null) {
				out.flush();
				out.close();
			}
		}

	}
	
	public void deleteNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		
		// 공지사항 꿈이온 등록 전용 map
        CommonMap commonMap = new CommonMap();

		try {

			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn")) {
				retMap.put("resultAt", "E");
			}

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "E");
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 게시판 용도 조회 ( 게시판 권한 체크 목적 )
			String bbsPrpos = paramMap.get("bbsPrpos").toString();
			if (bbsPrpos.equals("CLASHMPG")) { // 학급홈페이지 게시판인 경우

				// 학급홈페이지 기본정보 검증
				Map chBbsInfo = getChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 학급홈페이지 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clasTmplatId = checkClasTmplatId(chBbsInfo);
					// 학급홈페이지 게시판 정보 전달
					model.addAttribute("cvMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 학급홈페이지 기본검증 및 아이디획득
				String clasHmpgId = NANttController.getClasHmpgId("" + request.getParameter("clasHmpgId"), paramMap);
				if (clasHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clasLimit");
				}

				// 학급홈페이지 기본정보 조회 및 셋팅
				settingClasHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 학급홈페이지 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", paramMap.get("bbsId"));

			} else if (bbsPrpos.equals("CLUBHMPG")) {
				// 동아리 기본정보 검증
				Map chBbsInfo = selectCbChBbsInfo(paramMap);
				if (chBbsInfo != null) {
					// 동아리 템플릿 아이디 설정 ( 권한 체크 목적 )
					//String clubTmplatId = checkClubTmplatId(chBbsInfo);
					// 동아리 게시판 정보 전달
					model.addAttribute("cbMap", chBbsInfo);
					request.setAttribute("menuTitle", chBbsInfo.get("bbsSj"));
				}

				// 동아리 기본검증 및 아이디획득
				String clubHmpgId = NANttController.getClubHmpgId("" + request.getParameter("clubHmpgId"), paramMap);
				if (clubHmpgId.equals("")) {
					retMap.put("resultAt", "N");
					Integer.parseInt("clubLimit");
				}

				// 동아리 기본정보 조회 및 셋팅
				settingClubHmpgInfo(request, model, paramMap, chBbsInfo, sysID);
				// 동아리 게시판 리스트 조회
				List bbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", paramMap.getMap());
				model.addAttribute("chBbsList", bbsList);
				request.setAttribute("sch_bbsId", paramMap.get("bbsId"));
			}

			// 삭제 권한
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
			if (nttInfo == null || userInfo == null || bbsAuth == null || bbsPrpos == null
					|| (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "deleteAuthor", bbsPrpos, request)
							&& !nttInfo.get("regId").equals(userInfo.get("mberId")))) {
				retMap.put("resultAt", "X");

			} else {

				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
				String nhistGroupSeq = "";

				// 게시물 이력 등록
				paramMap.put("histTy", "D");
				paramMap.put("insertType", "ntt");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("histGroupSeq", histGroupSeq);
				paramMap.put("bbsId", CommonUtil.nvl(request.getParameter("bbsId")));
				// 게시물삭제
				int ret = commonService.updateQuery("sch_na_ntt.deleteNttInfo", paramMap.getMap());

				if (AddonUtil.nvlEmpty(retMap.get("resultAt")).equals("N")) {
					commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

					String bbsIdObj = paramMap.get("bbsId") != null ? paramMap.get("bbsId").toString() : "";
					if ("3000350".equals(bbsIdObj)) {
						commonService.deleteQuery("sch_na_ntt.deleteNttNotice", nttInfo);
					}
				}
				
				// 정상 작동 시
				if(ret > 0) {
					// 학교 공지사항 수정 시 꿈이온 공지사항 삭제 로직
					String aditCol13 = AddonUtil.nvlEmpty(String.valueOf(paramMap.get("aditCol13")));	// 꿈이온 등록 여부
					if(aditCol13.equals("Y")) {
			            // 기존 게시물 정보 다 가져오기
			            commonMap.putAll(paramMap.getMap());
						// 꿈이온 게시물 sn 조회
			            Map nttNoticeInfo = commonService.selectMap("sch_na_ntt.selectNttNoticeInfo", commonMap.getMap());
			            if(nttNoticeInfo != null) {
			            	Object newNttSn = nttNoticeInfo.get("nttSn");
							commonMap.put("nttSn", newNttSn);
							commonMap.put("noticeUpperSn", Integer.parseInt(paramMap.get("nttSn").toString()));
							// 서버 체크
							String bbsId = "";
							String mode = Globals.DEV_MODE;
							if(mode.equals("prod")) {
								bbsId = "6000001";
							} else {
								bbsId = "10000640";
							}
							commonMap.put("bbsId", bbsId);
							
							// 꿈이온 공지사항 삭제
							int nret = commonSchService.updateQuery("sch_na_ntt.deleteNttInfo", commonMap.getMap());
							
							if(nret > 0) {
								nhistGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
								
								// 꿈이온 공지사항 삭제 이력 등록
								commonMap.put("histTy", "D");
								commonMap.put("insertType", "ntt");
								commonMap.put("histUserId", "" + userInfo.get("mberId"));
								commonMap.put("histUserNm", "" + userInfo.get("mberNm"));
								commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
								commonMap.put("histGroupSeq", nhistGroupSeq);
								commonMap.put("bbsId", bbsId);
								
								commonService.insertQuery("sch_fr_system.insertNttHistInfo", commonMap.getMap());
							}
			            }
					}
				}
				
				retMap.put("resultAt", "Y");
			}
			
			retMap.put("bbsId", "" + paramMap.get("bbsId"));

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[deleteNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[deleteNttInfo] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}

	}
	
	public void deleteNttFile(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID) {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		response.setCharacterEncoding("utf-8");
		Map fileInfo = null;

		try {

			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String tempAt = Objects.toString(paramMap.get("tempAt"));
			if(tempAt.equals("Y")) {
				// 임시게시물 파일 조회
				fileInfo = commonService.selectMap("sch_na_ntt.selectTempNttFileInfo", paramMap.getMap());
			}
			else {
				// 파일 정보 획득
				fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
			}

			if (fileInfo != null) {
				// 게시물 작성자 조회
				String nttRegId = (String) commonService.selectObject("sch_na_ntt.selectNttFileRegInfo",paramMap.getMap());
				
				// 게시물 작성자와 현재 로그인한 사용자 비교 + 홈페이지 운영자
				if (userInfo != null
						&& (!Objects.equals(nttRegId, userInfo.get("mberId"))
						&& !CommonAuth.hasHomeAdminAuth(userInfo, sysID))
					){
					retMap.put("resultAt", "U");
					
				} else {
					// 파일 삭제
					//String bbsTy = (String) paramMap.get("bbsTy");
					String fileTy = (String) fileInfo.get("fileTy");
	
					// 사진 ,갤러리 게시판 일 경우 썸네일 파일 삭제
					if (fileTy.equals("img")) {
						// 썸네일 파일삭제
						String thumbPath = fileInfo.get("thumbFilpth").toString();
						commonFileService.fileDelete(thumbPath);
	
						// 첨부파일 삭제
						String filePath = fileInfo.get("flpth").toString();
						//경로 필터링
						filePath = WebFilterUtil.getFilePathFilter(filePath);
						
						commonFileService.fileDelete(filePath);
	
					} else {
						// 첨부파일 삭제
						String filePath = fileInfo.get("flpth").toString();
						//경로 필터링
						filePath = WebFilterUtil.getFilePathFilter(filePath);
						
						commonFileService.fileDelete(filePath);
					}
					
					if(tempAt.equals("Y")) {
						// 임시게시글 파일 데이터 삭제
						commonService.deleteQuery("sch_na_ntt.deleteTempNttFile", paramMap.getMap());					
					}
					else {
						String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
	
						String histUserId = (userInfo != null && userInfo.get("mberId") != null) ? userInfo.get("mberId").toString() : "";
						String histUserNm = (userInfo != null && userInfo.get("mberNm") != null) ? userInfo.get("mberNm").toString() : "";
						// 게시물 파일 이력 등록
						fileInfo.put("histTy", "D");
						fileInfo.put("histUserId", histUserId);
						fileInfo.put("histUserNm", histUserNm);
						fileInfo.put("histUserIp", CommonUtil.getPublicIpByUser(request));
						fileInfo.put("insertType", "file");
						fileInfo.put("histGroupSeq", histGroupSeq);
						commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileInfo);
						
						// 파일 데이터 삭제
						int ret = commonService.deleteQuery("sch_na_ntt.deleteNttFile", paramMap.getMap());
						
						// 정상 작동 후
						if(ret > 0) {
							// 학교 공지사항 파일 삭제 시 꿈이온 공지사항 파일 삭제 로직
							String aditCol13 = AddonUtil.nvlEmpty(paramMap.get("aditCol13").toString()+"");	// 꿈이온 등록 여부
							if(aditCol13.equals("Y")) {
								// 새로운 게시물을 담을 map 생성
					            Map fileMap = new HashMap();
					            // 기존 게시물 정보 다 가져오기
					            fileMap.putAll(paramMap.getMap());
					            fileMap.put("noticeUpperSn", paramMap.get("nttSn"));
					            
					            // 하위 꿈이온 게시물 조회
					            Map nttNoticeInfo = commonService.selectMap("sch_na_ntt.selectNttNotice", fileMap);
					            if(nttNoticeInfo != null) {
						            String newNttSn = nttNoticeInfo.get("nttSn").toString();
						            fileMap.put("nttSn", newNttSn);
						            
						            List nfileList = commonService.selectList("sch_na_ntt.selectNttFileList", fileMap);
						            String delFileSn = "";
						            String fileNm = paramMap.get("fileNm").toString();

						            // 등록된 파일이 여러 개라면, 파일명으로 비교
						            if(nfileList.size() > 0) {
						            	for(int i=0; i<nfileList.size(); i++) {
						            		Map nfileInfo = (Map) nfileList.get(i);
						            		String nfileNm = nfileInfo.get("fileNm").toString();
						            		if(nfileNm.equals(fileNm)) {
						            			delFileSn = nfileInfo.get("fileSn").toString();
						            		}
						            	}
						            }

						            // 삭제할 파일 순번 담기
						            fileMap.put("fileSn", delFileSn);
						            
									// 서버 체크
									String bbsId = "6000001";
									// bbsId 새로 담기
									fileMap.put("bbsId", bbsId);
									
									String nhistGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
	
									// 꿈이온 공지사항 첨부파일 삭제 이력 등록
									fileMap.put("histTy", "D");
									fileMap.put("histUserId", histUserId);
									fileMap.put("histUserNm", histUserNm);
									fileMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
									fileMap.put("insertType", "file");
									fileMap.put("histGroupSeq", nhistGroupSeq);
									
									commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap);
									
									// 첨부파일 데이터 삭제
									commonService.deleteQuery("sch_na_ntt.deleteNttFile", fileMap);
									
					            }
							}
						}
					}
					
					retMap.put("resultAt", "Y");
				}
			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[deleteNttFile] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[deleteNttFile] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}
		return;

	}
	
	public void selectPhtoView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID) {

		List fileList = null;

		try {
			// 파일 정보 획득
			fileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[selectPhtoView] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(
					this.getClass().getName() + "[selectPhtoView] " + e.getClass().getName() + " : " + e.getMessage());
		}

		response.setCharacterEncoding("utf-8");
		PrintWriter out = null;

		try {
			Gson gson = new Gson();
			String json = gson.toJson(fileList);
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" NANttController[selectPhtoView] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	public String nttFileUpload(HttpServletRequest request, CommonMap paramMap, ModelMap model) {
		String fileLmttSize = (String) paramMap.get("fileLmttSize");
		String fileMxmCo = (String) paramMap.get("fileMxmCo");
		String bbsTy = (String) paramMap.get("bbsTy");

		// 사진, 갤러리 게시판일 경우 이미지 파일 확장자 체크
		if (bbsTy.equals("PIC") || bbsTy.equals("GAL") || bbsTy.equals("IMG") || bbsTy.equals("SUBJECTALBUM")
				|| bbsTy.equals("PICVOD")) {
			String imgAllowExt = globalsProperties.getProperty("Globals.imgAllowExt");
			model.addAttribute("fileAllowExt", imgAllowExt);
		}
		// 동영상 게시판 파일 확장자 체크
		if (bbsTy.equals("VOD") || bbsTy.equals("VODALBUM")) {
			String vodFileType = globalsProperties.getProperty("Globals.vodFileType");
			model.addAttribute("vodFileType", vodFileType);
		} else if (bbsTy.equals("MUSIC")) {
			model.addAttribute("fileAllowExt", "|mp3|");
		} else { // 일반 게시판 일경우 확장자 체크
			String fileAllowExt = "";
			String atchmnflExtsn = (String) paramMap.get("atchmnflExtsn");
			if (atchmnflExtsn != null && !atchmnflExtsn.equals("")) {
				atchmnflExtsn = atchmnflExtsn.replace(",", "|");
				fileAllowExt = "|" + atchmnflExtsn + "|";
				fileAllowExt = fileAllowExt + "|mp4|";
			} else {
				fileAllowExt = globalsProperties.getProperty("Globals.fileAllowExt");
				fileAllowExt = fileAllowExt + "|mp4|";
			}

			model.addAttribute("fileAllowExt", fileAllowExt);
		}

		List fileList = null;

		try {
			if (AddonUtil.nvlEmpty(paramMap.get("nttIns") + "").equals("")) {
				fileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
			}
			else if("Y".equals(paramMap.get("nttIns")) && paramMap.containsKey("sysId") && paramMap.containsKey("nttSn")) {
				// 사용자 정보 조회
				Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, Objects.toString(paramMap.get("sysId")));
				paramMap.put("regId", (userInfo != null && userInfo.get("mberId") != null) ? userInfo.get("mberId").toString() : "");
				model.addAttribute("tempAt", "Y");
				fileList = commonService.selectList("sch_na_ntt.selectTempNttFileList", paramMap.getMap());
			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[nttFileUpload] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[nttFileUpload] " + e.getClass().getName() + " : " + e.getMessage());
		}

		//Gson gson = new Gson();
		//String json = gson.toJson(fileList);
		if (fileList != null) {
			model.addAttribute("fileList", fileList);

		} else {
			model.addAttribute("fileList", null);
		}

		model.addAttribute("commandMap", paramMap);
		model.addAttribute("fileMxmCo", fileMxmCo);
		model.addAttribute("fileLmttSize", fileLmttSize);
		model.addAttribute("bbsTy", bbsTy);
		model.addAttribute("nttSn", paramMap.get("nttSn"));
		return "nfu/sch/co/na/nttFileUpload";

	}
	
	public void answerFileDelete(CommonMap paramMap, ModelMap model, HttpServletRequest request,
			HttpServletResponse response) throws FileNotFoundException {

		PrintWriter out = null;
		try {
			// null 또는 빈문자 체크
			if (paramMap == null 
				    || paramMap.get("answerSn") == null 
				    || paramMap.get("answerSn").toString().trim().isEmpty()) {
			    CommonUtil.alertException(response, "첨부파일의 정보가 없습니다. 다시 시도해주세요.");
			    return;
			}
			
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, (String) paramMap.get("sysId"));
			Map fileInfo = commonService.selectMap("sch_na_ntt.selectAnswerNttFileInfo", paramMap.getMap());

			commonFileService.fileDelete(WebFilterUtil.getFilePathFilter("" + fileInfo.get("filePath")));

			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
			
			String histUserId = (userInfo != null && userInfo.get("mberId") != null) ? userInfo.get("mberId").toString() : "";
			String histUserNm = (userInfo != null && userInfo.get("mberNm") != null) ? userInfo.get("mberNm").toString() : "";
			
			fileInfo.put("histGroupSeq", histGroupSeq);
			fileInfo.put("histTy", "D");
			fileInfo.put("histUserId", histUserId);
			fileInfo.put("histUserNm", histUserNm);
			fileInfo.put("histUserIp", CommonUtil.getPublicIpByUser(request));
			commonService.insertQuery("sch_na_ntt.insertAnswerFileHist", fileInfo);
			commonService.insertQuery("sch_na_ntt.deleteAnswerFile", fileInfo);
			model.put("fileInfo", fileInfo);

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(fileInfo);
			out = response.getWriter();
			out.print(result);
			out.flush();
			out.close();

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[answerFileDelete] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (Exception e) {
			log.debug(this.getClass().getName() + "[answerFileDelete] " + e.getClass().getName() + " : " + e.getMessage());
		}
	}

	/**
	 * 브라우저 세팅
	 * @param filename
	 * @param request
	 * @param response
	 * @throws IOException
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("IE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Safari")) {
			encodedFilename = new String(filename.getBytes("UTF-8"), "8859_1");

		} else if (browser.indexOf("iPhone") > 0) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8");
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();

			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);

				if (c > '~') {
					sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();

		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}

	public void insertNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model, RedirectAttributes redirectAttributes) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();

		try {

			HttpSession session = request.getSession();
			// 자동글등록방지END
			PrivateKey privateKey = null;
			
			String privateKey2Base64 = (String) session.getAttribute("_NanttRsaPrivateKey_");
			
			if(!EgovStringUtil.isEmpty(privateKey2Base64)) {
				byte[] keyBytes = Base64.getDecoder().decode(privateKey2Base64);
				privateKey = KeyFactory.getInstance("RSA").generatePrivate(new PKCS8EncodedKeySpec(keyBytes));
			}
			
			session.removeAttribute("_NanttRsaPrivateKey_"); // 키의 재사용을 막는다. 항상
																// 새로운 키를 받도록
																// 강제.
			if (privateKey == null) {
				retMap.put("resultAt", "P");
			} else {
				retMap.put("resultAt", "N");
			}
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn")) {
				retMap.put("resultAt", "E");
				return;
			}
			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "E");
				return;
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 댓글 등록 권한
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
			// 게시판 용도 조회
			String bbsPrpos = paramMap.get("bbsPrpos").toString();

			if (nttInfo == null || userInfo == null
					|| (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "answerAuthor", bbsPrpos, request)
							&& !userInfo.get("mberId").equals(nttInfo.get("regId")))) {
				retMap.put("resultAt", "X");
				return;
			}
			if (AddonUtil.nvlEmpty(retMap.get("resultAt")).equals("N")) {
				// 신규 댓글 시퀀스 조회
				Object newAnswerSn = commonService.selectObject("sch_na_ntt.selectSeqAnswerSn", paramMap.getMap());
				paramMap.put("answerSn", newAnswerSn);

				// 사용자 정보 등록
				paramMap.put("answerRegId", userInfo.get("mberId"));
				paramMap.put("answerRegNm", userInfo.get("mberNm"));
				paramMap.put("answerRegIp", CommonUtil.getPublicIpByUser(request));
				// 비밀댓글 컬럼값 체크
				if (AddonUtil.nvlEmpty(paramMap.get("secretAnswerAt") + "") == null
						|| AddonUtil.nvlEmpty(paramMap.get("secretAnswerAt") + "").equals("")) {
					paramMap.put("secretAnswerAt", "N");
				}
				/* 댓글파일업로드 */
				MultipartRequest multipartReq = (MultipartRequest) request;
				paramMap.put("fileSavePath", "bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/"
						+ sysInfo.get("sysId") + "/ntt/" + paramMap.get("bbsId") + "/" + "answer_" + newAnswerSn);
				// 댓글첨부파일 확장자 체크
				String fileCk = AddonUtil.nvlEmpty("" + paramMap.get("fileCk"));
				if (fileCk.equals("Y")) {
					if (docExtensionsChecker(multipartReq) == false) {
						retMap.put("resultAt", "answerFileError");
						return;
					}
				}
				List<Map<String, Object>> fileList = commonFileService.fileUpload(request,
						multipartReq.getFiles("file"), paramMap.getMap());

				if (!fileList.isEmpty()) {
					Map fileMap = (Map) fileList.get(0);
					String newFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", null);
					String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
					
					fileMap.put("bbsId", paramMap.get("bbsId"));
					fileMap.put("nttSn", paramMap.get("nttSn"));
					fileMap.put("answerSn", newAnswerSn);
					fileMap.put("fileSn", newFileSn);
					fileMap.put("fileNm", fileMap.get("orignlFileNm"));
					fileMap.put("flpth", filePath);
					fileMap.put("dwldCo", "0");
					fileMap.put("dwldUrl", CommonUtil.encryptAes(newFileSn));
					fileMap.put("extsn", fileMap.get("fileExtsn"));
					String fileType = "doc";
					fileMap.put("fileType", fileType);
					// 파일정보 DB저장
					commonService.insertQuery("sch_na_ntt.insertAnswerFile", fileMap);
				}
				/* //댓글파일업로드 */

				// 댓글 등록
				commonService.insertQuery("sch_na_ntt.insertNttAnswer", paramMap.getMap());

				retMap.put("resultAt", "Y");
				retMap.put("bbsId", paramMap.get("bbsId").toString());
				retMap.put("nttSn", paramMap.get("nttSn").toString());

				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
				paramMap.put("histGroupSeq", histGroupSeq);
				// 게시물 댓글 이력 등록
				paramMap.put("histTy", "I");
				paramMap.put("insertType", "answer");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));

				commonService.insertQuery("sch_fr_system.insertNttAnwerHistInfo", paramMap.getMap());
				if (!fileList.isEmpty()) {
					histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
					paramMap.put("histGroupSeq", histGroupSeq);
					commonService.insertQuery("sch_na_ntt.insertAnswerFileHist", paramMap.getMap());
				}

			}
		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[insertNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(
					this.getClass().getName() + "[insertNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			
			if (out != null) {
				out.print(json);
				out.flush();
				out.close();
			}
		}

	}
	
	/**
	 * 댓글 첨부파일 확장자체크(문서파일 만 업로드 가능)
	 * @param multipartReq
	 * @return
	 */
	protected boolean docExtensionsChecker(MultipartRequest multipartReq) {
		//String fileAllowExt = "";
		String fileExtSn = "";
		MultipartFile file = multipartReq.getFiles("file").get(0);
		String orignlFileNm = file.getOriginalFilename(); // 최초 파일 이름
		if (orignlFileNm != null) {
			fileExtSn = orignlFileNm.substring(orignlFileNm.lastIndexOf(".") + 1).toLowerCase();
		}
		// 확장자 제한
		if (globalsProperties.getProperty("Globals.fileAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
			return true;
		} else {
			return false;
		}
	}
	
	public void updateNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();

		try {

			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn") || !paramMap.containsKey("answerSn")) {
				retMap.put("resultAt", "E");
				return;
			}
			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "E");
				return;
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			// 댓글 수정 권한
			Map answerInfo = commonService.selectMap("sch_na_ntt.selectAnswerInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 게시판 용도 조회
			String bbsPrpos = paramMap.get("bbsPrpos").toString();
			if (answerInfo == null || userInfo == null
					|| (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "manageAuthor", bbsPrpos, request)
							&& !answerInfo.get("answerRegId").equals(userInfo.get("mberId")))) {
				retMap.put("resultAt", "X");
				return;
			}
			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
			paramMap.put("histGroupSeq", histGroupSeq);

			// 댓글파일업로드
			MultipartRequest multipartReq = (MultipartRequest) request;

			String fileCk = AddonUtil.nvlEmpty("" + paramMap.get("fileCk"));
			if (fileCk.equals("Y")) {
				if (docExtensionsChecker(multipartReq) == false) {
					retMap.put("resultAt", "answerFileError");
					return;
				}
			}
			paramMap.put("fileSavePath",
					"bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/" + sysInfo.get("sysId")
							+ "/ntt/" + paramMap.get("bbsId") + "/" + "answer_" + paramMap.get("answerSn"));
			List<Map<String, Object>> fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"),
					paramMap.getMap());
			if (!fileList.isEmpty()) {
				Map fileMap = (Map) fileList.get(0);
				String newFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", null);
				String filePath = fileMap.get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
				//경로 필터링
				filePath = WebFilterUtil.getFilePathFilter(filePath);
				
				fileMap.put("bbsId", paramMap.get("bbsId"));
				fileMap.put("nttSn", paramMap.get("nttSn"));
				fileMap.put("answerSn", paramMap.get("answerSn"));
				fileMap.put("fileSn", newFileSn);
				fileMap.put("fileNm", fileMap.get("orignlFileNm"));
				fileMap.put("flpth", filePath);
				fileMap.put("dwldCo", "0");
				fileMap.put("dwldUrl", CommonUtil.encryptAes(newFileSn));
				fileMap.put("extsn", fileMap.get("fileExtsn"));
				String fileType = "doc";
				fileMap.put("fileType", fileType);
				// 파일정보 DB저장
				commonService.insertQuery("sch_na_ntt.insertAnswerFile", fileMap);
			}

			// 게시물 댓글 이력 등록
			paramMap.put("histTy", "U");
			paramMap.put("insertType", "answer");
			paramMap.put("histUserId", "" + userInfo.get("mberId"));
			paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
			paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));

			commonService.insertQuery("sch_fr_system.insertNttAnwerHistInfo", paramMap.getMap());

			// 댓글 수정
			paramMap.put("answerCn", paramMap.get("updtAnswerCn"));
			String secretAnswerAt = AddonUtil.nvlEmpty("" + paramMap.get("updateSecretAnswerAt"));
			if (secretAnswerAt.equals("")) {
				paramMap.put("updateSecretAnswerAt", "N");
			}
			commonService.updateQuery("sch_na_ntt.updateNttAnswer", paramMap.getMap());

			retMap.put("resultAt", "Y");
			retMap.put("bbsId", paramMap.get("bbsId").toString());
			retMap.put("nttSn", paramMap.get("nttSn").toString());

		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[updateNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(
					this.getClass().getName() + "[updateNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}

	}
	
	public void deleteNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();

		try {

			retMap.put("resultAt", "N");
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId") || !paramMap.containsKey("nttSn") || !paramMap.containsKey("answerSn")) {
				retMap.put("resultAt", "E");
				return;
			}
			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
			if (sysInfo == null) {
				retMap.put("resultAt", "E");
				return;
			}
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 댓글 삭제 권한
			Map answerInfo = commonService.selectMap("sch_na_ntt.selectAnswerInfo", paramMap.getMap());
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 게시판 용도 조회
			String bbsPrpos = paramMap.get("bbsPrpos").toString();
			if (answerInfo == null || userInfo == null
					|| (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "manageAuthor", bbsPrpos, request)
							/*
							 * CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)
							 */
							&& !answerInfo.get("answerRegId").equals(userInfo.get("mberId")))) {
				retMap.put("resultAt", "X");
				return;
			}

			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
			paramMap.put("histGroupSeq", histGroupSeq);

			// 게시물 댓글 이력 등록
			paramMap.put("histTy", "D");
			paramMap.put("insertType", "answer");
			paramMap.put("histUserId", "" + userInfo.get("mberId"));
			paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
			paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));

			commonService.insertQuery("sch_fr_system.insertNttAnwerHistInfo", paramMap.getMap());

			// 댓글 삭제
			commonService.updateQuery("sch_na_ntt.deleteNttAnswer", paramMap.getMap());

			retMap.put("resultAt", "Y");
			retMap.put("bbsId", paramMap.get("bbsId").toString());
			retMap.put("nttSn", paramMap.get("nttSn").toString());

		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[deleteNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(
					this.getClass().getName() + "[deleteNttAnswer] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			out.flush();
			out.close();
		}

	}
	
	public void updateBbsId(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		int ret = 0;
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
		Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
		String bbsPrpos = (String) bbsInfo.get("bbsPrpos");
		Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);

		try {
			// 이동하려는 게시판 권한이 없을시 결과값 지정
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
				ret = 2;
			} else {
				// 게시물 이동 이력 등록
				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);

				paramMap.put("histTy", "M");
				paramMap.put("insertType", "ntt");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("histGroupSeq", histGroupSeq);
				paramMap.put("bbsId", request.getParameter("bbsId"));

				commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

				// 해당게시판 게시물 이전 유니크 번호 조회
				int moveHistUniqueSn = (int) commonService.selectObject("sch_na_ntt.selectNttMoveHistUniqueSn",
						paramMap.getMap());
				if (moveHistUniqueSn != 0) {
					paramMap.put("nttUniqueSn", moveHistUniqueSn);
				} else {
					// 게시판 유니크 번호 조회
					// UniqueSnAdd 값이랑 게시물에 있는 nttUniqueSn max 값과 비교
					int nttUniqueSn = (int) commonService.selectObject("sch_na_ntt.selectNttUniqueSnMax",
							paramMap.getMap());
					paramMap.put("nttUniqueSn", nttUniqueSn + 1);
				}
				// 게시물 이동
				ret += commonService.updateQuery("sch_na_ntt.updateBbsId", paramMap.getMap());
			}
		} catch (IOException | SQLException e) {
			log.debug(
					this.getClass().getName() + "[modifyCntntsInfo] " + e.getClass().getName() + " " + e.getMessage());
		}

		String result = null;
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[updateBbsId] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

		return;
	}
	
	public void copyNttSn(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		int ret = 0;
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
		Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
		Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
		String bbsPrpos = (String) bbsInfo.get("bbsPrpos");

		try {
			// 복사하려는 게시판 권한이 없을시 결과값 지정
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "writAuthor", bbsPrpos, request)) {
				ret = 2;
			} else {
				// 게시물 복사 이력 등록
				String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);

				paramMap.put("histTy", "C");
				paramMap.put("insertType", "ntt");
				paramMap.put("histUserId", "" + userInfo.get("mberId"));
				paramMap.put("histUserNm", "" + userInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("histGroupSeq", histGroupSeq);
				paramMap.put("bbsId", request.getParameter("bbsId"));

				commonService.insertQuery("sch_fr_system.insertNttHistInfo", paramMap.getMap());

				// 게시물 복사
				Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

				// 신규 게시물 시퀀스 조회
				Object newNttSn = commonService.selectObject("sch_na_ntt.selectSeqNttSn", paramMap.getMap());
				nttInfo.put("nttSn", newNttSn);
				nttInfo.put("bbsId", paramMap.get("bbsId"));
				nttInfo.put("regId", userInfo.get("mberId"));
				nttInfo.put("regNm", userInfo.get("mberNm"));
				nttInfo.put("regIp", CommonUtil.getPublicIpByUser(request));

				/* 공지기간 데이터 보정 */
				String noticeBeginDt = AddonUtil.nvlEmpty(nttInfo.get("noticeBeginDt") + "");
				String noticeEndDt = AddonUtil.nvlEmpty(nttInfo.get("noticeEndDt") + "");

				if (!noticeBeginDt.equals("") && !noticeEndDt.equals("")) {

					SimpleDateFormat transFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
					Date noticeBeginDt2 = transFormat.parse(noticeBeginDt);
					Date noticeEndDt2 = transFormat.parse(noticeEndDt);
					nttInfo.put("noticeBeginDt", transFormat.format(noticeBeginDt2));
					nttInfo.put("noticeEndDt", transFormat.format(noticeEndDt2));
				}

				// 게시판 유니크 번호 조회
				// UniqueSnAdd 값이랑 게시물에 있는 nttUniqueSn max 값과 비교
				int nttUniqueSn = (int) commonService.selectObject("sch_na_ntt.selectNttUniqueSnMax", paramMap.getMap());
				nttInfo.put("nttUniqueSn", nttUniqueSn + 1);

				// 게시물 등록
				commonService.insertQuery("sch_na_ntt.insertNttInfo", nttInfo);

				List nttFileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
				for (int nt = 0; nt < nttFileList.size(); nt++) {
					Map nttFileInfo = (Map) nttFileList.get(nt);

					String filePath = globalsProperties.getProperty("Globals.schFileStorePath");
					String fileSavePath = "bbs/files/" + CommonUtil.getYear() + "/" + sysInfo.get("insttGrad") + "/"
							+ sysInfo.get("sysId") + "/ntt/" + nttInfo.get("bbsId") + "/" + "ntt_"
							+ nttInfo.get("nttSn");
					filePath += "/" + Objects.toString(fileSavePath, "");
					String fileNm = (String) nttFileInfo.get("fileNm");
					String fileExtSn = fileNm.substring(fileNm.lastIndexOf(".") + 1).toLowerCase();
					String streFileNm = nttFileInfo.get("fileTy") + "_" + UUID.randomUUID().toString()
							+ System.currentTimeMillis() + "." + fileExtSn;

					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
					
					// 복사 폴더 경로
					String newfileDir = filePath;

					// 복사 폴더 유무 체크
					File file = new File(newfileDir);
					if (!file.mkdirs()) {
						file.mkdirs();
					}

					// 게시물 파일 경로
					String nttFileFlpth = commonFileService.replaceFlpthIfOldFilePath((String) nttFileInfo.get("flpth"));
					String exfilePath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + nttFileFlpth);
					// 복사 파일 경로
					String newfilePath = filePath + "/" + streFileNm;
					// 파일 복사
					fileCopy(exfilePath, newfilePath);

					// 썸네일 복사
					if (nttFileInfo.get("thumbFilpth") != null) {
						String thumbFilpth = filePath + "/thumb";
						String newthumbFilpth = thumbFilpth;
						// 복사 폴더 유무 체크
						file = new File(newthumbFilpth);
						if (!file.mkdirs()) {
							file.mkdirs();
						}
						// 썸네일 파일 경로
						String nttFileThumbFilpth = commonFileService.replaceFlpthIfOldFilePath((String) nttFileInfo.get("thumbFilpth"));
						exfilePath = globalsProperties.getProperty("Globals.schFileRoot") + nttFileThumbFilpth;
						newthumbFilpth = thumbFilpth + "/thumb_" + streFileNm;

						// 썸네일 파일 복사
						fileCopy(exfilePath, newthumbFilpth);
					}

					String newFileSn = (String) commonService.selectObject("sch_na_ntt.selectSeqFileSn", paramMap.getMap());
					Object fileStreCours = newfilePath;
					String flpth = "";

					if (fileStreCours != null) {
						flpth = fileStreCours.toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					}

					//String currNttSn = "0";
					Map fileMap = new HashMap<>();
					fileMap.put("bbsId", nttInfo.get("bbsId"));
					fileMap.put("nttSn", newNttSn);
					fileMap.put("fileSn", newFileSn);
					fileMap.put("fileNm", nttFileInfo.get("fileNm"));
					fileMap.put("flpth", flpth);
					fileMap.put("dwldCo", "0");
					fileMap.put("dwldUrl", CommonUtil.encryptAes(newFileSn));
					fileMap.put("extsn", nttFileInfo.get("extsn"));
					fileMap.put("fileSize", nttFileInfo.get("fileSize"));

					if (nttFileInfo.get("fileTy").equals("img")) {
						// 썸네일 파일 경로 = /upload/sysId/na/bbsId/thumb/thumb_파일이름
						fileMap.put("thumbFilpth", "/upload_sch/" + fileSavePath + "/thumb/thumb_" + streFileNm);
					} else {
						fileMap.put("thumbFilpth", "");
					}

					String fileType = "ect";
					String imgFileType = globalsProperties.getProperty("Globals.imgFileType");
					String docFileType = globalsProperties.getProperty("Globals.docFileType");
					String vodFileType = globalsProperties.getProperty("Globals.vodFileType");

					if (imgFileType != null && imgFileType.indexOf("|" + fileMap.get("extsn") + "|") > -1) {
						fileType = "img";

					} else if (docFileType != null && docFileType.indexOf("|" + fileMap.get("extsn") + "|") > -1) {
						fileType = "doc";

					} else if (vodFileType != null && vodFileType.indexOf("|" + fileMap.get("extsn") + "|") > -1) {
						fileType = "vod";
					}

					fileMap.put("fileTy", fileType);

					// 게시물 등록
					commonService.insertQuery("sch_na_ntt.insertNttFile", fileMap);

					// 게시물 파일 이력 등록
					fileMap.put("histTy", "C");
					fileMap.put("histUserId", "" + userInfo.get("mberId"));
					fileMap.put("histUserNm", "" + userInfo.get("mberNm"));
					fileMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
					fileMap.put("insertType", "file");
					fileMap.put("histGroupSeq", histGroupSeq);
					commonService.insertQuery("sch_fr_system.insertNttFileHistInfo", fileMap);
				}
				ret = 1;
			}
		} catch (IOException | SQLException e) {
			log.debug(
					this.getClass().getName() + "[modifyCntntsInfo] " + e.getClass().getName() + " " + e.getMessage());
		}

		String result = null;
		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[copyNttSn] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

		return;
	}
	
	protected void fileCopy(String inFileName, String outFileName) throws IOException {
		try(
			// 파일 복사
			FileInputStream inputStream = new FileInputStream(inFileName);
			FileOutputStream outputStream = new FileOutputStream(outFileName);
	
			FileChannel fcin = inputStream.getChannel();
			FileChannel fcout = outputStream.getChannel();
		){
			long size = fcin.size();
			fcin.transferTo(0, size, fcout);
		}
	}
	
	public void selectNttFileList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		// 파일 리스트 설정
		List nttFileList = null;

		try {
			// 게시물 파일리스트 조회
			nttFileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());
			paramMap.put("list", nttFileList);

		} catch (IOException | SQLException e) {
			log.debug(
					this.getClass().getName() + "[selectNttFileList] " + e.getClass().getName() + " " + e.getMessage());
		}

		PrintWriter out = null;
		Gson gson = new Gson();

		try {
			response.setCharacterEncoding("utf-8");
			String result = gson.toJson(paramMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[selectNttFileList] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

		return;
	}
	
	public void fileDownChk(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) {

		// 넘길 맵
		HashMap<String, Object> chk = new HashMap<String, Object>();

		try {
			// 사용자 정보 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);

			// 글열람 권한
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 게시물 정보
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

			// 게시판정보
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());

			// 게시판 용도 조회
			String bbsPrpos = (String) bbsInfo.get("bbsPrpos");

			chk.put("mssage", "");

			// 글열람 권한
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "readngAuthor", bbsPrpos, request)) {
				// 본인인증 체크
				if (userInfo == null && bbsAuth.get("readngAuthor") != null
						&& bbsAuth.get("readngAuthor").toString().equals("common=1")) {
					//String returnTy = iPinPageChk(bbsInfo, model);
					chk.put("mssage", bbsAuth.get("readngMssage").toString());
				}

				// 본인게시물 확인
				if (userInfo != null && !userInfo.get("mberId").equals(nttInfo.get("regId"))) {
					chk.put("mssage", bbsAuth.get("readngMssage").toString());
				}
			}

			// 비밀글 체크 ( 민원게시판인 경우, 모든 게시물 비밀글로 체크 )
			if (nttInfo.get("secretAt").equals("Y") || bbsInfo.get("cvplAt").equals("Y")) {

				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "secretAuthor", bbsPrpos, request)) {

					if (userInfo == null || !userInfo.get("mberId").equals(nttInfo.get("regId"))) {
						chk.put("mssage", bbsAuth.get("secretMssage").toString());
					}

				}
			}

			// 비공개 체크
			if (bbsInfo.get("clsdrUseAt").equals("Y") && nttInfo.get("clsdrAt").equals("Y")) {
				if (userInfo != null) {
					if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						if (!userInfo.get("mberId").equals(nttInfo.get("regId"))) {
							chk.put("mssage", bbsAuth.get("readngMssage").toString());
						}
					}
				} else {
					chk.put("mssage", bbsAuth.get("readngMssage").toString());
				}
			}

			List nttFileList = null;

			nttFileList = commonService.selectList("sch_na_ntt.selectNttFileList", paramMap.getMap());

			chk.put("nttFileList", nttFileList);

		} catch (SQLException e) {
			log.debug(" NANttController[fileList] SQLException : " + e.getMessage());
		} catch (IOException e) {
			log.debug(" NANttController[fileList] IOException : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(chk);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[fileList] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}

	}
	
	public void updateNttSttus(HttpServletResponse response, CommonMap commonMap) {
		int json = 0;
		String bbsId = AddonUtil.nvlEmpty("" + commonMap.get("bbsId"));
		try {
			if (commonMap.get("nttSn") != null && commonMap.get("nttSttus") != null) {
				String nttSttus = (String) commonMap.get("nttSttus");

				if (nttSttus.equals("R") || nttSttus.equals("C") || nttSttus.equals("W")) {
					json += commonService.updateQuery("sch_na_ntt.updateNttSttus", commonMap.getMap());
				}
				if (bbsId.equals("3000410") && nttSttus.equals("C")) {
					commonService.updateQuery("sch_na_ntt.updateSttusDate", commonMap.getMap());
				}
			}
		} catch (IOException | SQLException e) {
			log.debug(
					this.getClass().getName() + "[updateNttSttus] " + e.getClass().getName() + " : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "[updateNttSttus] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}
	
	public void selectNttTempAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysId, ModelMap model) {
		Map resultMap = new HashMap();
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null) {
				paramMap.put("regId", userInfo.get("mberId"));
				
				// 임시저장 게시글 유무 확인
				int tempCnt = (int) commonService.selectObject("sch_na_ntt.selectTempNttCnt", paramMap.getMap());
				if(tempCnt > 0) {
					resultMap.put("tempAt", "Y");
				}
				else {
					resultMap.put("tempAt", "N");
				}	
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectNttTempAt] " + e.getClass().getName() + " : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			
			Gson gson = new Gson();
			String result = gson.toJson(resultMap);
			
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNttTempAt] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}
	
	protected String rtnUrlParm(HttpServletRequest request, Map paramMap) {
		StringBuffer sb = new StringBuffer();
		Set<String> keySet = paramMap.keySet();

		Iterator<String> keyIterator = keySet.iterator();

		while (keyIterator.hasNext()) {
			String key = keyIterator.next();
			if (key.startsWith("search") || key.startsWith("srch_aditCol")) {
				String value = paramMap.get(key).toString();
				sb.append("&" + key + "=" + value);
			} else if (key.startsWith("rtnUrlParm")) {
				String value = paramMap.get(key).toString();
				return WebFilterUtil.getSecReverseTxt(value);
			}
		}
		return WebFilterUtil.getSecReverseTxt(sb.toString());
	}
	
	public void selectNttDplctCheck(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		// 사용자 정보 조회
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		if (userInfo != null) {
			paramMap.put("regId", userInfo.get("mberId"));
		}
		// 시스템 정보조회
		//Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);

		int ret = 0;
		String resultMsg = "";
		Map bbsInfo = null;

		try {
			// 게시판 정보 유효성 체크
			if (!paramMap.containsKey("bbsId")) {
				resultMsg = "유효하지않은 요청입니다.";
			}

			// 해당게시판번호 잘라서 for 문돌려서 처리
			if (resultMsg.equals("")) {

				String bbsId = (String) paramMap.get("bbsId");

				// 게시판 다건 정보 조회
				if (bbsId.indexOf(";") > -1) {
					String[] bbsIdArray = null;
					bbsIdArray = bbsId.split(";");
					for (String element : bbsIdArray) {
						paramMap.put("bbsId", element);

						// 게시판 정보 조회
						bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
						if (bbsInfo == null || bbsInfo.isEmpty() && resultMsg.equals("")) {
							resultMsg = "유효하지않은 요청입니다.";
						}
					}
					if (resultMsg.equals("")) {
						paramMap.put("bbsId", bbsIdArray);
					}
					// 게시판 정보 조회
				} else {
					bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
					if (bbsInfo == null || bbsInfo.isEmpty()) {
						resultMsg = "유효하지않은 요청입니다.";
					}
				}

				ret = (int) commonService.selectObject("sch_na_ntt.selectNttDplctCheck", paramMap.getMap());
				if (ret != 0) {
					resultMsg = "등록된 게시글이 있습니다.";
				}
			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNttDplctCheck] " + e.getClass().getName() + " : "
					+ e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[selectNttDplctCheck] " + e.getClass().getName() + " : "
					+ e.getMessage());
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String result = gson.toJson(resultMsg);

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectNttDplctCheck");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;

	}
	
	public Map<String, String> likeHate(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		// 결과값 보낼꺼
		Map<String, String> result = new HashMap<>();

		// 게시판 정보
		Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

		// 사용자 정보 조회
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		// 로그인 하지않은경우
		if (userInfo == null) {
			result.put("NOLOGIN", "");
			return result;
		}

		// 체크 기본값 NO
		String Checked = "N";
		String likeHateSta = (String) paramMap.get("likeHateSta");
		// 좋아요로 온경우
		if (likeHateSta.equals("L")) {

			// LHC >> Like 눌르고 Hate가 지워진경우
			String LHType = "NON";
			String LHC = (String) nttInfo.get("nttOppsClick");
			if (LHC != null) {
				String LHC_M[] = LHC.split(",");
				for (String element : LHC_M) {
					if (element.equals((String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"))) {
						LHType = "LHC";
					}
				}
			}
			if (LHType.equals("LHC")) {
				// 좋아요 풀어주기 가능하게 하기위하면 요기다가
				String HateUsers1 = (String) nttInfo.get("nttOppsClick");
				String hateCancel1[] = HateUsers1
						.split("," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"));
				String LikeCancelID1 = "";
				for (String element : hateCancel1) {
					LikeCancelID1 = LikeCancelID1 + element;
				}

				String likeCount1 = nttInfo.get("nttOppsCo").toString();
				String likeCount_S1 = (Integer.parseInt(likeCount1) - 1) + "";
				paramMap.put("nttOppsCo", likeCount_S1);
				paramMap.put("nttOppsClick", LikeCancelID1);

				commonService.updateQuery("sch_na_ntt.updateNttHate", paramMap.getMap());
			}
			// end LHC

			// 사용자 아이디 집어넣기 ,로 불리해서 현재 눌렀던 사람인지 확인하기
			String LikeUsers = (String) nttInfo.get("nttApprvlClick"); // 종아요
			String checkedUser = "";

			if (LikeUsers == null) {
				// 이름넣어주기
				checkedUser = "," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm");
			} else {
				// 이름 넣어주기
				checkedUser = (String) nttInfo.get("nttApprvlClick") + ","
						+ ((String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"));
				String Like[] = LikeUsers.split(",");
				for (String element : Like) {
					if (element.equals((String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"))) {
						// 이미좋아요 눌른사람
						Checked = "Y";

						// 좋아요 풀어주기 가능하게 하기위하면 요기다가
						String LikeCancel[] = LikeUsers
								.split("," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"));
						String LikeCancelID = "";
						for (String element2 : LikeCancel) {
							LikeCancelID = LikeCancelID + element2;
						}

						String likeCount = nttInfo.get("nttApprvlCo").toString();
						String likeCount_S = (Integer.parseInt(likeCount) - 1) + "";
						paramMap.put("nttApprvlCo", likeCount_S);
						paramMap.put("nttApprvlClick", LikeCancelID);

						commonService.updateQuery("sch_na_ntt.updateNttLike", paramMap.getMap());

						// 디비값에서 수정 완료된 값 가져오기
						Map nttInfo_after = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
						String nowLike = nttInfo_after.get("nttApprvlCo").toString();
						if (LHType.equals("LHC")) {
							result.put("LHC", nowLike);
						} else {
							result.put("LC", nowLike);
						}
						return result;
					}
				}
			}

			// 이미 중복된 사람이 아니라면 좋아요+1,좋아요에 이름등록
			if (Checked.equals("N")) {

				// +1해주기
				String likeCount = nttInfo.get("nttApprvlCo").toString();
				String likeCount_S = (Integer.parseInt(likeCount) + 1) + "";
				paramMap.put("nttApprvlCo", likeCount_S);
				paramMap.put("nttApprvlClick", checkedUser);

				// 좋아요 +1,이름넣어서 게시물수정
				commonService.updateQuery("sch_na_ntt.updateNttLike", paramMap.getMap());

				// 디비값에서 수정 완료된 값 가져오기
				Map nttInfo_after = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
				String nowLike = nttInfo_after.get("nttApprvlCo").toString();

				if (LHType.equals("LHC")) {
					result.put("LHC", nowLike);
				} else {
					result.put("L", nowLike);
				}
			}

			// 싫어요로 온경우
		} else if (likeHateSta.equals("H")) {

			// HLC >> Hate눌르고 Like 지워진경우
			String HLType = "NON";
			String HLC = (String) nttInfo.get("nttApprvlClick");
			if (HLC != null) {
				String HLC_M[] = HLC.split(",");
				for (String element : HLC_M) {
					if (element.equals((String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"))) {
						HLType = "HLC";
					}
				}
			}
			if (HLType.equals("HLC")) {
				// 좋아요 풀어주기 가능하게 하기위하면 요기다가
				String LikeUsers1 = (String) nttInfo.get("nttApprvlClick");
				String LikeCancel1[] = LikeUsers1
						.split("," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"));
				String LikeCancelID1 = "";
				for (String element : LikeCancel1) {
					LikeCancelID1 = LikeCancelID1 + element;
				}

				String likeCount1 = nttInfo.get("nttApprvlCo").toString();
				String likeCount_S1 = (Integer.parseInt(likeCount1) - 1) + "";
				paramMap.put("nttApprvlCo", likeCount_S1);
				paramMap.put("nttApprvlClick", LikeCancelID1);

				commonService.updateQuery("sch_na_ntt.updateNttLike", paramMap.getMap());
			}
			// end HLC

			// 싫어요를 이미 눌른경우
			String HateUsers = (String) nttInfo.get("nttOppsClick");
			String checkedUser = "";

			if (HateUsers == null) {
				checkedUser = "," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm");
			} else {
				// 이름 넣어주기
				checkedUser = (String) nttInfo.get("nttOppsClick") + "," + (String) userInfo.get("mberId") + "_"
						+ (String) userInfo.get("mberNm");
				String Hate[] = HateUsers.split(",");
				for (String element : Hate) {
					if (element.equals((String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"))) {
						// 이미싫어요 눌른사람
						Checked = "Y";

						// 좋아요 풀어주기 가능하게 하기위하면 요기다가
						String hateCancel[] = HateUsers
								.split("," + (String) userInfo.get("mberId") + "_" + (String) userInfo.get("mberNm"));
						String LikeCancelID = "";
						for (String element2 : hateCancel) {
							LikeCancelID = LikeCancelID + element2;
						}

						String likeCount = nttInfo.get("nttOppsCo").toString();
						String likeCount_S = (Integer.parseInt(likeCount) - 1) + "";
						paramMap.put("nttOppsCo", likeCount_S);
						paramMap.put("nttOppsClick", LikeCancelID);

						commonService.updateQuery("sch_na_ntt.updateNttHate", paramMap.getMap());

						// 디비값에서 수정 완료된 값 가져오기
						Map nttInfo_after = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
						String nowHate = nttInfo_after.get("nttOppsCo").toString();

						if (HLType.equals("HLC")) {
							result.put("HLC", nowHate);
						} else {
							result.put("HC", nowHate);
						}
						return result;
					}
				}
			}

			// 이미 중복된 사람이 아니라면
			if (Checked.equals("N")) {
				// 싫어요수
				String hateCount = nttInfo.get("nttOppsCo").toString();
				String hateCount_S = (Integer.parseInt(hateCount) + 1) + "";
				paramMap.put("nttOppsCo", hateCount_S);

				paramMap.put("nttOppsClick", checkedUser);

				// 싫어요 +1,싫어요 눌른사람 추가하여 게시물수정
				commonService.updateQuery("sch_na_ntt.updateNttHate", paramMap.getMap());

				// 디비값에서 값 가져오기
				Map nttInfo_after = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());
				String nowHate = nttInfo_after.get("nttOppsCo").toString();

				if (HLType.equals("HLC")) {
					result.put("HLC", nowHate);
				} else {
					result.put("H", nowHate);
				}
			}
		}

		return result;
	}
	
	public String preview(CommonMap paramMap, Model model, HttpServletRequest request, HttpServletResponse response) {

		try {
			String likeId = "";
			String[] likeId_A = null;
			model.addAttribute("likeHateType", "L");

			// 좋아요사람들 가져오기
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

			//int sizeNumber = 0;

			if (nttInfo.get("nttApprvlClick") != null) {
				likeId = nttInfo.get("nttApprvlClick").toString();
				likeId_A = likeId.split(",");
				int likeId_A_length = likeId_A.length;

				String[] likeName = new String[2];
				for (int i = 0; i < likeId_A_length; i++) {
					if (likeId_A[i] != null) {
						likeName = likeId_A[i].split("_");
						if (likeName.length == 2) {
							likeId_A[i] = likeName[1];
						}
					}
				}
				model.addAttribute("like", likeId_A);
				model.addAttribute("likeLength", likeId_A_length);

			}

		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[preview] " + e.getClass().getName() + " " + e.getMessage());
		}

		return "nfu/sch/co/na/nttLikeList";
	}
	
	public String hateview(@PathVariable("ctx") String sysID, CommonMap paramMap, Model model,
			HttpServletRequest request, HttpServletResponse response) {

		try {
			String hateId = "";
			String[] hateId_A = null;
			model.addAttribute("likeHateType", "H");

			// 싫어요 사람들 가져오기
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

			//int sizeNumber = 0;

			if (nttInfo.get("nttOppsClick") != null) {
				hateId = nttInfo.get("nttOppsClick").toString();
				hateId_A = hateId.split(",");
				int hateId_A_length = hateId_A.length;

				String[] hateName = new String[2];
				for (int i = 0; i < hateId_A_length; i++) {
					if (hateId_A[i] != null) {
						hateName = hateId_A[i].split("_");
						if (hateName.length == 2) {
							hateId_A[i] = hateName[1];
						}
					}
				}
				model.addAttribute("hate", hateId_A);
				model.addAttribute("hateLength", hateId_A_length);

			}

		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[preview] " + e.getClass().getName() + " " + e.getMessage());
		}

		return "nfu/sch/co/na/nttLikeList";
	}
	
	public void insertNttNoticeWdtb(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		try {
			// 사용자 정보 체크
			//Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", commonMap.getMap());

			if (nttInfo.get("noticeTrgetSe") != null && nttInfo.get("noticeApplcArea") != null) {
				String noticeTrgetSe = nttInfo.get("noticeTrgetSe") + "";
				String noticeApplcArea = nttInfo.get("noticeApplcArea") + "";
				//String noticeUpperSn = AddonUtil.nvlEmpty(commonMap.get("noticeUpperSn") + "");
				String noticeTrgetSeArr[] = noticeTrgetSe.split(",");
				List noticeTrgetSeList = new ArrayList();
				Map<String, String> tempMap = new HashMap<>();
				// 게시물 정보

				if (!noticeTrgetSe.equals("all")) {
					for (String element : noticeTrgetSeArr) {
						noticeTrgetSeList.add(element + "");
					}

					nttInfo.put("noticeTrgetSeArr", noticeTrgetSeList);
				}

				// 전체 여부 체크 (공지사항 적용 학교)
				// 전체 리스트 호출
				//List insttList = commonService.selectList("sch_sm_sys.selectInsttList", nttInfo);
				if (!noticeApplcArea.equals("")) {
					String noticeApplcAreaArr[] = noticeApplcArea.split(",");
					nttInfo.put("noticeApplcAreaArr", noticeApplcAreaArr);

				}

				if (!AddonUtil.nvlEmpty(nttInfo.get("noticeSysFond") + "").equals("")) {
					String noticeSysFond = nttInfo.get("noticeSysFond") + "";
					String noticeSysFondArr[] = new String[1];
					if (noticeSysFond.indexOf(",") > 0) {
						noticeSysFondArr = noticeSysFond.split(",");
						nttInfo.put("fondList", noticeSysFondArr);
					} else {
						noticeSysFondArr[0] = nttInfo.get("noticeSysFond") + "";
						nttInfo.put("fondList", noticeSysFondArr);
					}
				}
				
				if (!AddonUtil.nvlEmpty(nttInfo.get("aditCol9") + "").equals("")) {
					String notcieAddSysId = nttInfo.get("aditCol9") + "";
					String notcieAddSysIdArr[] = new String[1];
					if (notcieAddSysId.indexOf(",") > 0) {
						notcieAddSysIdArr = notcieAddSysId.split(",");
						nttInfo.put("notcieAddSysIdArr", notcieAddSysIdArr);
					} else {
						notcieAddSysIdArr[0] = nttInfo.get("aditCol9") + "";
						nttInfo.put("notcieAddSysIdArr", notcieAddSysIdArr);
					}
				}
				if (!AddonUtil.nvlEmpty(nttInfo.get("aditCol10") + "").equals("")) {
					String notcieDelSysId = nttInfo.get("aditCol10") + "";
					String notcieDelSysIdArr[] = new String[1];
					if (notcieDelSysId.indexOf(",") > 0) {
						notcieDelSysIdArr = notcieDelSysId.split(",");
						nttInfo.put("notcieDelSysIdArr", notcieDelSysIdArr);
					} else {
						notcieDelSysIdArr[0] = nttInfo.get("aditCol10") + "";
						nttInfo.put("notcieDelSysIdArr", notcieDelSysIdArr);
					}
				}
				
				List selectNoticeBbsList = commonService.selectList("sch_bm_bbs.selectNoticeBbsList", nttInfo);
				/* 공지기간 데이터 보정 */
				String noticeBeginDt = AddonUtil.nvlEmpty(nttInfo.get("noticeBeginDt") + "");
				String noticeEndDt = AddonUtil.nvlEmpty(nttInfo.get("noticeEndDt") + "");

				if (!noticeBeginDt.equals("") && !noticeEndDt.equals("")) {

					SimpleDateFormat transFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
					Date noticeBeginDt2 = transFormat.parse(noticeBeginDt);
					Date noticeEndDt2 = transFormat.parse(noticeEndDt);
					nttInfo.put("noticeBeginDt", transFormat.format(noticeBeginDt2));
					nttInfo.put("noticeEndDt", transFormat.format(noticeEndDt2));

				}
				if (selectNoticeBbsList.size() > 0) {
					nttInfo.put("noticeAt", "Y");

					// 재등록 (기존 등록되어 있는 게시물 삭제)
					if (!AddonUtil.nvlEmpty(nttInfo.get("noticeUpperSn") + "").equals("")) {
						// 삭제하고 재등록
						commonService.deleteQuery("sch_na_ntt.deleteNttNotice", nttInfo);
						// ajax 결과값 설정
						commonMap.put("result", "R");
					} else {
						// 등록
						nttInfo.put("noticeUpperSn", nttInfo.get("nttSn"));
						nttInfo.put("noticeAt", "N");

						List nttNoticeList = commonService.selectList("sch_na_ntt.selectNttNotice", nttInfo);
						if (nttNoticeList.size() > 0) {
							// 중복 방지
							commonService.deleteQuery("sch_na_ntt.deleteNttNotice", nttInfo);
						}
						commonService.updateQuery("sch_na_ntt.updateNttInfo", nttInfo);
						commonMap.put("result", "Y");
					}
					nttInfo.put("noticeUpperSn", nttInfo.get("nttSn"));

					nttInfo.put("noticeTrgetSe", "");
					nttInfo.put("noticeApplcArea", "");
					StringBuffer insertBbsid = new StringBuffer();
					
					for (int i = 0; i < selectNoticeBbsList.size(); i++) {
						tempMap = (Map<String, String>) selectNoticeBbsList.get(i);
						nttInfo.put("noticeAt", "Y");
						String insertBbs = String.valueOf(tempMap.get("bbsId"));
						nttInfo.put("bbsId", tempMap.get("bbsId"));
						// 중복으로 들어가지 않도록 게시판 중복검사
						if (insertBbsid.indexOf(","+insertBbs+",") == -1) {  
							// 신규 게시물 시퀀스 조회
							Object newNttSn = commonService.selectObject("sch_na_ntt.selectSeqNttSn", commonMap.getMap());
							nttInfo.put("nttSn", newNttSn);

							// 게시물등록
							commonService.insertQuery("sch_na_ntt.insertNttInfo", nttInfo);
							insertBbsid.append(nttInfo.get("bbsId") + ",");
						}
					}
				} else {
					commonMap.put("result", "N");
				}
			} else {
				commonMap.put("result", "X");
			}

		} catch (IOException e) {
			log.debug(" NANttController[insertNttNoticeWdtb] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" NANttController[insertNttNoticeWdtb] SQLException : " + e.getMessage());
		} catch (ParseException e) {
			log.debug(" NANttController[insertNttNoticeWdtb] ParseException : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug("NANttController[insertNttNoticeWdtb] IOException : " + e.getMessage());
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	public void NttNoticeRtrvl(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		try {
			// 사용자 정보 체크
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

			// 게시물정보
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", commonMap.getMap());

			if (nttInfo.get("noticeUpperSn") != null && userInfo != null) {

				// 회수시 해당 게시물 삭제
				commonService.deleteQuery("sch_na_ntt.deleteNttNotice", nttInfo);

				/* 공지기간 데이터 보정 */
				String noticeBeginDt = AddonUtil.nvlEmpty(nttInfo.get("noticeBeginDt") + "");
				String noticeEndDt = AddonUtil.nvlEmpty(nttInfo.get("noticeEndDt") + "");

				if (!noticeBeginDt.equals("") && !noticeEndDt.equals("")) {

					SimpleDateFormat transFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
					Date noticeBeginDt2 = transFormat.parse(noticeBeginDt);
					Date noticeEndDt2 = transFormat.parse(noticeEndDt);
					nttInfo.put("noticeBeginDt", transFormat.format(noticeBeginDt2));
					nttInfo.put("noticeEndDt", transFormat.format(noticeEndDt2));

				}

				// 회수후 업데이트
				nttInfo.put("noticeUpperSn", "");
				commonService.updateQuery("sch_na_ntt.updateNttInfo", nttInfo);

				commonMap.put("result", "Y");
			} else {
				commonMap.put("result", "N");
			}

		} catch (IOException e) {
			log.debug(" NANttController[NttNoticeRtrvl] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" NANttController[NttNoticeRtrvl] SQLException : " + e.getMessage());
		} catch (ParseException e) {
			log.debug(" NANttController[NttNoticeRtrvl] ParseException : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug("NANttController[NttNoticeRtrvl] IOException : " + e.getMessage());
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	public void nttDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws FileNotFoundException {

		/*
		 * 파일경로 : filePath 파일이름 : fileName
		 */
		String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/help/helpNtt.xlsx"), "");
		
		String fileName = "helpNttList.xlsx";
		List<Map<String, String>> nttList = null;
		String stsfdgUseAt = "N";
		try {
			//260408 서경미 주무관 요청으로 만족도 관리중인 게시판은 엑셀다운로드에도 표시되도록 수정
			//게시판 정보 조회
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", commonMap.getMap());
			if(bbsInfo.get("stsfdgUseAt") != null && "Y".equals(bbsInfo.get("stsfdgUseAt"))) {
				nttList = commonService.selectList("sch_na_ntt.helpNttCsnstList", commonMap.getMap()); 
				filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/help/helpNttCsnst.xlsx"), "");
				fileName = "helpNttCsnst.xlsx";
				stsfdgUseAt = "Y";
			}else {
				nttList = commonService.selectList("sch_na_ntt.helpNttList", commonMap.getMap());
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "downloadHelpNttFile");
		}
		File file = new File(filePath);
		// 연혁 데이터 존재할때
		if (nttList != null) {
			try (FileInputStream fileIn = new FileInputStream(filePath);
				 XSSFWorkbook workbook = new XSSFWorkbook(fileIn)) {
				// 워크시트 생성
				XSSFSheet sheet = workbook.getSheetAt(0);
				// 행 생성
				XSSFRow row;
				// 셀 생성
				XSSFCell cell;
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
				cellStyle0.setWrapText(true);
				for (int i = 0; i < nttList.size(); i++) {

					row = sheet.createRow(i + 1);// 다음 열을 만들어서

					cell = row.createCell(0);// 열의 첫번쨰 칸을 넣고
					String nttSn = String.valueOf(nttList.get(i).get("nttSn"));
					cell.setCellValue(nttSn);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(1);
					String nttSj = AddonUtil.nvlEmpty(nttList.get(i).get("nttSj"));
					cell.setCellValue(nttSj);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(2);
					String regNm = AddonUtil.nvlEmpty(nttList.get(i).get("regNm"));
					cell.setCellValue(regNm);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(3);
					String regDt = AddonUtil.nvlEmpty(nttList.get(i).get("regDate"));
					cell.setCellValue(regDt);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(4);
					String comptDt = AddonUtil.nvlEmpty(nttList.get(i).get("comptDt"));
					cell.setCellValue(comptDt);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(5);
					String nttSttus = AddonUtil.nvlEmpty(nttList.get(i).get("nttSttus"));
					cell.setCellValue(nttSttus);
					cell.setCellStyle(cellStyle0);
					//260408 만족도조사 게시판 다운로드 
					if("Y".equals(stsfdgUseAt)) {
						cell = row.createCell(6);
						Object score5 = nttList.get(i).get("score5");
						cell.setCellValue((score5 == null) ? "" : String.valueOf(score5));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(7);
						Object score4 = nttList.get(i).get("score4");
						cell.setCellValue((score5 == null) ? "" : String.valueOf(score4));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(8);
						Object score3 = nttList.get(i).get("score3");
						cell.setCellValue((score3 == null) ? "" : String.valueOf(score3));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(9);
						Object score2 = nttList.get(i).get("score2");
						cell.setCellValue((score2 == null) ? "" : String.valueOf(score2));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(10);
						Object score1 = nttList.get(i).get("score1");
						cell.setCellValue((score1 == null) ? "" : String.valueOf(score1));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(11);
						Object totalCnt = nttList.get(i).get("totalCnt");
						cell.setCellValue((totalCnt == null) ? "" : String.valueOf(totalCnt));
						cell.setCellStyle(cellStyle0);
						
						cell = row.createCell(12);
						String avgScore = AddonUtil.nvlEmpty(nttList.get(i).get("avgScore"));
						cell.setCellValue(avgScore);
						cell.setCellStyle(cellStyle0);
					}
				}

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
					response.setHeader("Content-Disposition", "attachment; filename="
							+ URLEncoder.encode(docName, "UTF-8").replaceAll("\\+", "%20") + ";");

					if (web.contains("Firefox")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (web.contains("Opera")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (header.contains("Chrome")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					}

					String mimetype = "application/vnd.ms-excel";

					response.setContentType(mimetype);

					OutputStream outputStream = response.getOutputStream();

					workbook.write(outputStream);
					workbook.close();

					outputStream.flush();
					outputStream.close();
				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "downloadHelpNttFile");
				}

			} catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "downloadHelpNttFile");
			} catch (Exception e) {
				CommonLog.debug(e, this.getClass(), "downloadHelpNttFile");
			}
		} else {
			// 데이터가 없을때

			if (!"".equals(filePath)) {
				String mimetype = "application/octet-stream";

				response.setContentType(mimetype);

				OutputStream out = null;
				FileInputStream fis = null;

				try {

					setDisposition(fileName, request, response);
					out = response.getOutputStream();
					fis = new FileInputStream(filePath);
					FileCopyUtils.copy(fis, out);

				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "downloadHelpNttFile");
				} finally {

					if (fis != null) {
						try {
							fis.close();
							out.flush();
						} catch (IOException e) {
							log.error(e.getMessage());
						}
					}

				}

			} else {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

		}

	}


	/**
	 * 게시물 첨부파일 다운로드 경로 전달 (사이냅 전용)
	 */
	@SuppressWarnings({ "unchecked", "rawtypes", "unused" })
	public void nttFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		String msg = "";
		String filePath = "";
		String resultAt = "N";
		String urlPath = (String)request.getServerName();

		//http로 일단 변경. 추후 인프라쪽에서 https 사용하라고 하면 변경 예정
		//urlPath = "https://" + urlPath;
		urlPath = "http://" + urlPath;
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			String fileKey = Objects.toString(paramMap.get("fileKey"), "");
			if ("".equals(fileKey)) {
				msg = "유효하지 않은 요청입니다.";
				return;
			}
			String fileSn = CommonUtil.decryptAes(fileKey);
			paramMap.put("fileSn", fileSn);

			Map<String, Object> fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
			if (fileInfo == null) {
				msg = "유효하지 않은 요청입니다.";
				return;
			}

			// 파일경로 : filePath 파일이름 : fileName
			String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("flpth"));
			filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + flpth, "");
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			File file = new File(filePath);
			if (!file.exists()) {
				msg = "존재하지 않는 파일입니다.";
				return;
			}

			//게시물 체크
			Map nttRdcntMap = new HashMap();
			nttRdcntMap.put("bbsId", Objects.toString(fileInfo.get("bbsId"),""));
			nttRdcntMap.put("nttSn", Objects.toString(fileInfo.get("nttSn"),""));
			Map<String, Object> bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", nttRdcntMap);
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				msg = "삭제된 게시판입니다.";
				return;
			}

			String sysId = Objects.toString(bbsInfo.get("sysId"),"");
			nttRdcntMap.put("sysId", sysId);
			nttRdcntMap.put("bbsSysId", Objects.toString(paramMap.get("bbsSysId"),""));
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);

			//첨부파일 권한체크(해당 게시판의 읽기권한으로 체크)
			boolean chkAuth = chkAuthFileDwld(request, nttRdcntMap, sysId);
			if(chkAuth) {
				resultAt = "Y";
			}else{
				msg = "첨부파일 다운로드 권한이 없습니다.";
				return;
			}
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[nttFileCheckForSynap] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			retMap.put("urlPath",urlPath);
			retMap.put("msg",msg);
			retMap.put("resultAt",resultAt);
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			if ( out != null ) {
				out.flush();
				out.close();
			}
		}

	}


	/**
	 * 첨부파일 다운로드시 권한 체크
	 * @param request
	 * @param tmpMap
	 * @param bbsInfo
	 * @param userInfo
	 * @param sysId
	 * @return
	 */
	protected boolean chkAuthFileDwld(HttpServletRequest request, Map tmpMap, String sysId) {
		boolean chkAuth = true;

		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		try {
			String msg = "";
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", tmpMap);
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", tmpMap);
			if(!Objects.toString(bbsAuth.get("readngAuthor"),"").equals("common=0")){

				// 시스템 정보
				Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);

				// 게시물 정보
				Map<String, Object> nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", tmpMap);

				// 게시판 용도 조회
				String bbsPrpos = Objects.toString(bbsInfo.get("bbsPrpos"),"");

				// 글열람 권한
				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "readngAuthor", bbsPrpos, request)) {
					chkAuth = false;
				}

				if(nttInfo != null) {
					// 비밀글 체크 ( 민원게시판인 경우, 모든 게시물 비밀글로 체크 )
					if ( Objects.toString(nttInfo.get("secretAt"),"").equals("Y") || Objects.toString(bbsInfo.get("cvplAt"),"").equals("Y")) {
						if ( !CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "secretAuthor",bbsPrpos, request) ) {
							if(!Objects.toString(nttInfo.get("noticeAt"),"").equals("Y")) {
								if ( userInfo == null || !Objects.toString(userInfo.get("mberId"),"").equals(Objects.toString(nttInfo.get("regId"),""))) {
									chkAuth = false;
								}else {
									chkAuth = true;
								}
							}
						}
					}

					// 비공개 체크
					if (Objects.toString(bbsInfo.get("clsdrUseAt"),"").equals("Y") && Objects.toString(nttInfo.get("clsdrAt"),"").equals("Y")) {
						if (userInfo != null) {
							if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
								if (!Objects.toString(userInfo.get("mberId"),"").equals(nttInfo.get("regId"))) {
									chkAuth = false;
								}else {
									chkAuth = true;
								}
							}
						} else {
							chkAuth = false;
						}
					}
				}
			}
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[chkAuthFileDwld] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return chkAuth;
	}

	
	//만족도 평가 등록
	@Override
	public void insertCsnstNttInfo(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {
		
		PrintWriter out = null;
		int retInt = 0;
		
		try {

			
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
 			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			
			// 필수값 체크
			if(userInfo == null || userInfo.isEmpty() || paramMap.get("nttSn") == null || paramMap.get("sysId") == null){
				retInt = 3;
			} else {
				HttpSession session = request.getSession();	
				// 기타정보등록
				paramMap.put("regNm", userInfo.get("mberNm"));
				paramMap.put("regId", userInfo.get("mberId"));
				paramMap.put("regIpAddr", CommonUtil.getPublicIpByUser(request));
				
				// 등록여부 확인
				int resultCnt = 0;
				resultCnt = (int)commonService.selectObject("sch_bc_csnst.selectCsnstBbsExistYn", paramMap.getMap());
				if(resultCnt > 0){
					retInt = 2;
				} else {
					retInt = commonService.insertQuery("sch_bc_csnst.insertCsnstNttInfo", paramMap.getMap());
				}
			}
			
			Gson gson = new Gson();
			String json = gson.toJson(retInt);
			out.print(json);
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertCsnstNttInfo");
		}  finally {
			out.flush();
			out.close();
		}
		
	}
	

}
