package egovframework.nfu.ad.test.service;

import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

import com.fasterxml.jackson.databind.ObjectMapper;

@Service("TeAlrgyDtctSchService")
public class TeAlrgyDtctSchServiceImpl extends EgovAbstractServiceImpl implements TeAlrgyDtctSchService {

    Logger log = Logger.getLogger(this.getClass());

    // application-local.properties에 설정
    @Value("${gemini.api.key:}")
    private String geminiApiKey;

    // true 로 설정 시 API 호출 없이 샘플 데이터로 동작 (API 키 없을 때 테스트용)
    @Value("${gemini.mock:false}")
    private boolean mockMode;

    private static final String GEMINI_API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-lite:generateContent";

    // 주요 알레르기 유발 성분 (식품의약처 기준 22종 포함)
    private static final String[] ALLERGEN_LIST = {
        "견과류", "땅콩", "호두", "아몬드", "캐슈넛", "피스타치오", "마카다미아",
        "우유", "계란", "밀", "대두", "메밀", "새우", "게", "오징어",
        "고등어", "조개류", "복숭아", "토마토", "아황산류", "돼지고기", "쇠고기"
    };

    @Override
    public Map<String, Object> detectAllergyFromImage(MultipartFile imageFile) throws Exception {
        Map<String, Object> result = new HashMap<>();

        if (imageFile == null || imageFile.isEmpty()) {
            result.put("success", false);
            result.put("message", "이미지 파일이 없습니다.");
            return result;
        }

        // 이미지를 Base64로 인코딩
        byte[] imageBytes = imageFile.getBytes();
        String base64Image = Base64.getEncoder().encodeToString(imageBytes);
        String mediaType = imageFile.getContentType() != null ? imageFile.getContentType() : "image/jpeg";

        String analysisText;

        if (mockMode) {
            // Mock 모드: API 호출 없이 샘플 응답 반환
            analysisText = buildMockAnalysisText();
        } else {
            // Gemini API 호출
            Map<String, Object> apiResponse = callGeminiVisionApi(base64Image, mediaType);
            if (apiResponse == null) {
                result.put("success", false);
                result.put("message", "AI 분석에 실패했습니다. API 키 또는 네트워크를 확인해주세요.");
                return result;
            }
            analysisText = extractTextFromResponse(apiResponse);
        }
        List<Map<String, String>> detectedAllergens = parseAllergens(analysisText);

        result.put("success", true);
        result.put("analysisText", analysisText);
        result.put("detectedAllergens", detectedAllergens);
        result.put("hasHighRisk", detectedAllergens.stream()
                .anyMatch(a -> "HIGH".equals(a.get("riskLevel"))));

        return result;
    }

    private Map<String, Object> callGeminiVisionApi(String base64Image, String mediaType) {
        try {
            RestTemplate restTemplate = new RestTemplate();

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            // AQ. 로 시작하는 키는 Bearer 헤더, AIza 로 시작하는 키는 쿼리파라미터 방식
            String apiUrl;
            if (geminiApiKey.startsWith("AIza")) {
                apiUrl = GEMINI_API_URL + "?key=" + geminiApiKey;
            } else {
                headers.set("Authorization", "Bearer " + geminiApiKey);
                apiUrl = GEMINI_API_URL;
            }

            // 이미지 파트
            Map<String, Object> imageData = new HashMap<>();
            imageData.put("mime_type", mediaType);
            imageData.put("data", base64Image);

            Map<String, Object> imagePart = new HashMap<>();
            imagePart.put("inline_data", imageData);

            // 텍스트 파트
            Map<String, Object> textPart = new HashMap<>();
            textPart.put("text", buildAllergyPrompt());

            List<Object> parts = new ArrayList<>();
            parts.add(imagePart);
            parts.add(textPart);

            Map<String, Object> content = new HashMap<>();
            content.put("parts", parts);

            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("contents", new Object[]{content});

            ObjectMapper objectMapper = new ObjectMapper();
            String requestJson = objectMapper.writeValueAsString(requestBody);

            HttpEntity<String> entity = new HttpEntity<>(requestJson, headers);
            ResponseEntity<Map> response = restTemplate.exchange(
                    apiUrl, HttpMethod.POST, entity, Map.class);

            return response.getBody();

        } catch (Exception e) {
            log.error("Gemini API 호출 오류: " + e.getMessage(), e);
            return null;
        }
    }

