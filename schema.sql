CREATE TABLE `clazz`  (
  `clazz_id` int(11) NOT NULL AUTO_INCREMENT,
  `clazz_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `note` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`clazz_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

CREATE TABLE `evaluate`  (
  `evaluate_id` int(11) NOT NULL AUTO_INCREMENT,
  `evaluate_year` int(11) NULL DEFAULT NULL,
  `evaluate_year_half` int(11) NULL DEFAULT NULL,
  `teacher_id` int(11) NULL DEFAULT NULL,
  `student_id` int(11) NULL DEFAULT NULL,
  `quality_score` int(11) NULL DEFAULT NULL,
  `post_score` int(11) NULL DEFAULT NULL,
  `skill_score` int(11) NULL DEFAULT NULL,
  `coach_score` int(11) NULL DEFAULT NULL,
  `plan_score` int(11) NULL DEFAULT NULL,
  `effect_score` int(11) NULL DEFAULT NULL,
  `vivid_score` int(11) NULL DEFAULT NULL,
  `knowledge_score` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`evaluate_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

CREATE TABLE `user`  (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `user_pass` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `real_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `user_sex` int(11) NULL DEFAULT 1 COMMENT '1：男  2：女',
  `user_age` int(11) NULL DEFAULT 22,
  `clazz_id` int(11) NULL DEFAULT 0,
  `user_score` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `user_gscore` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `reg_date` datetime NULL DEFAULT '0000-00-00 00:00:00' COMMENT '2：管理员 1：注册用户',
  `user_type` int(11) NULL DEFAULT 1 COMMENT '1：学生 2：教师 3：系统管理员 ',
  `user_question` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `user_answer` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `note` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;