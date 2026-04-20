package egovframework.nfu.com.service;

import java.awt.geom.AffineTransform;
import java.awt.image.AffineTransformOp;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.UUID;
import java.util.regex.PatternSyntaxException;

import javax.annotation.Resource;
import javax.imageio.IIOImage;
import javax.imageio.ImageIO;
import javax.imageio.ImageWriteParam;
import javax.imageio.ImageWriter;
import javax.imageio.stream.FileImageOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;//import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.fdl.cmmn.exception.FdlException;//egovframework.rte.fdl.cmmn.exception.FdlException;
import org.imgscalr.Scalr;
import org.springframework.stereotype.Service;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.multipart.MultipartFile;

import com.drew.imaging.ImageMetadataReader;
import com.drew.imaging.ImageProcessingException;
import com.drew.metadata.Directory;
import com.drew.metadata.Metadata;
import com.drew.metadata.MetadataException;
import com.drew.metadata.exif.ExifIFD0Directory;
import com.drew.metadata.jpeg.JpegDirectory;
//import com.lowagie.text.pdf.codec.Base64.InputStream;

import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("commonFileService")
public class CommonFileServiceImpl extends EgovAbstractServiceImpl implements CommonFileService{

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonFileDAO")
	private CommonFileDAO commonFileDAO;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	// 파일 리스트
	public List selectFileList(String sqlId, Map paramMap) {
		return commonFileDAO.getSelectResult(sqlId, paramMap);
	}

