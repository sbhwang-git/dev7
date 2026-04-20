package egovframework.nfu.utlsch;


import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.Charset;
import java.util.List;
import java.util.Stack;

import org.apache.commons.compress.archivers.zip.ZipArchiveEntry;
import org.apache.commons.compress.archivers.zip.ZipArchiveInputStream;
import org.apache.commons.compress.archivers.zip.ZipArchiveOutputStream; 


public class AddonCompressionUtil { 
	private static boolean debug = false; 
	
	/** 
	* 압축파일이 존재하는 디렉토리에 압축 해제 
	*  
	* @param zippedFile 
	* @throws IOException 
	*/ 
	public void unzip(File zippedFile) throws IOException { 
		unzip(zippedFile, Charset.defaultCharset().name()); 
	} 
	
	public void unzip(File zippedFile, String encoding ) throws IOException { 
		unzip(zippedFile, zippedFile.getParentFile(), encoding); 
	} 
	
	public void unzip(File zippedFile, File destDir) throws IOException { 
		unzip(new FileInputStream(zippedFile), destDir, Charset.defaultCharset().name()); 
	} 
	
	public void unzip(File zippedFile, File destDir, String encoding) 
	throws IOException { 
		unzip(new FileInputStream(zippedFile), destDir, encoding); 
	} 
	
	public void unzip(InputStream is, File destDir) throws IOException{ 
		unzip(is, destDir, Charset.defaultCharset().name()); 
	} 
	
