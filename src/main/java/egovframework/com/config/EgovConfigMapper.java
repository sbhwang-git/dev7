package egovframework.com.config;

import java.io.IOException;

import javax.annotation.PostConstruct;
import javax.sql.DataSource;

import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.log4j.Logger;
import org.mybatis.spring.SqlSessionFactoryBean;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Lazy;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.annotation.PropertySources;
import org.springframework.core.env.Environment;
import org.springframework.core.io.support.PathMatchingResourcePatternResolver;
import org.springframework.jdbc.support.lob.DefaultLobHandler;

/**
 * @ClassName : EgovConfigAppMapper.java
 * @Description : Mapper 설정
 */
@Configuration
@PropertySources({
	@PropertySource("classpath:/application-${spring.profiles.active}.properties")
})
public class EgovConfigMapper {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Autowired
	@Qualifier("schDataSource")
	DataSource schDataSource;

	@Autowired
	Environment env;

	private String dbType;
	
	@PostConstruct
	void init() {
		dbType = env.getProperty("Globals.DbType");
	}

	@Bean
	@Lazy
	public DefaultLobHandler lobHandler() {
		return new DefaultLobHandler();
	}
	
	// 기본
	@Bean(name = {"sqlSession", "egov.sqlSession"})
	public SqlSessionFactoryBean sqlSession() {
		SqlSessionFactoryBean sqlSessionFactoryBean = new SqlSessionFactoryBean();
		sqlSessionFactoryBean.setDataSource(schDataSource);

		PathMatchingResourcePatternResolver pathMatchingResourcePatternResolver = new PathMatchingResourcePatternResolver();

		sqlSessionFactoryBean.setConfigLocation(
		pathMatchingResourcePatternResolver.getResource("classpath:/egovframework/mapper/config/mapper-config.xml"));

		try {
			sqlSessionFactoryBean.setMapperLocations(pathMatchingResourcePatternResolver.getResources("classpath:/egovframework/mapper/" + dbType + "/**/*_" + dbType + ".xml"));
		} catch (IOException e) {
			log.error("매퍼 로딩 실패", e);
		}

		return sqlSessionFactoryBean;
	}
	
	@Bean
	public SqlSessionTemplate egovSqlSessionTemplate(@Qualifier("sqlSession") SqlSessionFactory sqlSession) {
		SqlSessionTemplate sqlSessionTemplate = new SqlSessionTemplate(sqlSession);
		return sqlSessionTemplate;
	}
	
	// 학교누리집
	@Bean(name = "schSqlSession")
	public SqlSessionFactoryBean schSqlSession() {
		SqlSessionFactoryBean sqlSessionFactoryBean = new SqlSessionFactoryBean();
		sqlSessionFactoryBean.setDataSource(schDataSource);

		PathMatchingResourcePatternResolver pathMatchingResourcePatternResolver = new PathMatchingResourcePatternResolver();

		sqlSessionFactoryBean.setConfigLocation(
		pathMatchingResourcePatternResolver.getResource("classpath:/egovframework/mapper/config/mapper-config.xml"));

		try {
			sqlSessionFactoryBean.setMapperLocations(pathMatchingResourcePatternResolver.getResources("classpath:/egovframework/mapper/" + dbType + "/nfu/sch/**/*_" + dbType + ".xml"));
		} catch (IOException e) {
			log.error("매퍼 로딩 실패", e);
		}

		return sqlSessionFactoryBean;
	}

	@Bean
	public SqlSessionTemplate schSqlSessionTemplate(@Qualifier("schSqlSession") SqlSessionFactory sqlSession) {
		SqlSessionTemplate sqlSessionTemplate = new SqlSessionTemplate(sqlSession);
		return sqlSessionTemplate;
	}
	
}
