package egovframework.nfu.ad.cv.web.sso;

import java.util.Map;

public class CvCvplSsoSenderFactory {
	public static AbstractCvCvplSsoSender get(String type, Map<String, Object> map) throws Exception {
		if ("1".equalsIgnoreCase(type)) {
			return new CvCvplSendPassword(map);
		} else if ("2".equalsIgnoreCase(type)) {
			return new CvCvplSendName(map);
		} else if ("3".equalsIgnoreCase(type)) {
			return new CvCvplSendBirthday(map);
		} else if ("4".equalsIgnoreCase(type)) {
			return new CvCvplSendSelfCert(map);
		} else if ("5".equalsIgnoreCase(type)) {
			//return new CvCvplSendInsttPassword(map);
			//System.out.println("CvCvplSsoSenderFactory: 5->1 ");
			return new CvCvplSendPassword(map);
		} else if ("6".equalsIgnoreCase(type)) {
			return new CvCvplSendSelfCert(map);
		}
		
		return null;
	}
}
