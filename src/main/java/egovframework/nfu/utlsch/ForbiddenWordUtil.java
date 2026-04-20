package egovframework.nfu.utlsch;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import egovframework.com.cmm.service.Globals;

public class ForbiddenWordUtil {

	private static final List<String> blockedKeywords = loadBlockedKeywords();

    public static String check(HttpServletRequest request) {

        Map<String, String[]> paramMap = request.getParameterMap();
        String badTxt = "";

        for (Map.Entry<String, String[]> entry : paramMap.entrySet()) {
        	String key = entry.getKey();
            for (String value : entry.getValue()) {
                if (value == null) continue;

                String normalized = value.toLowerCase().replaceAll("\\s+", "");
                normalized = normalized
                        .replaceAll("<[^>]*>", "") // HTML 제거
                        .toLowerCase();

                for (String keyword : blockedKeywords) {
                    if (normalized.contains(keyword)) {
                    	badTxt = keyword;
                    }
                }
            }
        }
		return badTxt;
    }
    
    private static List<String> loadBlockedKeywords() {
    	List<String> list = new ArrayList<>();
    	
    	String blockPath = Globals.SCH_FILE_ROOT + "/webapp/filter/blockedKeywords.txt";
    	
    	File file = new File(blockPath);

        if (!file.exists() || !file.isFile()) {
            throw new IllegalStateException("금칙어 파일을 찾을 수 없습니다.");
        }
    	
        try (InputStream is = new FileInputStream(file);
                BufferedReader reader = new BufferedReader(
                        new InputStreamReader(is, StandardCharsets.UTF_8))) {

            String line;
            while ((line = reader.readLine()) != null) {
                line = line.trim();
                // 빈 줄 / 주석 무시
                if (!line.isEmpty() && !line.startsWith("#")) {
                	String[] keywords = line.split("\\|");
                    for (String keyword : keywords) {
                        String k = keyword.trim().toLowerCase();
                        if (!k.isEmpty()) {
                            list.add(k);
                        }
                    }
                }
            }

        } catch (IOException e) {
            throw new RuntimeException("금칙어 파일 로딩 실패", e);
        }

        return list;
    }
}