	// 파일 업로드
	public List fileUpload(HttpServletRequest request, List<MultipartFile> files, Map commandMap) {
		int i = 0;
		MultipartFile file = null;
		ArrayList fileStreCoursList = new ArrayList();
		Map retMap = new HashMap();

		if (files.size() > 0) {
			String fileAllowExt = null;
			String fileType = Objects.toString(commandMap.get("fileType"), "");	
			String fileExtFolder = Objects.toString(commandMap.get("fileExtFolder"), "");
			String orignlFileNm = "";  // 최초 파일 이름
			String fileExtSn = "";     // 파일 확장자
			String fileStreCours = ""; // 파일 경로
			String streFileNm = "";    // 저장된 파일 이름
			String fileMg = "";        // 파일 용량
			Map fileMap = null;
			String thumbnailTy= Objects.toString(commandMap.get("thumbnailTy"), "");
			String sysId = "";
			for (i = 0; i < files.size(); i++) {
				file = files.get(i);
				if (file.getSize() > 0) {
					orignlFileNm = file.getOriginalFilename();
					//파일 확장자 체크
					if(orignlFileNm!=null){
						fileExtSn = orignlFileNm.substring(orignlFileNm.lastIndexOf(".") + 1).toLowerCase();
					}
					if (commandMap.containsKey("bbsId")) {
						// 게시판일 경우
						Map<String, Object> bbsInfo = commonFileDAO.getSelectMap("sch_bm_bbs.selectBbsInfo", commandMap);
						 sysId= (String) commandMap.get("sysId");
						 
						if (bbsInfo != null && !bbsInfo.isEmpty()) {
							sysId= (String) bbsInfo.get("sysId");
							String atchmnflExtsn = (String) bbsInfo.get("atchmnflExtsn");
							
							if (atchmnflExtsn != null && !atchmnflExtsn.equals("")) {
								atchmnflExtsn = "|" + atchmnflExtsn.replace(",", "|") + "|"; 
								if (atchmnflExtsn.indexOf("|" + fileExtSn + "|") != -1) {
									fileAllowExt = atchmnflExtsn;
									fileType = "etc";
								} else {
									throw new IllegalArgumentException("허용된 확장자가 아닙니다."); // 허용된 확장자가 아니면 exception
								}
							} else {
								Map<String, Object> tempMap = checkFileExtsn(fileExtSn, fileAllowExt, fileType,sysId);
								
								if (tempMap != null) {
									fileAllowExt = (String) tempMap.get("fileAllowExt");
									fileType = (String) tempMap.get("fileType");
								}
							}
						}
					} else {
						// 게시판 외
						if(globalsProperties.getProperty("Globals.imgAllowExt").indexOf("|" + fileExtSn + "|") != -1){
							fileAllowExt = globalsProperties.getProperty("Globals.imgAllowExt");
							fileType = "img";
						} else if (globalsProperties.getProperty("Globals.docAllowExt").indexOf("|" + fileExtSn + "|") != -1){
							fileAllowExt = globalsProperties.getProperty("Globals.docAllowExt");
							fileType = "doc";
						} else if ("|mp4|".indexOf("|" + fileExtSn + "|") >= 0 ){
							fileAllowExt = "|mp4|";
							fileType = "vod";
						} else if (globalsProperties.getProperty("Globals.flashAllowExt").indexOf("|" + fileExtSn + "|") != -1){
							fileAllowExt = globalsProperties.getProperty("Globals.flashAllowExt");
							fileType = "flash";
						} else if (globalsProperties.getProperty("Globals.fileAllowExt").indexOf("|" + fileExtSn + "|") != -1){
							fileAllowExt = globalsProperties.getProperty("Globals.fileAllowExt");
							fileType = "etc";
						} else if (globalsProperties.getProperty("Globals.audioAllowExt").indexOf("|" + fileExtSn + "|") != -1){
							fileAllowExt = globalsProperties.getProperty("Globals.audioAllowExt");
							fileType = "audio";
						} else{
							throw new IllegalArgumentException("허용된 확장자가 아닙니다."); //허용된 확장자가 아니면 exception
						}
					}
				if (file.getSize() > 1024 * 1024 * 500){
					throw new IllegalArgumentException("한 파일당 최대 500MB까지 올릴수 있습니다.");
				}
			}

			String filePath = globalsProperties.getProperty("Globals.schFileStorePath");
			
			filePath += "/" + Objects.toString(commandMap.get("fileSavePath"), "");
			
			// 확장 폴더가 있다면 추가
			if (!"".equals(fileExtFolder)) {
		    // fileExtFolder = CommonUtil.setFileFilter(fileExtFolder); 되면 나중에 필터 추가
			filePath += "/" + fileExtFolder;
			}			
			
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			File filePathDir = new File(filePath);
			
			if (!filePathDir.exists()) {
				filePathDir.setExecutable(false, true);
				filePathDir.setReadable(true);
				filePathDir.setWritable(false, true);
				filePathDir.mkdirs();
			}
			
			for (i = 0; i < files.size(); i++) {
				file = files.get(i);

				if (file.getSize() > 0) {
					orignlFileNm = file.getOriginalFilename();
					fileExtSn = orignlFileNm.substring(orignlFileNm.lastIndexOf(".") + 1).toLowerCase();
					
					Map<String, Object> tempMap = checkFileExtsn(fileExtSn, fileAllowExt, fileType,sysId);
					String fileType2 = "";
					if(tempMap!=null){
						fileType2 = (String) tempMap.get("fileType");
					}
					streFileNm = fileType + "_" + UUID.randomUUID().toString() + System.currentTimeMillis() + "." + fileExtSn;
					fileStreCours = filePath + "/" + streFileNm;
					fileMg = "" + file.getSize();

					fileMap = new HashMap();
					fileMap.put("fileStreCours", fileStreCours);
					fileMap.put("streFileNm", streFileNm);
					fileMap.put("orignlFileNm", orignlFileNm);
					fileMap.put("fileExtsn", fileExtSn);
					fileMap.put("fileSize", fileMg);
					fileMap.put("fileType", fileType2);
					fileMap.put("file", file);
					fileStreCoursList.add(fileMap);
				}
			}
			
			if(commandMap.get("bbsTy")  != null) {
				fileStreCoursList = AddonUtil.reSortDateList(fileStreCoursList, "orignlFileNm");
			}
			// 파일 저장
			for (i = 0; i < fileStreCoursList.size(); i++) {
				fileMap = (Map) fileStreCoursList.get(i);
				try {
					//게시판 첨부파일 업로드
					if(commandMap.get("bbsTy") != null){
						//이미지 파일의 경우 썸네일 생성
//						if (fileType.equals("img") && fileMap.get("fileType").equals("img") ){
							if (fileMap.get("fileType").equals("img") ){
//							if (fileType.equals("img")){
							//파일전송							
							file = (MultipartFile) fileMap.get("file");
							file.transferTo(new File(fileMap.get("fileStreCours").toString()));
							
							String rtatimgPath = fileMap.get("fileStreCours").toString();
							File imgfile = new File(rtatimgPath);
							try {
								imgRtat(imgfile,rtatimgPath);
							} catch (NullPointerException e1) {
								log.debug(" CommonFileServiceImpl[imgRtat] NullPointerException " + e1.getMessage());
							} catch (Exception e1) {
								log.debug(" CommonFileServiceImpl[imgRtat] Exception " + e1.getMessage());
							}
							//썸네일 폴더 생성
							String thumbFilePath = filePath+"/thumb";
							File thumbFilePathDir = new File(thumbFilePath);
							if (!thumbFilePathDir.exists()) {
								 thumbFilePathDir.setExecutable(false, true);
								 thumbFilePathDir.setReadable(true);
								 thumbFilePathDir.setWritable(false, true);
								 thumbFilePathDir.mkdirs();
							}
								
							//썸네일 파일 이름 = thumb_파일이름.확장자 
							String thumbFileName = "thumb_"+fileMap.get("streFileNm");
							fileExtSn = fileMap.get("fileExtsn")+"";
							String thumbFileFolder = thumbFilePath;
							try{ 
								if(thumbnailTy.equals("N")){
									String thumbfilePath =(String) fileMap.get("fileStreCours");
									BufferedImage srcImg = ImageIO.read(new File(thumbfilePath)); 
							 		// 썸네일을 저장합니다. 이미지 이름 앞에 "THUMB_" 를 붙여 표시했습니다. 
							 		String thumbName = thumbFileFolder + "/" + thumbFileName;
							 		File thumbFile = new File(thumbName); 
							 		ImageIO.write(srcImg, fileExtSn.toUpperCase(), thumbFile);
							 		
								}else{
									//(썸네일 폴더 경로, 원본파일경로, 썸네일 파일 이름, 원본파일 확장자)
									makeThumbnail(thumbFileFolder, (String) fileMap.get("fileStreCours"), thumbFileName, fileExtSn);
								}
							}catch (IOException e) { 
								log.debug(" CommonFileServiceImpl[fileUpload - makeThumbnail ] IOException " + e.getMessage());
							}catch (Exception e) { 
								log.debug(" CommonFileServiceImpl[fileUpload - makeThumbnail ] Exception " + e.getMessage());
							}
							
						}else{ //파일전송
							file = (MultipartFile) fileMap.get("file");
							file.transferTo(new File(fileMap.get("fileStreCours").toString()));
						}
							
					}else{
						//일반(팝업,배너 등 ) 첨부파일 업로드
						file = (MultipartFile) fileMap.get("file");
						file.transferTo(new File(fileMap.get("fileStreCours").toString()));
						String rtatimgPath = fileMap.get("fileStreCours").toString();
						File imgfile = new File(rtatimgPath);
						try {
							imgRtat(imgfile,rtatimgPath);
						} catch (NullPointerException e1) {
							log.debug(" CommonFileServiceImpl[fileUpload - imgRtat ] NullPointerException " + e1.getMessage());
						} catch (Exception e1) {
							log.debug(" CommonFileServiceImpl[fileUpload - imgRtat ] Exception " + e1.getMessage());
						}
					};
					
					
					
				} catch (IOException e) {
					log.debug(" CommonFileServiceImpl[fileUpload] IOException " + e.getMessage());
				} catch (NullPointerException e) {
					log.debug(" CommonFileServiceImpl[fileUpload] NullPointerException " + e.getMessage());
				}
			}
		  }	
			
		} else {
			log.debug(" fileUpload - file is null ");
		}

		return fileStreCoursList;
	}
	
	

