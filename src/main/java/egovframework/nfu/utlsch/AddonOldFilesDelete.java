package egovframework.nfu.utlsch;

import java.io.File;

import org.apache.log4j.Logger;

public class AddonOldFilesDelete {
	
	Logger log = Logger.getLogger(this.getClass());
	
	// 공통임시파일삭제
	public static String AddonOldFilesDelete(String filePath){
		boolean delChk = false;
		try {
			String modPath = (String)CommonGlobals.getProperty("Globals.schFileStorePath")+ "/temp/"+filePath+"/";
			
			// 삭제해야될 폴더명 
			String strYearMonth = CommonUtil.getMonth();
			String strYear = strYearMonth.substring(0, 4);
			String strMonth = strYearMonth.substring(5, 7);
			int intYear = Integer.parseInt(strYear);
			int intMonth = Integer.parseInt(strMonth);
			int realMonth = intMonth-1;
			String deleteFolderNM = "";
			if(realMonth == 0){
				int lastYear = intYear;
				int lastMonth = intMonth;
				deleteFolderNM = Integer.toString(lastYear-1)+Integer.toString(lastMonth+11);  
			}else{
				String lastYear = Integer.toString(intYear);
				String lastMonth = Integer.toString(realMonth);
				if(realMonth<10){
					lastMonth = "0"+Integer.toString(realMonth);
				}
				deleteFolderNM =  lastYear+lastMonth;
			}
			
			// 삭제해야될 폴더명 
			String outputOldPath = modPath+deleteFolderNM; 
			// 특정 경로에 있는 모든 디렉토리와 파일명 확인후 파일삭제, 디렉토리 삭제 
			delChk = realFileDelete(outputOldPath);
				
		} catch (NumberFormatException e) {
			Logger.getLogger(e.getClass()).debug(" AddonOldFilesDelete[AddonOldFilesDelete] NullPointerException", e);
		} catch (Exception e) {
			Logger.getLogger(e.getClass()).error(" AddonOldFilesDelete[AddonOldFilesDelete] Exception", e);
		}
		String resultMsg = "";
		if(delChk){
			resultMsg = "success";
		}else{ 
			resultMsg = "fail";
		}
		return resultMsg;
	}
	
	// 게시물첨부파일삭제
	public static String NttOldFilesDelete(String filePath){
		boolean delChk = false;
		try {
			// 구홈페이지 이관자료
			if(AddonUtil.basicFind(filePath,"/upload_sch/data/files/")){
				// 실제구홈페이지 이관자료전체경로
				String modPath = "/sch_data/upload/data/files/"+filePath;
				// 삭제해야될 폴더명 
				String outputOldPath = modPath.replaceAll("/upload_sch/data/files//upload_sch/data/files/","/upload_sch/data/files/"); 
				// 해당파일만 삭제
				File oldFile = new File(outputOldPath);     
				if(oldFile.exists())
		        {
					oldFile.delete();
					delChk = true;
		        }
			}
			// 홈페이지 기본자료
			else{
				String modPath = (String)CommonGlobals.getProperty("Globals.schFileStorePath")+ "/bbs/files/"+filePath;
				// 삭제해야될 폴더명 
				String outputOldPath = modPath.replaceAll("/upload_sch/bbs/files//upload_sch/bbs/files/","/upload_sch/bbs/files/"); 
				outputOldPath = outputOldPath.substring(0,outputOldPath.lastIndexOf("/"));
				// 특정 경로에 있는 모든 디렉토리와 파일명 확인후 파일삭제, 디렉토리 삭제 
				delChk = realFileDelete(outputOldPath);
			}
		} catch (NullPointerException e) {
			Logger.getLogger(e.getClass()).debug(" AddonOldFilesDelete[NttOldFilesDelete] NullPointerException", e);
		} catch (Exception e) {
			Logger.getLogger(e.getClass()).error(" AddonOldFilesDelete[NttOldFilesDelete] Exception", e);
		}
		String resultMsg = "";
		if(delChk){
			resultMsg = "success";
		}else{ 
			resultMsg = "fail";
		}
		return resultMsg;
	}
	
	// 실제파일삭제
	public static boolean realFileDelete(String filePath){
		boolean delChk = false;
		try {
			File targetDir = new File(WebFilterUtil.getFilePathFilter(filePath));
			
			// 특정 경로에 있는 모든 디렉토리와 파일명 확인후 파일삭제, 디렉토리 삭제 
	        File f2 = targetDir;     
			if( f2.exists() )
	        {
	            String[] str = f2.list();
	            for( String e : str )
	            {
	                File f3 = new File(WebFilterUtil.getFilePathFilter(filePath + File.separatorChar + e));
	                f3.delete();
					File f4 = f3;
					if(f4.exists()){
						String[] str1 = f4.list();
						for( String e1 : str1 )
						{
							File f5 = new File(WebFilterUtil.getFilePathFilter(filePath + File.separatorChar + e + "/" + e1));
							f5.delete();
							File f6 = f5;
							if(f6.exists()){
								String[] str2 = f6.list();
								for( String e2 : str2 )
								{
									File f7 = new File(WebFilterUtil.getFilePathFilter(filePath + File.separatorChar + e + "/" + e1 + "/" + e2));
									f7.delete();
									File f8 = f7;
									if(f8.exists()){
										String[] str3 = f8.list();
										for( String e3 : str3 )
										{
											File f9 = new File(WebFilterUtil.getFilePathFilter(filePath + File.separatorChar + e + "/" + e1 + "/" + e2 + "/" + e3));
											f9.delete();
										}
										// 해당폴더삭제
							            f8.delete();
									}
								}
								// 해당폴더삭제
					            f6.delete();
							}
						}
						// 해당폴더삭제
					    f4.delete();
					}
	            }
	            // 해당폴더삭제
	            f2.delete();
	        }
			if( !f2.exists() ) delChk = true;
		} catch (NullPointerException e) {
			Logger.getLogger(e.getClass()).debug(" AddonOldFilesDelete[realFileDelete] NullPointerException", e);
		} catch (Exception e) {
			Logger.getLogger(e.getClass()).error(" AddonOldFilesDelete[realFileDelete] Exception", e);
		}
		return delChk;
	}
}

