package egovframework.nfu.ad.test.service;

import java.util.Map;

import org.springframework.web.multipart.MultipartFile;

public interface TeAlrgyDtctSchService {

    /**
     * 식단 이미지를 AI로 분석하여 알레르기 유발 성분을 탐지한다.
     * @param imageFile 분석할 식단 이미지 파일
     * @return 탐지된 알레르기 성분 및 위험도 정보
     */
    Map<String, Object> detectAllergyFromImage(MultipartFile imageFile) throws Exception;

}
