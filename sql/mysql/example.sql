/*
 Navicat Premium Dump SQL

 模块：环境保护监测预警模块
 说明：包含建表 + 菜单 SQL（system_menu）
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for environment_pollution_source
-- ----------------------------
DROP TABLE IF EXISTS `environment_pollution_source`;
CREATE TABLE `environment_pollution_source`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '污染源名称',
  `category` varchar(50) NULL DEFAULT NULL COMMENT '污染源分类',
  `enterprise_name` varchar(100) NULL DEFAULT NULL COMMENT '企业名称',
  `location` varchar(200) NULL DEFAULT NULL COMMENT '具体位置',
  `device_no` varchar(50) NULL DEFAULT NULL COMMENT '排放口/设备编号',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0 正常 1 停用）',
  `remark` varchar(500) NULL DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '污染源档案' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for environment_pollution_monitor_record
-- ----------------------------
DROP TABLE IF EXISTS `environment_pollution_monitor_record`;
CREATE TABLE `environment_pollution_monitor_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `source_id` bigint NOT NULL COMMENT '污染源ID',
  `pollutant` varchar(50) NOT NULL COMMENT '污染物名称',
  `flow_rate` decimal(18, 6) NOT NULL COMMENT '流量',
  `flow_unit` varchar(20) NULL DEFAULT NULL COMMENT '流量单位',
  `concentration` decimal(18, 6) NOT NULL COMMENT '浓度',
  `concentration_unit` varchar(20) NULL DEFAULT NULL COMMENT '浓度单位',
  `emission_amount` decimal(18, 6) NULL DEFAULT NULL COMMENT '排放量（自动计算）',
  `record_time` datetime NOT NULL COMMENT '记录时间',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0 正常 1 停用）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_source_id`(`source_id` ASC) USING BTREE,
  INDEX `idx_record_time`(`record_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '污染源监测记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for environment_air_monitor_record
-- ----------------------------
DROP TABLE IF EXISTS `environment_air_monitor_record`;
CREATE TABLE `environment_air_monitor_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `site_name` varchar(100) NOT NULL COMMENT '监测点名称/区域',
  `pm25` decimal(18, 6) NULL DEFAULT NULL COMMENT 'PM2.5',
  `so2` decimal(18, 6) NULL DEFAULT NULL COMMENT 'SO2',
  `nox` decimal(18, 6) NULL DEFAULT NULL COMMENT 'NOx',
  `record_time` datetime NOT NULL COMMENT '记录时间',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0 正常 1 停用）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record_time`(`record_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '大气监测记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for environment_water_monitor_record
-- ----------------------------
DROP TABLE IF EXISTS `environment_water_monitor_record`;
CREATE TABLE `environment_water_monitor_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `site_name` varchar(100) NOT NULL COMMENT '监测点名称/区域',
  `ph` decimal(18, 6) NOT NULL COMMENT 'PH',
  `dissolved_oxygen` decimal(18, 6) NOT NULL COMMENT '溶解氧（mg/L）',
  `cod` decimal(18, 6) NULL DEFAULT NULL COMMENT 'COD（mg/L）',
  `ammonia_nitrogen` decimal(18, 6) NULL DEFAULT NULL COMMENT '氨氮（mg/L）',
  `record_time` datetime NOT NULL COMMENT '记录时间',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0 正常 1 停用）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record_time`(`record_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '水情监测记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for environment_solid_waste_record
-- ----------------------------
DROP TABLE IF EXISTS `environment_solid_waste_record`;
CREATE TABLE `environment_solid_waste_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `waste_type` varchar(100) NOT NULL COMMENT '固废类型',
  `quantity` decimal(18, 6) NOT NULL COMMENT '数量',
  `unit` varchar(20) NULL DEFAULT NULL COMMENT '单位',
  `storage_location` varchar(200) NULL DEFAULT NULL COMMENT '存储位置',
  `treatment_status` varchar(100) NULL DEFAULT NULL COMMENT '处理状态',
  `transfer_destination` varchar(200) NULL DEFAULT NULL COMMENT '转移去向',
  `record_time` datetime NOT NULL COMMENT '记录时间',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态（0 正常 1 停用）',
  `creator` varchar(64) NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record_time`(`record_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '固废监测记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- 环境保护监测预警模块 - 菜单 SQL
-- 注：除按钮外，有功能按钮的【展开的最末级】才是功能菜单类型，其余为目录类型
-- ----------------------------

-- 菜单导入（不指定 id，依赖自增 id，使用 LAST_INSERT_ID() 维护 parent_id）
SET @env_root_id := NULL;
SET @env_preview_id := NULL;
SET @env_archive_id := NULL;
SET @env_pollution_monitor_menu_id := NULL;
SET @env_air_monitor_menu_id := NULL;
SET @env_water_monitor_menu_id := NULL;
SET @env_solid_monitor_menu_id := NULL;
SET @env_pollution_archive_menu_id := NULL;

-- 顶级-目录类型：环境保护监测预警模块
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('环境保护监测预警模块', '', 1, 60, 0, '/environment', 'ep:trend-charts', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_root_id := LAST_INSERT_ID();

-- 二级-目录类型：环保监测预览
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('环保监测预览', '', 1, 1, @env_root_id, 'monitor-preview', 'ep:data-board', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_preview_id := LAST_INSERT_ID();

-- 三级-功能菜单类型：污染源监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('污染源监测', '', 2, 1, @env_preview_id, 'pollution-source-monitor', 'ep:location', 'environment/monitor/pollution-source/index', 'EnvPollutionSourceMonitor', 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_pollution_monitor_menu_id := LAST_INSERT_ID();

-- 三级-功能菜单类型：大气监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('大气监测', '', 2, 2, @env_preview_id, 'air-monitor', 'ep:cloudy', 'environment/monitor/air/index', 'EnvAirMonitor', 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_air_monitor_menu_id := LAST_INSERT_ID();

-- 三级-功能菜单类型：水情监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('水情监测', '', 2, 3, @env_preview_id, 'water-monitor', 'ep:watermelon', 'environment/monitor/water/index', 'EnvWaterMonitor', 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_water_monitor_menu_id := LAST_INSERT_ID();

-- 三级-功能菜单类型：固废监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('固废监测', '', 2, 4, @env_preview_id, 'solid-waste-monitor', 'ep:delete', 'environment/monitor/solid/index', 'EnvSolidWasteMonitor', 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_solid_monitor_menu_id := LAST_INSERT_ID();

-- 二级-目录类型：环保档案
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('环保档案', '', 1, 2, @env_root_id, 'archive', 'ep:document', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_archive_id := LAST_INSERT_ID();

-- 三级-功能菜单类型：污染源档案
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('污染源档案', '', 2, 1, @env_archive_id, 'pollution-source-archive', 'ep:collection', 'environment/archive/pollution-source/index', 'EnvPollutionSourceArchive', 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');
SET @env_pollution_archive_menu_id := LAST_INSERT_ID();

-- 按钮：污染源监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('污染源监测查询', 'environment:pollution-monitor:query', 3, 1, @env_pollution_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源监测新增', 'environment:pollution-monitor:create', 3, 2, @env_pollution_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源监测修改', 'environment:pollution-monitor:update', 3, 3, @env_pollution_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源监测删除', 'environment:pollution-monitor:delete', 3, 4, @env_pollution_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源监测导出', 'environment:pollution-monitor:export', 3, 5, @env_pollution_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');

-- 按钮：大气监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('大气监测查询', 'environment:air-monitor:query', 3, 1, @env_air_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('大气监测新增', 'environment:air-monitor:create', 3, 2, @env_air_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('大气监测修改', 'environment:air-monitor:update', 3, 3, @env_air_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('大气监测删除', 'environment:air-monitor:delete', 3, 4, @env_air_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('大气监测导出', 'environment:air-monitor:export', 3, 5, @env_air_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');

-- 按钮：水情监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('水情监测查询', 'environment:water-monitor:query', 3, 1, @env_water_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('水情监测新增', 'environment:water-monitor:create', 3, 2, @env_water_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('水情监测修改', 'environment:water-monitor:update', 3, 3, @env_water_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('水情监测删除', 'environment:water-monitor:delete', 3, 4, @env_water_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('水情监测导出', 'environment:water-monitor:export', 3, 5, @env_water_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');

-- 按钮：固废监测
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('固废监测查询', 'environment:solid-monitor:query', 3, 1, @env_solid_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('固废监测新增', 'environment:solid-monitor:create', 3, 2, @env_solid_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('固废监测修改', 'environment:solid-monitor:update', 3, 3, @env_solid_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('固废监测删除', 'environment:solid-monitor:delete', 3, 4, @env_solid_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('固废监测导出', 'environment:solid-monitor:export', 3, 5, @env_solid_monitor_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');

-- 按钮：污染源档案
INSERT INTO `ruoyi-vue-pro`.`system_menu`
(`name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`)
VALUES
('污染源档案查询', 'environment:pollution-archive:query', 3, 1, @env_pollution_archive_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源档案新增', 'environment:pollution-archive:create', 3, 2, @env_pollution_archive_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源档案修改', 'environment:pollution-archive:update', 3, 3, @env_pollution_archive_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源档案删除', 'environment:pollution-archive:delete', 3, 4, @env_pollution_archive_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0'),
('污染源档案导出', 'environment:pollution-archive:export', 3, 5, @env_pollution_archive_menu_id, '', '', NULL, NULL, 0, b'1', b'1', b'1', 'admin', NOW(), 'admin', NOW(), b'0');

SET FOREIGN_KEY_CHECKS = 1;

