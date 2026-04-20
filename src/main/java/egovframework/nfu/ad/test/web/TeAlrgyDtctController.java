package egovframework.nfu.ad.test.web;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.nfu.ad.test.service.TeAlrgyDtctSchService;
import egovframework.nfu.utlsch.CommonUtil;

@Controller
public class TeAlrgyDtctController {

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "TeAlrgyDtctSchService")
    private TeAlrgyDtctSchService teAlrgyDtctSchService;

    // 식단 알레르기 탐지 화면
    @RequestMapping(value = "/{ctx}/test/alrgyDtct/alrgyDtctView.do")
    public String alrgyDtctViewAction(HttpServletRequest request, HttpServletResponse response,
            @PathVariable("ctx") String sysID, ModelMap model) throws Exception {

        model.addAttribute("content", "nfu/sch/ad/test/alrgyDtct/alrgyDtctView.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }

    // 식단 이미지 AI 알레르기 분석 (Ajax)
    @RequestMapping(value = "/{ctx}/test/alrgyDtct/analyzeImage.do",
                    method = RequestMethod.POST,
                    produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<Map<String, Object>> analyzeImageAction(
            HttpServletRequest request,
            @PathVariable("ctx") String sysID,
            @RequestParam(value = "imageFile", required = false) MultipartFile imageFile) {

        Map<String, Object> result = new HashMap<>();

        try {
            if (imageFile == null || imageFile.isEmpty()) {
                result.put("success", false);
                result.put("message", "분석할 이미지를 업로드해 주세요.");
                return ResponseEntity.badRequest().body(result);
            }

            // 허용 이미지 타입 검증
            String contentType = imageFile.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                result.put("success", false);
                result.put("message", "이미지 파일만 업로드 가능합니다.");
                return ResponseEntity.badRequest().body(result);
            }

            // 파일 크기 제한 (5MB)
            if (imageFile.getSize() > 5 * 1024 * 1024) {
                result.put("success", false);
                result.put("message", "이미지 파일 크기는 5MB 이하여야 합니다.");
                return ResponseEntity.badRequest().body(result);
            }

            result = teAlrgyDtctSchService.detectAllergyFromImage(imageFile);
            return ResponseEntity.ok(result);

        } catch (Exception e) {
            log.error("알레르기 분석 오류: " + e.getMessage(), e);
            result.put("success", false);
            result.put("message", "분석 중 오류가 발생했습니다.");
            return ResponseEntity.internalServerError().body(result);
        }
    }
}