	// 파일 확장자 체크
	Map<String, Object> checkFileExtsn(String fileExtSn, String fileAllowExt, String fileType,String sysId) {
		Map<String, Object> paramMap = new HashMap<String, Object>();
		
		if(sysId.indexOf("jschool") > -1){
			if (globalsProperties.getProperty("Globals.imgAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.imgAllowExt");
				fileType = "img";
			} else if (globalsProperties.getProperty("Globals.docAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.docAllowExt");
				fileType = "doc";
			} else if ("|mp4|".indexOf("|" + fileExtSn + "|") >= 0) {
				fileAllowExt = "|mp4|";
				fileType = "vod";
			} else if ("|mp3|".indexOf("|" + fileExtSn + "|") >= 0) {
				fileAllowExt = "|mp3|";
				fileType = "vod";			
			} else if (globalsProperties.getProperty("Globals.flashAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.flashAllowExt");
				fileType = "flash";
			} else if (globalsProperties.getProperty("Globals.fileAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.fileAllowExt");
				fileType = "etc";
			} else if (globalsProperties.getProperty("Globals.jschoolAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.fileAllowExt");
				fileType = "etc";
			} else {
				throw new IllegalArgumentException("허용된 확장자가 아닙니다."); // 허용된 확장자가 아니면 exception
			}
		}else{
			if (globalsProperties.getProperty("Globals.imgAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.imgAllowExt");
				fileType = "img";
			} else if (globalsProperties.getProperty("Globals.docAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.docAllowExt");
				fileType = "doc";
			} else if ("|mp4|".indexOf("|" + fileExtSn + "|") >= 0) {
				fileAllowExt = "|mp4|";
				fileType = "vod";
			} else if ("|mp3|".indexOf("|" + fileExtSn + "|") >= 0) {
				fileAllowExt = "|mp3|";
				fileType = "vod";			
			} else if (globalsProperties.getProperty("Globals.flashAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.flashAllowExt");
				fileType = "flash";
			} else if (globalsProperties.getProperty("Globals.fileAllowExt").indexOf("|" + fileExtSn + "|") != -1) {
				fileAllowExt = globalsProperties.getProperty("Globals.fileAllowExt");
				fileType = "etc";
			}else{
				throw new IllegalArgumentException("허용된 확장자가 아닙니다."); // 허용된 확장자가 아니면 exception
			}
		}
		
		
		paramMap.put("fileAllowExt", fileAllowExt);
		paramMap.put("fileType", fileType);
		
		return paramMap;
	}
	
