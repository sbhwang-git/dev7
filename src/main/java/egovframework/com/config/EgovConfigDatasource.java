package egovframework.com.config;

import javax.annotation.PostConstruct;
import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.annotation.PropertySources;
import org.springframework.core.env.Environment;

import com.zaxxer.hikari.HikariDataSource;

/**
 * @ClassName : EgovConfigAppDatasource.java
 * @Description : DataSource 설정
 */
@Configuration
@PropertySources({
	@PropertySource("classpath:/application-${spring.profiles.active}.properties")
})
public class EgovConfigDatasource {

	@Autowired
	Environment env;
	
	private String dbType;

	//학교누리집
	private String schClassName;
	private String schUrl;
	private String schUserName;
	private String schPassword;
	private String schMinimum;
	private String schMaximum;
	private String schConnection;
	private String schIdle;
	private String schLifetime;
	private String schKeepalive;
	private String schValidation;
	private String schPoolname;
	
	@PostConstruct
	void init() {
		dbType = env.getProperty("Globals.DbType");
		
		schClassName = env.getProperty("Globals." + dbType + "Sch.DriverClassName");
		schUrl = env.getProperty("Globals." + dbType + "Sch.Url");
		schUserName = env.getProperty("Globals." + dbType + "Sch.UserName");
		schPassword = env.getProperty("Globals." + dbType + "Sch.Password");
		schMinimum = env.getProperty("Globals." + dbType + "Sch.hikari.minimum-idle");
		schMaximum = env.getProperty("Globals." + dbType + "Sch.hikari.maximum-pool-size");
		schConnection = env.getProperty("Globals." + dbType + "Sch.hikari.connection-timeout");
		schIdle = env.getProperty("Globals." + dbType + "Sch.hikari.idle-timeout");
		schLifetime = env.getProperty("Globals." + dbType + "Sch.hikari.max-lifetime");
		schKeepalive = env.getProperty("Globals." + dbType + "Sch.hikari.keepalive-time");
		schValidation = env.getProperty("Globals." + dbType + "Sch.hikari.validation-timeout");
		schPoolname = env.getProperty("Globals." + dbType + "Sch.hikari.pool-name");
		
	}

	/**
	 * @return [학교누리집 dataSource 설정] schDataSource 설정
	 */
	@Bean(name = "schDataSource")
	public DataSource schDataSource() {
		HikariDataSource schDataSource = new HikariDataSource();
		schDataSource.setDriverClassName(schClassName);
		schDataSource.setJdbcUrl(schUrl);
		schDataSource.setUsername(schUserName);
		schDataSource.setPassword(schPassword);

		// Hikari 전용 옵션들
		if (schMinimum != null) schDataSource.setMinimumIdle(Integer.parseInt(schMinimum));
		if (schMaximum != null) schDataSource.setMaximumPoolSize(Integer.parseInt(schMaximum));
		if (schConnection != null) schDataSource.setConnectionTimeout(Long.parseLong(schConnection));
		if (schIdle != null) schDataSource.setIdleTimeout(Long.parseLong(schIdle));
		if (schLifetime != null) schDataSource.setMaxLifetime(Long.parseLong(schLifetime));
		if (schKeepalive != null) schDataSource.setKeepaliveTime(Long.parseLong(schKeepalive));
		if (schValidation != null) schDataSource.setValidationTimeout(Long.parseLong(schValidation));
		if (schPoolname != null) schDataSource.setPoolName(schPoolname);
	    
		return schDataSource;
	}

}
