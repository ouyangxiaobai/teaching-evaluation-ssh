# 网上教学评价与教务管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/53068) · [GitHub](https://github.com/ouyangxiaobai/teaching-evaluation-ssh) · [Gitee](https://gitee.com/asdfasdasdfe/teaching-evaluation-ssh)

系统将教学评价与教务资料维护集中在同一站点。LoginAction 处理登录，AdminAction 组织管理操作，ImportExcelAction 和 ExportExcelAction 对应表格导入与导出。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 评教入口

![评教入口](docs/1.png)

### 评价表单

![评价表单](docs/2.png)

### 教务资料维护

![教务资料维护](docs/3.png)

### 查询列表

![查询列表](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 3 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE evaluate CHARACTER SET utf8mb4;
USE evaluate;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 编辑 [数据库参数](src/prop/database.properties)，检查数据库用户和连接地址，确保 prop 目录随源码部署。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/StuManage`，访问 `http://localhost:8080/StuManage/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

用虚构教师和学生建立测试课程，填写一次评价，再进入管理端核对汇总结果。仅导出模拟资料。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
activation.jar
antlr.jar
commons-beanutils.jar
commons-collections-3.2.jar
commons-dbcp-1.2.2.jar
commons-digester.jar
commons-fileupload-1.2.1.jar
commons-jexl-2.1.1.jar
commons-jwn.jar
commons-logging-1.0.4.jar
commons-logging-api-1.1.jar
commons-logging.jar
commons-pool-1.1.jar
commons-validator.jar
freemarker-2.3.15.jar
jakarta-oro.jar
jstl.jar
jxl-2.6.6.jar
jxls-core-1.0.jar
jxls-reader-1.0.jar
log4j-1.2.14.jar
mysql-connector-java-5.1.29.jar
poi-3.8-20120326.jar
poi-examples-3.8-20120326.jar
poi-excelant-3.8-20120326.jar
poi-ooxml-3.8-20120326.jar
poi-ooxml-schemas-3.8-20120326.jar
poi-scratchpad-3.8-20120326.jar
standard.jar
struts2-core-2.1.8.jar
struts2-json-plugin-2.1.8.jar
xwork-core-2.1.6.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
