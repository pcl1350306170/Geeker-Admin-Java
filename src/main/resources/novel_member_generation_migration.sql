-- ================================================================
-- 辈分拆分为「代数 + 字辈」迁移脚本（MySQL 8.0+，执行一次即可）
-- 新库直接导入 geeker_admin_full.sql 时已含最终结构，无需执行本脚本
-- ================================================================
USE `geeker_admin`;

-- 1. 新增字辈列
ALTER TABLE `novel_family_member`
  ADD COLUMN `generation_name` varchar(50) DEFAULT NULL COMMENT '字辈（辈分称谓，如玄字辈）' AFTER `generation`;

-- 2. 不含数字的旧辈分（如「玄字辈」）整体视为字辈，搬到 generation_name
UPDATE `novel_family_member`
   SET `generation_name` = `generation`,
       `generation` = NULL
 WHERE `generation` IS NOT NULL
   AND TRIM(`generation`) <> ''
   AND `generation` NOT REGEXP '[0-9]';

-- 3. 含数字的旧辈分（如 G1 / 第三代）统一为纯数字代数
UPDATE `novel_family_member`
   SET `generation` = REGEXP_SUBSTR(`generation`, '[0-9]+')
 WHERE `generation` IS NOT NULL
   AND `generation` REGEXP '[0-9]';