	//썸네일 생성
	private void makeThumbnail(String realFolder, String filePath, String fileName, String fileExt) throws Exception { 
		//경로 필터링
		filePath = WebFilterUtil.getFilePathFilter(filePath);
		
		// 저장된 원본파일로부터 BufferedImage 객체를 생성합니다. 
 		BufferedImage srcImg = ImageIO.read(new File(filePath)); 
 		// 썸네일의 너비와 높이 입니다. 
 		int dw = 600, dh = 600; 
 		
 		// 원본 이미지의 너비와 높이 입니다. 
 		int ow = srcImg.getWidth(); 
 		int oh = srcImg.getHeight(); 
 		
 		// 원본 너비를 기준으로 하여 썸네일의 비율로 높이를 계산합니다. 
 		int nw = ow; 
 		int nh = (ow * dh) / dw; 
 		
 		// 계산된 높이가 원본보다 높다면 crop이 안되므로 
 		// 원본 높이를 기준으로 썸네일의 비율로 너비를 계산합니다. 
 		if(nh > oh) { 
 			nw = (oh * dw) / dh; nh = oh; 
 		} 
 		
 		// 계산된 크기로 원본이미지를 가운데에서 crop 합니다. 
 		BufferedImage cropImg = Scalr.crop(srcImg, 0, (oh-nh)/2, ow, nh); 
 		// crop된 이미지로 썸네일을 생성합니다. 
 		BufferedImage destImg = Scalr.resize(cropImg, dw, dh); 
 		// 썸네일을 저장합니다. 이미지 이름 앞에 "THUMB_" 를 붙여 표시했습니다. 
 		String thumbName = realFolder + "/" + fileName;
 		File thumbFile = new File(thumbName); 
 		ImageIO.write(destImg, fileExt.toUpperCase(), thumbFile);
 		log.debug("thumbNail Success");
	}
	
