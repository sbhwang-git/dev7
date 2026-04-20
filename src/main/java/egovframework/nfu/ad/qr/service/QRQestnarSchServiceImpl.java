package egovframework.nfu.ad.qr.service;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.ad.qr.web.QRQestnarController;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("qRQestnarSchService")
public class QRQestnarSchServiceImpl implements QRQestnarSchService{

	private static final Logger log = Logger.getLogger(QRQestnarController.class);

	@Resource(name = "commonService")
	private CommonService commonService;


 // 게시물 작성페이지
	public String insertQrPage2(String sysId,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap) {
		String content = "qestnarInsert"; // 이용자 설문 페이지
		try {
			SimpleDateFormat format = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
			Date startDate = format.parse("2024/11/12 00:00:00");
			Date startDate2 = format.parse("2024/11/22 18:00:00");
			Date endde2 = format.parse(AddonUtil.getDateTime1());
			
			
			int compare = startDate.compareTo(endde2);
			int compare2 = startDate2.compareTo(endde2);
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			if(userInfo != null){// 로그인정보 확인
				if (!CommonAuth.hasSuperAuth(userInfo) ) { // 총관리자인지 확인
					if(compare > 0 || compare2 == -1){ // 총관리자가 아닐때 + 현재 날짜가 설문 기간인지 확인
						return CommonUtil.alertException(response, "학교홈페이지 만족도 조사 기간이 아닙니다.\n*조사 기간: 2024. 11. 14.(화) ~ 11. 22.(수)","/"+sysId+"/main.do"); // 설문 기간이 아닐땐 메인으로 리턴
					}else{ // 설문 기간에 해당될 때
						commonMap.put("mberId", userInfo.get("mberId")); // 세션 아이디 저장
						commonMap.put("year",CommonUtil.getYear()); // 년도 저장
						int selectQestnarCnt = (int) commonService.selectObject("sch_qr_qestnar.selectQestnarCnt",commonMap.getMap()); // 이미 같은 아이디로 설문한 적이 있는지 확인
						if(selectQestnarCnt > 0){
							return CommonUtil.alertException(response, "만족도 조사를 참여한 회원입니다.","/"+sysId+"/main.do"); // 이미 같은 아이디로 설문 한 적이 있을때
						}
						if(CommonAuth.hasHomeSuperAuth(userInfo,sysId)){ //같은 아이디로 신청한 적이 없을 때 + sysId에 대한 관리자 권한이 있을때
							content="qestnarInsert2"; // 관리자 설문 페이지
						}
					}
					//총관리자 
				}else{
					String ty = AddonUtil.nvlEmpty(""+commonMap.get("ty"));
					if(ty.equals("A")){ // 총관리자가 이용자 페이지 확인을 하고 싶을 떈 파라미터에 ty=A 입력
						content = "qestnarInsert"; // 이용자 설문 페이지
					}else{
						content = "qestnarInsert2"; // 관리자 설문 페이지
					}
				}
			}else{
				return CommonUtil.alertException(response, "로그인정보가 없습니다.\n로그인 후 만족도 조사가 가능합니다.","/"+sysId+"/main.do");
			}
		}catch (NullPointerException e) {
			log.debug(" QRQestnarController[insertQrPage2] NullPointerException : " + e.getMessage());
		}catch (Exception e) {
			log.debug(" QRQestnarController[insertQrPage2] Exception : " + e.getMessage());
		}
		return "nfu/sch/ad/qr/jsp/"+content;
	}
	
	
 // 게시물 작성페이지
	public String insertQrPage(HttpServletRequest request, HttpServletResponse response) throws Exception {
									   
		SimpleDateFormat format = new SimpleDateFormat("yyyy/MM/dd");
		Date startDate = format.parse("2024/11/12 00:00:00");
		Date startDate2 = format.parse("2024/11/23 00:00:00");
		Date endde2 = format.parse(CommonUtil.getDate());
		
		
		int compare = startDate.compareTo(endde2);
		int compare2 = startDate2.compareTo(endde2);
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "help");
		if (!CommonAuth.hasSuperAuth(userInfo) || userInfo == null) {
			if(compare > 0 || compare2 == -1){
				return CommonUtil.alertException(response, "학교홈페이지 관리자 만족도 조사 기간이 아닙니다. \n2020. 11. 16.(월)부터 이용가능합니다. \n*조사 기간: 2020. 11. 16.(월) ~ 11. 25.(수)");
			}
		}
		return "nfu/sch/ad/qr/jsp/qestnarInsert2";
	}
	
	
	
	
	
	// 설문조사 등록
	public String insertQrInfo2(String sysId,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
		
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		String retunPage = "";
		if(userInfo != null){
			commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
			commonMap.put("mberId", userInfo.get("mberId"));
		
			commonMap.put("year",CommonUtil.getYear()); // 년도 저장
			int selectQestnarCnt = (int) commonService.selectObject("sch_qr_qestnar.selectQestnarCnt",commonMap.getMap()); // 이미 같은 아이디로 설문한 적이 있는지 확인
			if(selectQestnarCnt > 0){
				return CommonUtil.alertException(response, "만족도 조사를 참여한 회원입니다.","/"+sysId+"/main.do"); // 이미 같은 아이디로 설문 한 적이 있을때
			}
			
			
			String ty = AddonUtil.nvlEmpty(""+commonMap.get("qestTy"));
			if(ty.equals("user")){
				String agree = AddonUtil.nvlEmpty(""+commonMap.get("agreAt"));
				String phoneNum = Objects.toString(commonMap.get("phoneNum"),"");	
				if("Y".equals(agree)) {
					if(phoneNum.isEmpty()) {
						return CommonUtil.alertException(response, "휴대폰 번호가 입력되지 않았습니다. 다시 시도해주세요.");
					}
					else {
						CommonMap tmpMap = new CommonMap();
						tmpMap.put("phoneNum",phoneNum);
						int selectQestnarCntByPN = (int) commonService.selectObject("sch_qr_qestnar.selectQestnarCntByPN",tmpMap.getMap()); // 이미 같은 휴대폰번호로 설문한 적이 있는지 확인
						if(selectQestnarCntByPN > 0) {
							return CommonUtil.alertException(response, "이미 만족도 조사를 참여한 휴대폰번호입니다.");
						}
					}
				}
				commonMap.put("etc9",agree);
				commonMap.put("etc10",phoneNum);
				
				commonMap.put("answer5", commonMap.getArrToStr("answer5"));
				retunPage = "nfu/sch/ad/qr/jsp/qestnarResult";
			}else{
				commonMap.put("answer6", commonMap.getArrToStr("answer6"));
				commonMap.put("answer9", commonMap.getArrToStr("answer9"));
				commonMap.put("answer12", commonMap.getArrToStr("answer12"));
				retunPage = "nfu/sch/ad/qr/jsp/qestnarResult2";
			}
			commonService.insertQuery("sch_qr_qestnar.insertQestnar", commonMap.getMap());
		}else{
			return CommonUtil.alertException(response, "로그인정보가 없습니다.\n로그인 후 만족도 조사가 가능합니다.");
		}
		return retunPage;
	}
	
}

