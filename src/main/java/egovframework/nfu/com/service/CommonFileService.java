package egovframework.nfu.com.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.multipart.MultipartFile;

public interface CommonFileService {

	/**
	 * 파일 조회
	 * 
	 * @param paramMap [sqlId, fileSavePath, fileType, 파일 업로드 키]
	 * @return List
	 * @thorws IOException, SQLException
	 */
	public List selectFileList(String sqlId, Map paramMap) throws IOException, SQLException;

	/**
	 * 파일 업로드
	 * 
	 * @param request
	 * @param files
	 * @param commandMap
	 * @return List
	 * @thorws IOException, SQLException
	 */
	public List fileUpload(HttpServletRequest request, List<MultipartFile> files, Map commandMap)
			throws IOException, SQLException;
	
	/**
	 * 파일 삭제
	 * 
	 * @param request
	 * @param filePath
	 * @param commandMap
	 * @return List
	 * @thorws IOException, SQLException
	 */
	public int fileDelete(String filePath) throws IOException, SQLException;
			

	/**
	 * 파일 다운로드
	 * 
	 * @param commandMap
	 * @param request
	 * @param response
	 * @thorws IOException, SQLException
	 */
	public void fileDownload(Map commandMap, HttpServletRequest request, HttpServletResponse response)
			throws IOException, SQLException;

	/**
	 * 파일 경로가 old 경로일 경우 old 파일이 위치한 파일 경로로 replace해준다.
	 * 
	 * 260131
	 * /nas_prd/sch/upload_sch/data/files 아래의 폴더들이 심볼릭 링크로 되어있고 실제 물리파일은 /nas_prd/sch/old/upload/data/files에 위치해있다.
	 * 클라이언트 요청은 EgovConfigWeb resource hanlder로 처리하였으나 서버단에서 old 파일을 찾는 부분이 처리되어 있지 않아서 다운로드 및 미리보기에서 파일을 찾지 못하고 있다.
	 * flph가 /upload_sch/data/files/로 시작할 경우 /upload/data/files/로 reaplce하도록 수정 
	 * 
	 * @return
	 */
	public String replaceFlpthIfOldFilePath(String filePath);

}