	//이미지 회전
	public String imgRtat(File path,String rtatmgPath)  {
	      String resultAt="N";
	      int orientation = 1;
	      int width = 0; // 이미지의 가로폭
	      int height = 0; // 이미지의 세로높이
	      int tempWidth = 0;

	      try {
	    	  Metadata metadata = ImageMetadataReader.readMetadata(path);
		      Directory directory = metadata.getFirstDirectoryOfType(ExifIFD0Directory.class);
		      if(directory != null){
		        orientation = directory.getInt(ExifIFD0Directory.TAG_ORIENTATION);
		        JpegDirectory jpegDirectory = metadata.getFirstDirectoryOfType(JpegDirectory.class);
		        width = jpegDirectory.getImageWidth(); // 가로 
		        height = jpegDirectory.getImageHeight(); // 세로
		        
		     // 3. 변경할 값들을 설정한다.
		        AffineTransform atf = new AffineTransform();
		        switch (orientation) {
		        case 1:
		            break;
		        case 2: // Flip X
		        	atf.scale(-1.0, 1.0);
		        	atf.translate(-width, 0);
		            break;
		        case 3: // PI rotation 
		        	atf.translate(width, height);
		        	atf.rotate(Math.PI);
		            break;
		        case 4: // Flip Y
		        	atf.scale(1.0, -1.0);
		        	atf.translate(0, -height);
		            break;
		        case 5: // - PI/2 and Flip X
		        	atf.rotate(-Math.PI / 2);
		        	atf.scale(-1.0, 1.0);
		            break;
		        case 6: // -PI/2 and -width
		        	atf.translate(height, 0);
		        	atf.rotate(Math.PI / 2);
		            break;
		        case 7: // PI/2 and Flip
		        	atf.scale(-1.0, 1.0);
		        	atf.translate(-height, 0);
		        	atf.translate(0, width);
		        	atf.rotate(  3 * Math.PI / 2);
		            break;
		        case 8: // PI / 2
		        	atf.translate(0, width);
		        	atf.rotate(  3 * Math.PI / 2);
		            break;
		        }
		        switch (orientation) {
		    	case 5:
		    	case 6:
		    	case 7:
		    	case 8:
		            tempWidth = width;
		            width = height;
		            height = tempWidth;
		    		break;
		    	}
		        
		    	BufferedImage image = ImageIO.read(path);
		    	final BufferedImage afterImage = new BufferedImage(width, height, image.getType());
		    	final AffineTransformOp rotateOp = new AffineTransformOp(atf, AffineTransformOp.TYPE_BILINEAR);
		    	final BufferedImage rotatedImage = rotateOp.filter(image, afterImage);
		    	Iterator<ImageWriter> iter = ImageIO.getImageWritersByFormatName("jpg");
		        ImageWriter writer = iter.next();
		        ImageWriteParam iwp = writer.getDefaultWriteParam();
		        iwp.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
		        iwp.setCompressionQuality(1.0f);

		        // 4. 회전하여 생성할 파일을 만든다.
		        fileDelete(rtatmgPath);
		        File outFile = new File(rtatmgPath);
		        try (FileImageOutputStream fios = new FileImageOutputStream(outFile)) {
		        	
		        	// 5. 원본파일을 회전하여 파일을 저장한다.
			        writer.setOutput(fios);
			        writer.write(null, new IIOImage(rotatedImage ,null,null),iwp);
			        
		        } finally {
		            writer.dispose();
		        }
		        
		        resultAt ="Y";
		        
	    	  }
	      }catch (IOException e) {
	    	  log.debug(" CommonFileServiceImpl[imgRtat] IOException " + e.getMessage());
	      }catch (MetadataException e) {
	    	  log.debug(" CommonFileServiceImpl[imgRtat] IOException " + e.getMessage());
	      }catch (ImageProcessingException e) {
	    	  log.debug(" CommonFileServiceImpl[imgRtat] IOException " + e.getMessage());
		  }
		
	      return resultAt;
	}
				
