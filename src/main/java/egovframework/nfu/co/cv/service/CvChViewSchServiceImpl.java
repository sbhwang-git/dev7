package egovframework.nfu.co.cv.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.co.cv.web.CvChViewController;
import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CvChViewSchService")
public class CvChViewSchServiceImpl extends EgovAbstractServiceImpl implements CvChViewSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;

    @Autowired
    private CommonMenuAccess commonMenuAccess;


    private static String accessMenuTy = "CLASHMPG";
    
    public List selectAutoGradeViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List result=null;
        try {
            // 현재 년도 입력
            commonMap.put("srchClasYear",getSrchClasYear(""+commonMap.get("srchClasYear")));
            // 홈페이지 구분코드입력
            String clasTy = CvChViewController.getClasTy("clas");
            commonMap.put("clasTy", clasTy);
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 학급홈페이지리스트(학년자동조회시사용) 획득
            result = commonService.selectList("sch_cl_clas.selectAutoClasHmpgGradeList", commonMap.getMap());
        } catch (IOException | SQLException e) {
        	log.debug(this.getClass().getName() + "[selectAutoGradeViewList] " + e.getClass().getName() + " " + e.getMessage());
        }
        return result;
    }
    
    /**
     * 학교조회년도 보정 *AddonCommon*
     * @param srchClasYear
     * @return
     */
    protected String getSrchClasYear(String srchClasYear)  {
        // 현재 년도 입력
        if (AddonUtil.nvlEmpty(srchClasYear).equals("")) {
            String year = CommonUtil.getYear();
            // 매해 1,2월의 경우 지난년도의 학급이 유지됨으로 자동변경
            if(AddonUtil.find(CommonUtil.getMonth(),"/01") || AddonUtil.find(CommonUtil.getMonth(),"/02")){
                year = ""+(Integer.parseInt(year)-1);
            }
            srchClasYear =  year;
        }
        return srchClasYear;
    }
    
    public List selectAutoClassViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List result=null;
        try {
            // 현재 년도 입력
            commonMap.put("srchClasYear",getSrchClasYear(""+commonMap.get("srchClasYear")));
            // 홈페이지 구분코드입력
            String clasTy = CvChViewController.getClasTy("clas");
            commonMap.put("clasTy", clasTy);
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 학급구분코드 입력
            commonMap.put("srchGradeCode", AddonUtil.nvlEmpty(""+commonMap.get("srchGradeCode")));
            // 학급홈페이지리스트(학급자동조회시사용) 획득
            result = commonService.selectList("sch_cl_clas.selectAutoClasHmpgClassList", commonMap.getMap());
        } catch (IOException | SQLException e) {
        	log.debug(this.getClass().getName() + "[selectAutoClassViewList] " + e.getClass().getName() + " " + e.getMessage());
        }
        return result;
    }
    
    public List selectAutoChViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List result=null;
        try {
        	
        	String year = getSrchClasYear(""+commonMap.get("srchClasYear"));
            // 현재 년도 입력
            commonMap.put("srchClasYear",year);
            // 홈페이지 구분코드입력
            String clasTy = CvChViewController.getClasTy("clas");
            commonMap.put("clasTy", clasTy);
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 학급홈페이지 특정공지타입 획득 (N:공지사항, H:가정통신문, D:알림장)
            commonMap.put("noticeSe", "D");
            // 학급홈페이지리스트(알림장자동조회시사용) 획득
            result = commonService.selectList("sch_cl_clas.selectAutoClasHmpgList", commonMap.getMap());
            for(int i=0; i<result.size(); i++){
                Map resultVO = (Map)result.get(i);
                resultVO.put("clasSaveKey", CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+resultVO.get("clasHmpgId"))+"_gnscho#ol"+year+"_"+AddonUtil.nvlEmpty(""+resultVO.get("clasTmplatId"))+"_gnscho#ol"+year+"_"+AddonUtil.nvlEmpty(""+resultVO.get("clasBbsId"))));
            }
        } catch (IOException | SQLException e) {
        	log.debug(this.getClass().getName() + "[selectAutoChViewList] " + e.getClass().getName() + " " + e.getMessage());
        }
        return result;
    }
    
    public String selectChViewList( @PathVariable("ctx") String sysID,@PathVariable("clas") String clas,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            // 메뉴 접근권한 체크
            if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
                return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");

            } else {
                //회원 정보 획득
                Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
                /*
			    if ( mberInfo == null ) {
			    	return CommonUtil.alertException(response, "로그인을 해주세요.");

			    } else {
                 */
                // 관리자 권한 체크
                if (SystemSchSessionInfo.getSessionUserInfo(request, "apple") != null) {
                    commonMap.put("accesAt", "Y");

                } else {
                    // 회원 구분 체크
                    if (mberInfo == null || (mberInfo != null && mberInfo.get("mberTy") == null)) {
                        commonMap.put("accesAt", "N");

                    } else {

                        // 사용자 구분 체크 ( 학생 학부모 체크 )
                        int mberTy = Integer.parseInt(mberInfo.get("mberTy").toString());
                        if (mberTy != 5 && mberTy != 7) {
                            commonMap.put("accesAt", "Y");

                        } else {
                            commonMap.put("accesAt", "N");
                        }

                    }
                }
                //}

                // 선택된 연도 또는 기본연도 정보입력
                commonMap.put("srchClasYear",getSrchClasYear(""+commonMap.get("srchClasYear")));

                // 홈페이지 구분코드입력
                String clasTy = CvChViewController.getClasTy(clas);
                commonMap.put("clasTy", clasTy);
                
                // 운영중인것만 표기
                commonMap.put("srchOperAt", "O");
                
                //학년코드 조회
			    commonMap.put("cmmnCode", "clasGradeCode");
			    
			    
			    List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
			    model.addAttribute("gradeList", gradeList);
			    
			    
                // 학급홈페이지 리스트 조회
			    commonMap.put("srchClasCodeExcp", "Y");
                commonMap.put("sysId", sysID);
                List clasHmpgList = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                
                // 분교리스트 따로 조회
                commonMap.put("srchClasCodeExcp", "");
                commonMap.put("srchClasCode", "c08");

                List clasHmpgList2 = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                
                commonMap.put("srchClasSpCode", "Y");
                commonMap.put("srchClasCode", "");
                List clasHmpgList3 = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                
                // 학급홈페이지 년도별 리스트 조회
                List clasYearList = commonService.selectList("sch_cv_clashmpg.selectClasYearList", commonMap.getMap());
                Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
                // 학급홈페이지 설정연도 조회시 학급홈페이지 삭제로 인한 홈페이지 리스트가 존재하지 않게 되는 경우에 재조회
                if(clasHmpgList.size() == 0 && clasHmpgList2.size() == 0 && clasHmpgList3.size() == 0){
                	// 선택된 연도 또는 기본연도 정보입력의 학급홈페이지가 존재하지 않는 경우 해당연도를 가장 최근연도로 보정하여 재조회
                	String transSrchClasYear = "";
                	for(int i=0; i<clasYearList.size(); i++){
                		if(i == clasYearList.size()-1){
                			EgovMap clasYearInfo = (EgovMap)clasYearList.get(i);
                			transSrchClasYear = ""+clasYearInfo.get("clasYear").toString();
                		}
                	}
                    commonMap.put("srchClasYear",getSrchClasYear(transSrchClasYear));
                    commonMap.put("srchClasSpCode", "");
                    // 학급홈페이지 리스트 조회
    			    commonMap.put("srchClasCodeExcp", "Y");
                    commonMap.put("sysId", sysID);
                    clasHmpgList = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                    
                    // 분교리스트 따로 조회
                    commonMap.put("srchClasCodeExcp", "");
                    commonMap.put("srchClasCode", "c08");
                    clasHmpgList2 = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                    
                    commonMap.put("srchClasSpCode", "Y");
                    commonMap.put("srchClasCode", "");
                    clasHmpgList3 = commonService.selectList("sch_cl_clas.selectClasHmpgList", commonMap.getMap());
                    
                	clasYearList = commonService.selectList("sch_cv_clashmpg.selectClasYearList", commonMap.getMap());
                }
                // 학급홈페이지 리스트,학급홈페이지 년도별 조회최종본 전달
                model.addAttribute("clasHmpgList", clasHmpgList);
                model.addAttribute("clasHmpgList2", clasHmpgList2);
                model.addAttribute("clasHmpgList3", clasHmpgList3);
                model.addAttribute("clasYearList", clasYearList);
                model.addAttribute("sysInfo", sysInfo);
                

            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectChViewList");
        }

        model.addAttribute("cvMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/cv/cvHmpgList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String insertClasHmpgPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //회원 정보 획득
            Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

            if ( mberInfo != null ) {

                //현재 년도 입력
                if ( commonMap.get("clasYear") == null ) {
                    String year = CommonUtil.getYear();
                    commonMap.put("clasYear",year);
                }

                //학년코드 조회
                commonMap.put("cmmnCode", "clasGradeCode");
                List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                model.addAttribute("gradeList", gradeList);

                //학급홈페이지 템플릿 조회
                commonMap.put("cmmnCode", "chTmplate");
                List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                model.addAttribute("tmplatList", tmplatList);

            } else {
                return CommonUtil.alertException(response, "로그인 정보가 없습니다\n로그인을 해주세요.");
            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "insertClasHmpgPage");
        }

        model.addAttribute("cvMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/cv/cvHmpgInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String selectCvHmpgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {

        String tmplatId = "";

        try {

            // 학급홈페이지 아이디, 년도 체크
            if ( commonMap.get("clasHmpgId") != null && commonMap.get("srchClasYear") != null ) {

                //회원 정보 획득 ( 가입 여부 및 권한 체크 목적 )
                Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

                /*
    		    if ( mberInfo == null ){
    		    	// 세션 회원정보가 없을 경우
    		    	return "nfu/sch/co/cv/notMberInfo";
    		    }
                 */

                //학급홈페이지 조회
                Map clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());

                //비회원 접속 여부체크
                if ( clasHmpgInfo.get("clasAccesAt") == null ) {
                    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");

                } else {
                    String clasAccesAt = (String)clasHmpgInfo.get("clasAccesAt");
                    // 학교 홈페이지 비회원 접속 x
                    if ( clasAccesAt.equals("N") ) {
                        if ( mberInfo == null && ( mberInfo != null && mberInfo.get("mberTy") == null )) {
                            return "nfu/sch/co/cv/notClasAuth";
                        }
                    }
                }
                model.addAttribute("clasHmpgInfo", clasHmpgInfo);
                model.addAttribute("cvMap", commonMap.getMap());

                //학급홈페이지 정보 저장
                HttpSession session = request.getSession();
                //session.setAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"), null );
                //session.setAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"), clasHmpgInfo );
                session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"), null );
                session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"), clasHmpgInfo );
                //학급홈페이지 아이디 검증 및 입력
                String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
                if(!nvlClasHmpgId.equals("")){
                    commonMap.put("clasHmpgId", nvlClasHmpgId);
                    request.setAttribute("clasHmpgId", nvlClasHmpgId);
                }

                //관리자 페이지 접속 여부 초기화
                session.setAttribute("clasAdminAt", null);

                //학급홈페이지 회원 여부 및 권한 체크
                commonMap.put("sysId", sysID);
                String mberId = "HOMEPAGE(ANY)";
                if(mberInfo != null){
                    mberId = AddonUtil.nvlEmpty(""+mberInfo.get("mberId"));
                }
                commonMap.put("clasMberId", mberId);
                Map chMberInfo = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());
                if ( chMberInfo != null){
                    model.addAttribute("chMberInfo", chMberInfo);
                    //session.setAttribute(session.getId()+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), null);
                    //session.setAttribute(session.getId()+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), chMberInfo);
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), null);
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), chMberInfo);

                } else {
                    //session.setAttribute(session.getId()+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), null);
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clasHmpgId"), null);
                    model.addAttribute("chMberInfo", null);
                }

                //학급홈페이지 타입 조회 ( 템플릿 아이디 조회 목적 )
                String hmpgTy = clasHmpgInfo.get("clasHmpgTy").toString();
                //학교홈페이지 관리권한자는 링크로 변경한 학급도 관리목적을 위해 접근가능하도록 허용
                loLoginVO mberInfo_admin = (loLoginVO)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch");
                //홈페이지 관리자 권한 체크
                if ( hmpgTy.equals("H") || (mberInfo_admin != null && CommonAuth.hasHomeAdminAuth(loLoginVO.transLoginVO(mberInfo_admin), sysID))){

                    //학급홈페이지 템플릿 아이디 추출
                    tmplatId = clasHmpgInfo.get("clasTmplatId").toString();

                    //학급홈페이지 게시판 조회
                    List chBbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", commonMap.getMap());
                    if ( chBbsList.size() > 0 ){
                        // 학급홈페이지 카테고리 ( 메뉴  )
                        model.addAttribute("chBbsList", chBbsList);
                        // 학급홈페이지 게시판 리스트 세션 저장 : LEFT 메뉴 호출  목적
                        session.setAttribute("chBbsList", chBbsList);

                        /**게시물 미니리스트 설정*/
                        for ( int cb = 0 ; cb < chBbsList.size() ; cb++ ) {
                            Map chBbsMap = (Map) chBbsList.get(cb);
                            if ( chBbsMap.get("clasBbsLo") != null ) {
                                String clasBbsLo = chBbsMap.get("clasBbsLo").toString();
                                String noticeSe = AddonUtil.nvlEmpty((String)chBbsMap.get("noticeSe"));
                                boolean noticeSeDCheck = false;
                                
                                if(!noticeSe.equals("") && noticeSe.equals("D")){
                                	noticeSeDCheck = true;
                                }
                                
                                // 미니리스트 1
                                if ( clasBbsLo.equals("1") ) {
                                    model.addAttribute("firstMiniNm", chBbsMap.get("bbsSj"));
                                    if(noticeSeDCheck){
                                    	model.addAttribute("firstBbsId", chBbsMap.get("bbsId")+"&Arim=Y");
                                    }else{
                                    	model.addAttribute("firstBbsId", chBbsMap.get("bbsId"));
                                    }
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 6);
                                    List firstMiniList = commonService.selectList("sch_na_ntt.selectNttNormalMiniList", commonMap.getMap());
                                    model.addAttribute("firstMiniList", firstMiniList);

                                    // 미니리스트 2
                                } else if ( clasBbsLo.equals("2") ) {
                                    model.addAttribute("secondMiniNm", chBbsMap.get("bbsSj"));
                                    if(noticeSeDCheck){
                                    	model.addAttribute("secondBbsId", chBbsMap.get("bbsId")+"&Arim=Y");
                                    }else{
                                    	model.addAttribute("secondBbsId", chBbsMap.get("bbsId"));
                                    }
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 6);
                                    List secondMiniList = commonService.selectList("sch_na_ntt.selectNttNormalMiniList", commonMap.getMap());
                                    model.addAttribute("secondMiniList", secondMiniList);

                                    // 미니리스트 3 ( 포토 갤러리 )
                                } else if ( clasBbsLo.equals("3") ) {
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 4);

                                    // 갤러리
                                    List thirdMiniList = null;
                                    if (chBbsMap.get("bbsTy").equals("GAL")) {
                                        thirdMiniList = commonService.selectList("sch_na_ntt.selectNttGalMiniList", commonMap.getMap());
                                        // 포토
                                    } else {
                                        thirdMiniList = commonService.selectList("sch_na_ntt.selectNttPicMiniList", commonMap.getMap());
                                    }
                                    model.addAttribute("thirdBbsId", chBbsMap.get("bbsId"));
                                    model.addAttribute("thirdMiniNm", chBbsMap.get("bbsSj"));
                                    model.addAttribute("thirdMiniList", thirdMiniList);

                                } 
                            }

                        } /**게시물 미니리스트 설정 종료*/
                    }else{
                        //게시판이 삭제되었을경우 세션을 지워야 메뉴에서 안보인다.
                        session.removeAttribute("chBbsList");
                    }

                    //학급홈페이지 이미지 아이디 추출
                    if ( clasHmpgInfo.get("clasImgId") != null) {
                        //메인이미지 정보 호출
                        commonMap.put("fileGrpKey", clasHmpgInfo.get("clasImgId"));
                        List clasImgInfo = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
                        if(clasImgInfo.size()>0){
                            clasHmpgInfo.put("clasImgInfo", clasImgInfo.get(0));
                        }
                    }

                    //급훈 필터 처리
                    String clasReprsnt = "";
                    if ( clasHmpgInfo.get("clasReprsnt") != null ) {
                        clasReprsnt = WebFilterUtil.getSecReverseTxt(clasHmpgInfo.get("clasReprsnt").toString());
                    }
                    clasHmpgInfo.put("clasReprsnt", clasReprsnt);

                    //시간표리스트
                    List clasSchdulList = commonService.selectList("sch_cv_clashmpg.selectChSchdulList", commonMap.getMap());
                    model.addAttribute("clasSchdulList", clasSchdulList);

                    //학급홈페이지 투표 조회
                    commonMap.put("sysId", commonMap.get("clasHmpgId"));
                    Map chVoteInfo  = commonService.selectMap("sch_vm_vote.selectVoteList", commonMap.getMap());
                    model.addAttribute("chVoteInfo", chVoteInfo);

                    if (chVoteInfo != null ) {
                        commonMap.put("voteNm", chVoteInfo.get("voteSn"));
                        //투표항목 조회
                        List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo", commonMap.getMap());
                        model.addAttribute("voteIteminfo", voteIteminfo);

                    }

                    // 학급홈페이지 승인대기자
                    CommonMap reqMap = new CommonMap();
                    reqMap.put("sysId",sysID);
                    reqMap.put("clasHmpgId",commonMap.get("clasHmpgId"));
      				Map clasCntInfo = commonService.selectMap("sch_lo_login.selectConfClasCnt", reqMap.getMap());
      				model.addAttribute("clasCntInfo", clasCntInfo);
      				 
                }else{
                	return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
                }

            } else {
                return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCvHmpgInfo");
        }
        return "nfu/sch/co/cv/tmplat/"+tmplatId+"/mainLayout";
    }
    
    public void selectChMberAuthor( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //학급홈페이지 정보 호출
            HttpSession session = request.getSession();
            //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
            Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
            if ( clasHmpgInfo != null ) {
                commonMap.put("sysId", clasHmpgInfo.get("sysId"));

                //학급홈페이지 아이디 검증 및 입력
                String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
                if(!nvlClasHmpgId.equals("")){
                    commonMap.put("clasHmpgId", nvlClasHmpgId);
                    request.setAttribute("clasHmpgId", nvlClasHmpgId);
                }

                //회원 정보 획득 ( 가입 여부 및 권한 체크 목적 )
                //Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
                Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clasHmpgId"));
                loLoginVO mberInfo_admin = (loLoginVO)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch");
                //홈페이지 관리자 권한 체크
                if (mberInfo_admin != null && CommonAuth.hasHomeAdminAuth(loLoginVO.transLoginVO(mberInfo_admin), sysID) ){
                    commonMap.put("accesAt","Y");
                    commonMap.put("resultAt", "Y");
                }else if( mberInfo != null ) {

                    commonMap.put("clasMberId", mberInfo.get("mberId"));
                    //학급홈페이지 회원 여부 및 권한 체크
                    Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", commonMap.getMap());

                    if ( chAuthor != null){

                        //학급홈페이지 회원 소유 권한 체크
                        if ( chAuthor.get("clasAuthorTy") != null){
                            String authorTy = chAuthor.get("clasAuthorTy").toString();

                            //학급홈페이지 관리자 or 운영자 접속 허용
                            if ( authorTy.equals("0") || authorTy.equals("1") ){
                                commonMap.put("accesAt","Y");

                            } else {
                                commonMap.put("accesAt","N");
                            }
                        }

                    } else { //학급홈페이지 회원정보가 없는 경우.
                        commonMap.put("accesAt","N");
                    }

                    //ajax 결과값 설정
                    commonMap.put("resultAt", "Y");

                } else {
                    // 비회원 접속 여부 체크
                    if ( clasHmpgInfo.get("clasAccesAt").equals("Y") ) {
                        commonMap.put("accesAt","N");

                    } else {
                        //ajax 결과값 설정
                        commonMap.put("resultAt", "Y");
                        commonMap.put("accesAt","N");
                    }
                }

            } else {
                //ajax 결과값 설정
                commonMap.put("resultAt", "N");
            }



        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectChMberAuthor");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "selectChMberAuthor");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
    
    public String selectCvHmpgManage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        HttpSession session = request.getSession();
        //if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) == null ) {
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) == null ) {
            return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");

        } else {

            //학급홈페이지 아이디 검증 및 입력
            String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
            if(!nvlClasHmpgId.equals("")){
                commonMap.put("clasHmpgId", nvlClasHmpgId);
                request.setAttribute("clasHmpgId", nvlClasHmpgId);
            }
            else {
            	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
            }

            //학급홈페이지 정보 호출
            //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
            Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
            model.addAttribute("chInfo", clasHmpgInfo);

            // 템플릿 아이디 체크
            String tmplatId = "";
            if ( clasHmpgInfo.get("clasTmplatId") == null) {
                return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");

            } else {
                tmplatId = (String) clasHmpgInfo.get("clasTmplatId");
            }
            
            try {
            	
    			CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
            	
            	commonMap.put("sysId", sysID);
                //학년코드 조회
                commonMap.put("cmmnCode", "clasGradeCode");
//                List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                List gradeList = commonService.selectList("sch_cl_clas.selectClasGradeCodeList", commonMap.getMap());
                model.addAttribute("gradeList", gradeList);
                
                //학급홈페이지 템플릿 조회
                commonMap.put("cmmnCode", "chTmplate");
                List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                model.addAttribute("tmplatList", tmplatList);
                
                commonMap.put("srchGradeCode",clasHmpgInfo.get("clasGradeCode"));
                commonMap.put("sysId", sysID);
                List deptList = commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap() );
                model.addAttribute("deptList", deptList);
                
            } catch (SQLException | IOException e) {
                CommonLog.debug(e, this.getClass(), "selectCvHmpgManage");
            }

            session.setAttribute("clasAdminAt", null);
            session.setAttribute("clasAdminAt", "Y");
            model.addAttribute("cvMap", commonMap.getMap());
            model.addAttribute("content", "nfu/sch/co/cv/cvHmpgInfo.jsp");
            return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
        }
    }
    
    public void selectCvClasAjaxList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List clasList = null;

        try {

            //학급리스트 조회 ( 학년 코드로 )
            clasList = commonService.selectList("sch_cl_clas.selectClasList", commonMap.getMap());
            commonMap.put("clasList", clasList);
    		commonMap.put("resultAt", "Y");

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCvClasAjaxList");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCvClasAjaxList");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
    
    public String selectCvTmplatView(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
        model.addAttribute("tmMap", commonMap.getMap());
        return "nfu/sch/ap/cl/viewTmplat";
    }
    
    public void insertCvClasHmpgInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //회원정보 설정
            Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

            if ( mberInfo != null ) {

                //최초 생성자 정보 입력
                commonMap.put("clasCreatUsid", ""+mberInfo.get("mberId"));
                commonMap.put("clasCreatUsnm", ""+mberInfo.get("mberNm"));
                commonMap.put("clasCreatUsip", CommonUtil.getPublicIpByUser(request));

                //학급홈페이지 년도
                commonMap.put("clasYear", CommonUtil.getYear());

                //비회원 접속여부 설정 ( 기본 : N )
                commonMap.put("clasAccesAt", "N");

                //학급홈페이지 운영상태 설정 ( 승인대기 상태 )
                commonMap.put("clasOperAt", "W");

                //학급홈페이지 타입 처리
                String hmpgTy = commonMap.get("clasHmpgTy").toString();

                //링크 인 경우 : L
                if ( hmpgTy.equals("L") ){
                	
                	String clasHmpgLink = commonMap.get("clasHmpgLink").toString();
                    if(clasHmpgLink != null){
                        //링크 주소 설정
                        String chLink = clasHmpgLink;
                        if(clasHmpgLink.indexOf("http://") < 0 && clasHmpgLink.indexOf("https://") < 0){
                        	chLink = "http://"+clasHmpgLink;
                        }
                        commonMap.put("clasHmpgLink", chLink);
                    }

                } else {
                    // 학급홈페이지 인 경우 : H
                    commonMap.put("clasHmpgLink", "");
                }

                //학급홈페이지 아이디 조회
                Map chIdInfo = commonService.selectMap("sch_cl_clas.selectChIdInfo", commonMap.getMap());

                //학급홈페이지 아이디 입력
                commonMap.put("clasHmpgId", chIdInfo.get("clasHmpgId"));

                //학년(유치원,특수학급,1~6학년) 선택 후, 반 직접입력 시 학급관리에 정보 등록
                if (!commonMap.get("clasGradeCode").toString().equals("99")  && commonMap.get("clasCode").toString().equals("etc")  ){

                    //학급 번호 조회
                    Map clasNoInfo = commonService.selectMap("sch_cl_clas.selectClasNoInfo", commonMap.getMap());
                    commonMap.put("clasNo",clasNoInfo.get("clasNo"));

                    //학급 코드 조합 ( 시스템 아이디_학년코드_학급번호 )
                    String clasCode = commonMap.get("sysId").toString()+"_"+commonMap.get("clasGradeCode").toString()+"_"+clasNoInfo.get("clasNo");
                    commonMap.put("clasCode", clasCode);
                    String clasTy = CvChViewController.getClasTy(""+commonMap.get("clasGradeCode"));
                    /*
					String clasTy = "";

					if (commonMap.get("clasGradeCode").toString().equals("0")){
						clasTy = "kndrgr";

					} else if ( commonMap.get("clasGradeCode").toString().equals("7")){
						clasTy = "special";

					} else {
						clasTy = "school";
					}
                     */
                    commonMap.put("clasTy", clasTy);
                    commonMap.put("clasNm",commonMap.get("clasHmpgNm"));

                    //학급관리 등록
                    commonService.insertQuery("sch_cl_clas.insertClasInfo", commonMap.getMap());

                    //학급홈페이지 등록
                    commonService.insertQuery("sch_cl_clas.insertClasHmpgInfo", commonMap.getMap());

                } else {

                    //학급홈페이지 등록
                    if ( commonMap.get("clasGradeCode").toString().equals("99") ){//기타(소모임) 등록인 경우
                        commonMap.put("clasCode","etc");
                    }
                    commonService.insertQuery("sch_cl_clas.insertClasHmpgInfo", commonMap.getMap());
                }

                //학급홈페이지 관리자 아이디 입력 ( 개설자가 학급홈페이지 관리자 )
                commonMap.put("clasMberId", mberInfo.get("mberId"));

                //학급홈페이지 회원 자동 승인
                commonMap.put("clasConfmAt", "Y");

                //학급홈페이지 관리자 Flag 등록 ( 0 : 관리자 )
                commonMap.put("clasAuthorTy",0);

                //승인자 정보 입력 ( 홈페이지 개설 시, 자동 승인)
                commonMap.put("clasConfmUsid", ""+mberInfo.get("mberId"));
                commonMap.put("clasConfmUsnm", ""+mberInfo.get("mberNm"));
                commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));

                //승인날짜 입력 (입력 날짜 )
                String date = CommonUtil.getDate();
                commonMap.put("clasConfmDt", date);

                //학급홈페이지 관리자(회원) 등록
                commonService.insertQuery("sch_cv_clashmpg.insertChMberInfo", commonMap.getMap());

                //ajax 결과 값 설정
                commonMap.put("resultAt", "Y");

            } else {

                //ajax 결과 값 설정
                commonMap.put("resultAt", "N");

            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "insertChMberInfo");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "insertChMberInfo");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
}
