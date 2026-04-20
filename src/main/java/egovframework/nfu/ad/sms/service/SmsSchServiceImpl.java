package egovframework.nfu.ad.sms.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.json.simple.JSONObject;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;

@Service("SmsSchService")
public class SmsSchServiceImpl extends EgovAbstractServiceImpl implements SmsSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonSchService")
	private CommonSchService commonSchService;
   			
	// NURI2 통합예약 자동발송 시 사용
	@SuppressWarnings({ "rawtypes", "unchecked" })
	public int nuri2SendSmsYeyak(Map commonmap) throws IOException, SQLException {
		
		int resultCnt = 0;
		
		try {
			if(commonmap.get("call_from") != null && !"".equals(commonmap.get("call_from"))) {
				byte[] bytes = Objects.toString(commonmap.get("sms_txt"),"").getBytes("EUC-KR");
				
				// 문자메세지 길이에 따라 SMS, LMS 세팅
				if(bytes.length > 90) {
					commonmap.put("msgType2", "MMS");	
		   			commonmap.put("sendMsgType2", "LMS");
				}else{
					commonmap.put("msgType2", "SMS");
		   			commonmap.put("sendMsgType2", "SMS");
				}
				
				commonmap.put("sendMsgType", "자동");
		        
				if(checkValidation(commonmap)){
					
					// 프로필 키 설정 (통합예약포털)
					commonmap.put("proKey", "0d2d7b586aba322d8f19da13651baf9917aba5b9");
					
					// 서브 아이디 설정 (통합예약포털)
					commonmap.put("subId", "cnehomepage");
					
					// 알림톡 전용 내용 JSON 변환
			        JSONObject jsonObject = new JSONObject();
			        jsonObject.put("text", commonmap.get("sms_txt"));
			        commonmap.put("smsTxtJson", jsonObject.toString());
					
					resultCnt = commonSchService.insertQuery("sch_sm_sms.insertNuri2SmsSendInfo", commonmap);
				}
			}
		} catch (SQLException e){
   			CommonLog.debug(e, this.getClass(), "nuri2SendSmsYeyak");
   		}catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "nuri2SendSmsYeyak");
		} 
		
		return resultCnt;
	}
	
	// NURI2 통합예약 외 누리집 자동발송 시 사용
	@SuppressWarnings({ "unchecked", "rawtypes" })
	public int nuri2SendSmsMMS(Map commonmap) throws IOException, SQLException {
		int resultCnt = 0;
		
		try {
			if(commonmap.get("call_from") != null && !"".equals(commonmap.get("call_from"))) {
				byte[] bytes = Objects.toString(commonmap.get("sms_txt"),"").getBytes("EUC-KR");
				
				// 문자메세지 길이에 따라 SMS, LMS 세팅
				if(bytes.length > 90) {
					commonmap.put("msgType2", "MMS");	
		   			commonmap.put("sendMsgType2", "LMS");
				}else{
					commonmap.put("msgType2", "SMS");
		   			commonmap.put("sendMsgType2", "SMS");
				}
				
				if(commonmap.containsKey("sendMsgType") && commonmap.get("sendMsgType").equals("수동")) {
					commonmap.put("sendMsgType", "수동");
				}else {
					commonmap.put("sendMsgType", "자동");
				}
				
				String subId = "";
		   		String proKey = "";
		   		String sysId = commonmap.get("sysId").toString();
		   		
				// 교육행정기관 누리집 알림톡 발신프로필키 공통코드 조회
				commonmap.put("cmmnCode", "nuri2SmsAlimtalkKey");
				commonmap.put("cmmnDetailCode", sysId);
				Map nuri2Code = commonSchService.selectMap("sch_cd_cmmncode.selectCmmnDetailcodeInfo", commonmap);
				
				if (nuri2Code != null && !nuri2Code.isEmpty()) {
					// cmmnDetailCodeDc 문자열 세미콜론기준으로 잘라서 각각 세팅
					String[] splitValues = nuri2Code.get("cmmnDetailCodeDc").toString().split(";");
					subId = splitValues[0];
					proKey = splitValues[1];
				} else {
					subId = "cnehomepage";
					proKey = "";
				}
				
				commonmap.put("subId", subId);
				commonmap.put("proKey", proKey);
				
				// 알림톡 전용 내용 JSON 변환
		        JSONObject jsonObject = new JSONObject();
		        jsonObject.put("text", commonmap.get("sms_txt"));
		        commonmap.put("smsTxtJson", jsonObject.toString());
		        
				if(checkValidation(commonmap)){
					if(!proKey.equals("")) {
						resultCnt = commonSchService.insertQuery("sch_sm_sms.insertNuri2SmsSendInfo", commonmap);
					}else {
						resultCnt = commonSchService.insertQuery("sch_sm_sms.insertNuri2SmsSendInfoNoProKey", commonmap);
					}
				}
			}
		} catch (SQLException e){
   			CommonLog.debug(e, this.getClass(), "nuri2SendSmsMMS");
   		}catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "nuri2SendSmsMMS");
		} 
		
		return resultCnt;
	}
	
	//수, 발신 번호 validation 체크
	@SuppressWarnings({ "unused", "rawtypes" })
	public boolean checkValidation(Map map){
		
		String call_to = Objects.toString(map.get("call_to"),"");
		String call_from = Objects.toString(map.get("call_from"),"");
		
		//callTo, callFrom 둘다 9자리 이상
		//if(call_to.length() < 9 || call_from.length() < 9){
		if(call_to.length() < 9){
			return false;
		}
		
		//callTo, callFrom 둘다 첫째자리는 무조건 0 체크
		//if(call_to.startsWith("0") && call_from.startsWith("0")){
		if(call_to.startsWith("0")){
			return true;
		}else{
			return false;
		}
	}
	

	@SuppressWarnings("unused")
	public boolean checkValidation(CommonMap commonmap){
		
		String call_to = Objects.toString(commonmap.get("call_to"),"");
		String call_from = Objects.toString(commonmap.get("call_from"),"");
		
		//callTo, callFrom 둘다 9자리 이상
		//if(call_to.length() < 9 || call_from.length() < 9){
		if(call_to.length() < 9){
			return false;
		}
		
		//callTo, callFrom 둘다 첫째자리는 무조건 0 체크
		//if(call_to.startsWith("0") && call_from.startsWith("0")){
		if(call_to.startsWith("0")){
			return true;
		}else{
			return false;
		}
	}

}
