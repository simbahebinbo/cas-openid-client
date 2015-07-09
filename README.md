# cas-openid-client
在cas-overlay基础上, 根据文档配置的支持openid协议的客户端。
cas文档：http://jasig.github.io/cas/4.0.x/index.html 
cas构建基础：https://github.com/lansheng228/cas-overlay
构建命令：mvn clean package 
将生成的war包，放到/var/lib/tomcat7/webapps/下， 重启tomcat。
访问http://localhost:8080/cas-openid-client即可。
