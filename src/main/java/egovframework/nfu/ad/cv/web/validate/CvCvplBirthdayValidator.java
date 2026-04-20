package egovframework.nfu.ad.cv.web.validate;

import java.util.Map;

import org.apache.commons.lang3.StringUtils;

public class CvCvplBirthdayValidator extends AbstractCvCvplVaildator {

    public CvCvplBirthdayValidator(Map<String, Object> map) { super(map); }

    @Override
    public boolean validator() throws Exception {
        String regId = (String) map.get("regId");
        if (StringUtils.isEmpty(regId)) {
            throw new Exception("[cvpl_err]아이디가 입력되지 않았습니다.");
        } else {
            if (!regId.matches("([a-z0-9]{4,20})$")) {
                throw new Exception("[cvpl_err]아이디는 4~20자의 영문 소문자 및 숫자를 입력하세요.");
            }
        }

        String legacyUserNm = (String) map.get("legacyUserNm");
        if (StringUtils.isEmpty(legacyUserNm)) {
            throw new Exception("[cvpl_err]이름이 입력되지 않았습니다.");
        }

        String ntcnSeCode = (String) map.get("ntcnSeCode");
        if (StringUtils.isEmpty(ntcnSeCode)) {
            throw new Exception("[cvpl_err]처리결과 알람신청이 선택되지 않았습니다.");
        } else {
            if ("1".equalsIgnoreCase(ntcnSeCode)) {
                String[] mbtlnum = ((String) map.get("mbtlnum")).split("-");

                if ("010".equalsIgnoreCase(mbtlnum[0])) {
                    if (!mbtlnum[1].matches("[0-9]{4,4}")) {
                        throw new Exception("[cvpl_err]휴대전화 가운데 번호를 숫자 4자리로 입력하세요.");
                    } else if (!mbtlnum[2].matches("[0-9]{4,4}")) {
                        throw new Exception("[cvpl_err]휴대전화 끝자리 번호를 숫자 4자리로 입력하세요.");
                    }
                } else {
                    if (!mbtlnum[1].matches("[0-9]{3,3}")) {
                        throw new Exception("[cvpl_err]휴대전화 가운데 번호를 숫자 3자리로 입력하세요.");
                    } else if (!mbtlnum[2].matches("[0-9]{4,4}")) {
                        throw new Exception("[cvpl_err]휴대전화 끝자리 번호를 숫자 4자리로 입력하세요.");
                    }
                }
            } else if ("2".equalsIgnoreCase(ntcnSeCode)) {
                String email = (String) map.get("email");

                if (!email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
                    throw new Exception("[cvpl_err]이메일정보가 올바르지 않습니다.");
                }
            }
        }
        String colctAt = (String) map.get("indvdlinfoColctAt");
        if (StringUtils.isEmpty(colctAt)) {
            throw new Exception("[cvpl_err]개인정보 수집·이용에 대한 동의를 하지 않았습니다.");
        }

        return true;
    }
}