	// 파일 삭제
	//public synchronized int fileDelete(String filePath) {
	public int fileDelete(String filePath) {
		File file = new File(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot")+filePath));
		int ret = 0;
		if (file.exists()) {
			file.delete();
			ret++;
		} else {
			log.debug(" file delete false");
		}
		
		return ret;
	}
	
	/**
     * Method 쿼리 결과 Map 리턴
     * @param sqlMapId - ibatis sqlMapId
     * @param parameterMap - FORM 객체
     * @return 쿼리 결과 Map
	 * @throws FileNotFoundException 
     * @throws FdlException
     * @exception   Exception
     * @see
     */	
	public void fileDownload(Map commandMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {

		String fileKey = Objects.toString(commandMap.get("fileKey"), "");

		if ("".equals(fileKey))
			throw new FileNotFoundException("파일순번이 없습니다.");
		
		if(!AddonUtil.checkInputOnlyNumber(fileKey) ){
			throw new FileNotFoundException("유효하지 않은 요청입니다.");
		}
		

		Map fileInfo = commonFileDAO.getSelectMap("sch_cmm_file.fileInfo", commandMap);

		/*
		 * 파일경로 : filePath 
		 * 파일이름 : fileName
		 */
		
		String filePath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot")+Objects.toString(fileInfo.get("filePath"), ""));
		String fileName = Objects.toString(fileInfo.get("orignlFileNm"), "");
		File file = new File(filePath);

		if (!file.exists()) 
			throw new FileNotFoundException("존재하지 않는 파일입니다.");

		if (!"".equals(filePath)) {
			String mimetype = "application/octet-stream";

			response.setContentType(mimetype);

			OutputStream out = null;
			FileInputStream fis = null;
			
			try {
				setDisposition(fileName, request, response);
				out = response.getOutputStream();
				fis = new FileInputStream(filePath);
				FileCopyUtils.copy(fis, out);
			} catch (IOException ex) {
				this.log.debug("fileDownload IOException: " + ex.getMessage());
			} finally {
				if (fis != null) {
					try {
						fis.close();
						out.flush();
					} catch (IOException e) {
						log.debug(" CommonFileServiceImpl[fileDownload] IOException : " + e.getMessage());
					}
				}
			}

		} else {
			throw new FileNotFoundException();
		}
	}
	
	// 브라우저 세팅
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) {
		
		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;
		
		try {
			
			if (browser.equals("IE")) {
				encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
			} else if (browser.equals("Firefox")) {
				encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
			} else if (browser.equals("Opera")) {
				encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
			} else if (browser.equals("Chrome")) {
				StringBuffer sb = new StringBuffer();
				for (int i = 0; i < filename.length(); i++) {
					char c = filename.charAt(i);
					if (c > '~') {
						sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
					} else {
						sb.append(c);
					}
				}
				encodedFilename = sb.toString();
			} else {
				try {
					throw new IOException("Not supported browser");
				} catch (IOException e) {
					log.debug(" CommonFileServiceImpl[setDisposition] IOException : " + e.getMessage());
				}
			}
		} catch (UnsupportedEncodingException e) {
			log.debug(" CommonFileServiceImpl[setDisposition] UnsupportedEncodingException : " + e.getMessage());
		}	

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
    
	// 브라우저 정보
	public String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");

		if (header.indexOf("MSIE") > -1 || header.indexOf("Trident") > -1) {
			return "MSIE";
		}
		if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		}
		if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		
		return "Firefox";
	}
	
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
	public String replaceFlpthIfOldFilePath(String flpth) {
		try {
			if(EgovStringUtil.isEmpty(flpth)) {
				return flpth;
			}
			
			if(flpth.startsWith("/upload_sch/data/files/")) {
				
				return flpth.replaceFirst("^/upload_sch/", "/old/upload/");
			}
			
			return flpth;
			
		} catch(PatternSyntaxException e) {
			log.error("* replaceFlpthIfOldFilePath error occur", e);
			return flpth;
		} catch(Exception e) {
			log.error("* replaceFlpthIfOldFilePath error occur", e);
			return flpth;
		}
	}

}
