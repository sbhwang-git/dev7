package egovframework.nfu.schedul;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.utlsch.AddonUtil;

@Service
public class SCAtmcMotionStatusStartViewService {
	
	Logger log = Logger.getLogger(this.getClass());
	
	public void doJob() throws Exception {
		System.out.println("["+AddonUtil.getDateTime1()+"] 동기화 스케줄링 정보 로딩.............................................");
	}
	
	public void service() throws Exception {
		SCAtmcMotionVO.getAutoServiceStatusViuwLoad("(시작시점정보)");
	}
	
}
