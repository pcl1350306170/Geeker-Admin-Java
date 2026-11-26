-- ============================================================
-- 《烟雨江湖》洛阳赵氏：沈玉容两个女儿
-- 赵琪（24，长女）、赵雨（18，三小姐）
-- 新增 2 人、9 条关系
-- ============================================================

START TRANSACTION;

SET @sort_base := (SELECT MAX(sort) FROM novel_family_member WHERE novel_id=4 AND family_id=11 AND deleted=0);

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(11, 4, '赵琪', '赵大小姐', 'F', 'G3', '赵家长女·盐引账房', 'MINOR_SUPPORT', 24,
 '["沉稳","精明","护妹"]', '身量高挑，常穿月白衫裙，腕上一只旧银镯，说话慢条斯理',
 '沈玉容的长女，赵家盐引账房的实际掌事人。自幼跟着母亲学算账，十六岁便能独自核对一船盐引，比弟弟明远还像当家人。她不爱抛头露面，却把几房的开支记得清清楚楚；唯一护不住的是妹妹赵雨的婚事，一提就皱眉。',
 0, 0, @sort_base + 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @zhao_qi := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(11, 4, '赵雨', '赵三小姐', 'F', 'G3', '赵家三小姐', 'MINOR_SUPPORT', 18,
 '["娇憨","任性","心软"]', '圆脸杏眼，爱穿鹅黄衣裙，鬓边常别一朵新摘的栀子',
 '沈玉容的幼女，赵家最小的女儿。被母亲和姐姐护得太好，性子娇憨任性；最烦账房里的算盘声，却能记住洛阳城里每一家点心铺的招牌。她偷偷喜欢江湖上的事，缠着赵明远讲镖局的故事，被赵琪撞见就要挨一顿说。',
 0, 0, @sort_base + 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @zhao_yu := LAST_INSERT_ID();

-- 取已有成员 id
SELECT id INTO @z_js FROM novel_family_member WHERE novel_id=4 AND family_id=11 AND name='赵承宗' AND deleted=0;
SELECT id INTO @z_syr FROM novel_family_member WHERE novel_id=4 AND family_id=11 AND name='沈玉容' AND deleted=0;
SELECT id INTO @z_my FROM novel_family_member WHERE novel_id=4 AND family_id=11 AND name='赵明远' AND deleted=0;
SELECT id INTO @z_mx FROM novel_family_member WHERE novel_id=4 AND family_id=11 AND name='赵明萱' AND deleted=0;

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(4, 'MEMBER', @z_js, 'MEMBER', @zhao_qi, 'FATHER_DAUGHTER', '赵承宗长女赵琪', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @z_syr, 'MEMBER', @zhao_qi, 'MOTHER_DAUGHTER', '沈玉容长女赵琪', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @z_js, 'MEMBER', @zhao_yu, 'FATHER_DAUGHTER', '赵承宗幼女赵雨', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @z_syr, 'MEMBER', @zhao_yu, 'MOTHER_DAUGHTER', '沈玉容幼女赵雨', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @zhao_qi, 'MEMBER', @zhao_yu, 'SISTERS', '赵琪与妹妹赵雨（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @zhao_qi, 'MEMBER', @z_my, 'SISTER_BROTHER', '赵琪与弟弟赵明远（姐弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @zhao_qi, 'MEMBER', @z_mx, 'SISTERS', '赵琪与妹妹赵明萱（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @z_mx, 'MEMBER', @zhao_yu, 'SISTERS', '赵明萱与妹妹赵雨（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(4, 'MEMBER', @z_my, 'MEMBER', @zhao_yu, 'BROTHER_SISTER', '赵明远与妹妹赵雨（兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

COMMIT;
