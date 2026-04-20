package egovframework.nfu.ad.cv.web.validate;

import java.util.Map;

public class CvCvplValidateFactory {
	//1.비밀번호변경, 2.성명변경, 3.생년월일변경, 4.본인인증변경, 6.개선사항신청
	public static AbstractCvCvplVaildator get(String type, Map<String, Object> map) throws Exception {
		if ("1".equalsIgnoreCase(type)) {
			return new CvCvplPasswordValidator(map);
		} else if ("2".equalsIgnoreCase(type)) {
			return new CvCvplNameValidator(map);
		} else if ("3".equalsIgnoreCase(type)) {
			return new CvCvplBirthdayValidator(map);
		} else if ("4".equalsIgnoreCase(type)) {
			return new CvCvplSelfCertValidator(map);
		} else if ("5".equalsIgnoreCase(type)) {
			return new CvCvplInsttValidator(map);
		} else if ("6".equalsIgnoreCase(type)) {
			return new CvCvplOtherValidator(map);
		}
		return null;
	}
}