    private String buildMockAnalysisText() {
        return "[테스트 모드 - 실제 AI 분석 아님]\n\n"
             + "[탐지된 음식 목록]\n"
             + "- 비빔밥, 된장국, 잡채, 계란말이, 견과류 샐러드\n\n"
             + "[알레르기 성분 분석]\n"
             + "- 견과류: HIGH, 견과류 샐러드에 포함\n"
             + "- 계란: MEDIUM, 계란말이에 포함\n"
             + "- 대두: MEDIUM, 된장국(대두 발효)에 포함\n"
             + "- 밀: MEDIUM, 잡채 간장 소스에 포함 가능\n\n"
             + "[주의사항]\n"
             + "- 견과류 알레르기 보유자는 섭취 주의가 필요합니다.\n"
             + "- 실제 서비스에서는 AI가 이미지를 직접 분석합니다.";
    }

    private String buildAllergyPrompt() {
        return "이 식단 이미지를 분석하여 알레르기 유발 가능 성분을 찾아주세요.\n\n"
             + "다음 형식으로 반드시 응답해 주세요:\n"
             + "[탐지된 음식 목록]\n"
             + "- 음식명1, 음식명2, ...\n\n"
             + "[알레르기 성분 분석]\n"
             + "- 성분명: 위험도(HIGH/MEDIUM/LOW), 포함 음식\n\n"
             + "[주의사항]\n"
             + "- 특이사항 기술\n\n"
             + "주요 알레르기 항목: 견과류(호두/아몬드/캐슈넛 등), 땅콩, 우유, 계란, 밀(글루텐), "
             + "대두, 새우, 게, 오징어, 고등어, 조개류, 복숭아, 토마토";
    }

    // Gemini 응답 구조: candidates[0].content.parts[0].text
    @SuppressWarnings("unchecked")
    private String extractTextFromResponse(Map<String, Object> apiResponse) {
        try {
            List<Map<String, Object>> candidates = (List<Map<String, Object>>) apiResponse.get("candidates");
            if (candidates != null && !candidates.isEmpty()) {
                Map<String, Object> content = (Map<String, Object>) candidates.get(0).get("content");
                if (content != null) {
                    List<Map<String, Object>> parts = (List<Map<String, Object>>) content.get("parts");
                    if (parts != null && !parts.isEmpty()) {
                        return (String) parts.get(0).get("text");
                    }
                }
            }
        } catch (Exception e) {
            log.error("응답 파싱 오류: " + e.getMessage(), e);
        }
        return "";
    }

    private List<Map<String, String>> parseAllergens(String analysisText) {
        List<Map<String, String>> allergens = new ArrayList<>();
        if (analysisText == null || analysisText.isEmpty()) {
            return allergens;
        }

        for (String allergen : ALLERGEN_LIST) {
            if (analysisText.contains(allergen)) {
                Map<String, String> allergenInfo = new HashMap<>();
                allergenInfo.put("name", allergen);
                allergenInfo.put("riskLevel", determineRiskLevel(allergen, analysisText));
                allergens.add(allergenInfo);
            }
        }
        return allergens;
    }

    private String determineRiskLevel(String allergen, String text) {
        // 응답 텍스트에서 위험도 추출 시도
        String[] highRiskKeywords = {"HIGH", "높음", "주의", "위험"};
        String[] medRiskKeywords  = {"MEDIUM", "중간", "보통"};

        // 해당 알레르기 주변 텍스트에서 위험도 확인
        int idx = text.indexOf(allergen);
        if (idx >= 0) {
            String context = text.substring(idx, Math.min(idx + 50, text.length()));
            for (String kw : highRiskKeywords) {
                if (context.contains(kw)) return "HIGH";
            }
            for (String kw : medRiskKeywords) {
                if (context.contains(kw)) return "MEDIUM";
            }
        }

        // 견과류/땅콩은 기본 HIGH
        if (allergen.contains("견과류") || allergen.contains("땅콩")) return "HIGH";

        return "MEDIUM";
    }
}