	public void unzip( InputStream is, File destDir, String encoding) throws IOException { 
		ensureDestDir(destDir);

	    // ZipArchiveInputStream 은 try-with-resources로 자동 close
	    try (ZipArchiveInputStream zis = new ZipArchiveInputStream(is, encoding, false)) {

	        ZipArchiveEntry entry;
	        byte[] buf = new byte[8 * 1024];

	        while ((entry = zis.getNextZipEntry()) != null) {

	            String name = entry.getName();
	            File target = new File(destDir, name);

	            if (entry.isDirectory()) {
	                ensureDestDir(target);
	                continue;
	            }

	            // 상위 디렉토리 없으면 생성
	            ensureDestDir(target.getParentFile());

	            // FileOutputStream + BufferedOutputStream 둘 다 try-with-resources로 안전하게 close
	            try (BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream(target))) {
	                int nWritten;
	                while ((nWritten = zis.read(buf)) >= 0) {
	                    bos.write(buf, 0, nWritten);
	                }
	            }

	            debug("file : " + name);
	        }
	    }
	} 
	
	private void ensureDestDir(File dir) throws IOException { 
	 
		if ( ! dir.exists() ) { 
			dir.mkdirs(); /*  does it always work? */ 
			debug ("dir  : " + dir); 
		} 
		 
	} 
	
	/** 
	* compresses the given file(or dir) and creates new file under the same directory. 
	* @param src file or directory 
	* @throws IOException 
	*/ 
	public void zip(File src) throws IOException{ 
		zip(src, Charset.defaultCharset().name(), true); 
	} 
	
	/** 
	* zips the given file(or dir) and create  
	* @param src file or directory to compress 
	 * @param includeSrc if true and src is directory, then src is not included in the compression. if false, src is included. 
	 * @throws IOException 
	 */ 
	public void zip(File src, boolean includeSrc) throws IOException{ 
		zip(src, Charset.defaultCharset().name(), includeSrc); 
	} 
	
	/** 
	 * compresses the given src file (or directory) with the given encoding 
	 * @param src 
	 * @param charSetName 
	 * @param includeSrc 
	 * @throws IOException 
	 */ 
	public void zip(File src, String charSetName, boolean includeSrc) throws IOException { 
		zip( src, src.getParentFile(), charSetName, includeSrc); 
	} 
	
	/** 
	 * compresses the given src file(or directory) and writes to the given output stream. 
	 * @param src 
	 * @param os 
	 * @throws IOException 
	 */ 
	public void zip(File src, OutputStream os) throws IOException { 
		zip(src, os, Charset.defaultCharset().name(), true); 
	} 
	
	/** 
	 * compresses the given src file(or directory) and create the compressed file under the given destDir.  
	 * @param src 
	 * @param destDir 
	 * @param charSetName 
	 * @param includeSrc 
	 * @throws IOException 
	 */ 
	public void zip(File src, File destDir, String charSetName, boolean includeSrc) throws IOException { 
		String fileName = src.getName(); 
		if ( !src.isDirectory() ){ 
			int pos = fileName.lastIndexOf("."); 
			if ( pos >  0){ 
				fileName = fileName.substring(0, pos); 
			} 
		} 
		fileName += ".zip"; 
		ensureDestDir(destDir); 
		 
		File zippedFile = new File ( destDir, fileName); 
		if ( !zippedFile.exists() ) zippedFile.createNewFile(); 
		
		try (FileOutputStream fos = new FileOutputStream(zippedFile)) {
	        zip(src, fos, charSetName, includeSrc); 
	    }
	} 
	 
	public void zip(File [] filesToZip, OutputStream os, String encoding ) { 
		 
	} 
	 
	public void zip(File src, OutputStream os, String charsetName, boolean includeSrc) throws IOException {
		 try (ZipArchiveOutputStream zos = new ZipArchiveOutputStream(os)) {
			 zos.setEncoding(charsetName); 
			 
			 byte [] buf = new byte[8 * 1024]; 
			 String name = ""; 
			 
			 Stack<File> stack = new Stack<File>(); 
			 File root ; 
			 if ( src.isDirectory() ) { 
				 if( includeSrc ){ 
					 stack.push(src); 
					 root = src.getParentFile(); 
				 } 
				 else { 
					 File [] fs = src.listFiles(); 
					 if(fs != null) {
						 for (int i = 0; i < fs.length; i++) { 
							 stack.push(fs[i]); 
						 }
					 }
					 root = src; 
				 } 
			 } else { 
				 stack.push(src); 
				 root = src.getParentFile(); 
			 } 
			 
			 int length ; 
			 
			 while ( !stack.isEmpty() ){ 
				 File f = stack.pop(); 
				 if(root != null) {
				 	name = toPath(root, f);
				 }
				 if ( f.isDirectory()){ 
					 debug ("dir  : " + name); 
					 File [] fs = f.listFiles(); 
					 
					 if (fs != null) {
						 for (int i = 0; i < fs.length; i++) { 
							 if ( fs[i].isDirectory() ) stack.push(fs[i]); 
							 else stack.add(0, fs[i]); 
						 } 
						 
					 }
				 } else { 
					 debug("file : " + name); 
					 ZipArchiveEntry ze = new ZipArchiveEntry(name);
					 zos.putArchiveEntry(ze); 
					 try (FileInputStream fis = new FileInputStream(f)) {
	                    while ( (length = fis.read(buf, 0, buf.length)) >= 0 ){ 
							 zos.write(buf, 0, length); 
	                    }
                    }
					 
					 zos.closeArchiveEntry(); 
				 } 
			 } 
			 
		 }
		 
	} 
	 
	// 리스트로 파일을 받아 zip로 압축 
	public void zip(List<File> src, OutputStream os) throws IOException { 
		ZipArchiveOutputStream zos = new ZipArchiveOutputStream(os); 
		zos.setEncoding(Charset.defaultCharset().name()); 
		FileInputStream fis = null; 
	
		int length; 
		ZipArchiveEntry ze; 
		byte[] buf = new byte[8 * 1024]; 
	
		if (src.size() > 0) { 
	
			for (int i = 0; i < src.size(); i++) { 
				try {
	                System.out.println("name: " + src.get(i).getName()); 
	                ze = new ZipArchiveEntry(src.get(i).getName()); 
	                zos.putArchiveEntry(ze); 

	                fis = new FileInputStream(src.get(i)); 
	                while ((length = fis.read(buf, 0, buf.length)) >= 0) { 
	                    zos.write(buf, 0, length); 
	                }
	            } finally {
	                if (fis != null) {
	                    fis.close();     // 파일마다 닫기
	                    fis = null;
	                }
	                zos.closeArchiveEntry();  // entry도 매 루프마다 닫기
	            }
			} 
		}
		
		zos.close(); 
	} 
 
	private String toPath(File root, File dir){ 
		String path = dir.getAbsolutePath(); 
		path = path.substring(root.getAbsolutePath().length()).replace(File.separatorChar, '/'); 
		if ( path.startsWith("/")) path = path.substring(1); 
		if ( dir.isDirectory() && !path.endsWith("/")) path += "/" ; 
		return path ; 
	} 
	
	private static void debug(String msg){ 
		if( debug ) System.out.println(msg); 
	} 

} 
