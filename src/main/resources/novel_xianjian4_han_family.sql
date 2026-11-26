-- ============================================================
-- 《仙剑奇侠传四同人》韩家扩展
-- 新增 6 人：韩北陵（父，已故）、苏婉（母）、韩菱芷（姐）、韩菱蕊（妹）、
--           韩北雁（姑妈）、苏湄（姨妈）
-- 同步修正韩菱纱“独女/父母早亡”的旧设定
-- 新增 20 条关系
-- ============================================================

START TRANSACTION;

-- 旧文案修正
UPDATE novel_family_member
SET title = '韩家幼女·盗墓少女',
    bio = '父亲韩北陵在她三岁那年探墓遇塌方身亡，母亲苏婉被娘家接回寿阳城中，后改嫁盐商，与韩家断了往来；三个姐妹里她最小，由伯父韩北旷养大。自幼学了一身探墓本事；嘴快心热，见钱眼开却从不坑朋友。她最大的心愿是找到传说中的长生之法，嘴上说是为了赚钱，心里其实是不想再送走身边的人。'
WHERE novel_id = 5 AND family_id = 21 AND name = '韩菱纱' AND deleted = 0;

UPDATE novel_family_member
SET bio = '明面是韩家村村长，暗里仍带人下墓；粗豪仗义，亡弟留下三个女儿，他最疼最小的菱纱，又管不住她，常被气得跳脚。他嘴上说菱纱再闯祸就不管了，转头还是把最好的探墓家伙留给她。'
WHERE novel_id = 5 AND family_id = 21 AND name = '韩北旷' AND deleted = 0;

UPDATE novel_family
SET background = '韩家祖上是守陵人，后来靠探墓营生。韩守陵一生探过十七座古墓，金盆洗手后在村里守着一座无名古墓。韩北旷接家后明面做村长，暗里仍带人下墓；亡弟韩北陵早年死在塌方里，留下三个女儿，最小的菱纱由他养大。'
WHERE novel_id = 5 AND id = 21 AND deleted = 0;

-- ---------------- 新增成员 ----------------
INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '韩北陵', '字守拙', 'M', 'G2', '韩家前代探墓好手（已故）', 'MINOR_SUPPORT', 45,
 '["胆大","寡言","疼女儿"]', '生前身形精瘦，左眉一道旧疤，手指关节粗大',
 '韩守陵次子、韩北旷之弟，韩家上一辈最好的探墓好手。菱纱三岁那年，他在一座无名墓里遇上塌方，没能出来。村里人说他是破了墓里的规矩，他自己临下墓前只说了一句：孩子在等我回去。',
 0, 0, 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_fa := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '苏婉', '苏氏', 'F', 'G2', '韩门苏氏·菱纱之母', 'MINOR_SUPPORT', 44,
 '["柔顺","要强","避世"]', '素净布衣，发髻挽得整齐，眼角有细纹，说话总先看一眼门外',
 '寿阳苏家女，韩北陵之妻。丈夫死后被娘家接回城中，后改嫁一位盐商，从此与韩家村断了往来。她每年托人往村里捎一次钱，从不署名；菱纱知道是谁，但从不提起。',
 0, 0, 5, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_ma := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '韩菱芷', '韩家长女', 'F', 'G3', '韩家长女·嫁寿阳绸商', 'MINOR_SUPPORT', 24,
 '["稳重","节俭","护妹"]', '眉眼与菱纱有七分像，却梳着妇人髻，衣着干净妥帖',
 '韩菱纱的姐姐，父亲死后随母亲去了城里，及笄后嫁给寿阳一家绸商。她嘴上嫌妹妹探墓不体面，每次回村还是悄悄往菱纱的皮囊里塞银子，说这是借的，不用还。',
 0, 0, 6, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_zhi := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '韩菱蕊', '韩家幼女', 'F', 'G3', '韩家幼女', 'MINOR_SUPPORT', 16,
 '["怯生","好奇","黏人"]', '个头还没长开，扎两条短辫，总跟在菱纱身后半步',
 '韩菱纱的妹妹，父亲死后留在韩家村，由伯父和姐姐轮流看着。胆子小，却最爱听探墓的故事，偷偷把菱纱的旧罗盘藏在枕头底下，说长大也要下墓。',
 0, 0, 7, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_rui := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '韩北雁', '韩氏', 'F', 'G2', '韩家姑母·嫁洛阳茶商', 'MINOR_SUPPORT', 43,
 '["嘴碎","心热","爱管闲事"]', '身形富态，穿暗红褙子，腕上一只沉甸甸的银镯',
 '韩守陵的女儿、韩北陵的妹妹，早年嫁到洛阳做茶商妇。每年清明回村一趟，嫌菱纱野、嫌菱蕊瘦、嫌韩北旷不会教孩子，临走却把三个侄女的衣裳料子都置办齐了。',
 0, 0, 8, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_gu := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(21, 5, '苏湄', '苏家绣娘', 'F', 'G2', '苏家绣坊掌柜·菱纱姨母', 'MINOR_SUPPORT', 42,
 '["精明","嘴利","护外甥"]', '一身靛青绣裙，指上戴着顶针，说话快，算账更快',
 '苏婉的妹妹，在寿阳城里开一间苏绣坊。姐姐改嫁后不与韩家来往，她却不避讳，常年托人给菱纱捎钱捎药；见了菱纱就骂她野，骂完又留她吃饭。她常说苏家的女儿不能让人看轻。',
 0, 0, 9, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_yi := LAST_INSERT_ID();

-- 取已有成员 id
SELECT id INTO @h_g1 FROM novel_family_member WHERE family_id=21 AND novel_id=5 AND name='韩守陵' AND deleted=0;
SELECT id INTO @h_head2 FROM novel_family_member WHERE family_id=21 AND novel_id=5 AND name='韩北旷' AND deleted=0;
SELECT id INTO @h_k2 FROM novel_family_member WHERE family_id=21 AND novel_id=5 AND name='韩菱纱' AND deleted=0;

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(5, 'MEMBER', @h_g1, 'MEMBER', @h_fa, 'FATHER_SON', '韩守陵之子韩北陵', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_fa, 'MEMBER', @h_ma, 'SPOUSE', '韩北陵与妻子苏婉', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_fa, 'MEMBER', @h_k2, 'FATHER_DAUGHTER', '韩北陵之女韩菱纱', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_fa, 'MEMBER', @h_zhi, 'FATHER_DAUGHTER', '韩北陵长女韩菱芷', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_fa, 'MEMBER', @h_rui, 'FATHER_DAUGHTER', '韩北陵幼女韩菱蕊', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_ma, 'MEMBER', @h_k2, 'MOTHER_DAUGHTER', '苏婉之女韩菱纱', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_ma, 'MEMBER', @h_zhi, 'MOTHER_DAUGHTER', '苏婉长女韩菱芷', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_ma, 'MEMBER', @h_rui, 'MOTHER_DAUGHTER', '苏婉幼女韩菱蕊', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_fa, 'MEMBER', @h_gu, 'BROTHER_SISTER', '韩北陵与妹妹韩北雁（兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_ma, 'MEMBER', @h_yi, 'SISTERS', '苏婉与妹妹苏湄（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_zhi, 'MEMBER', @h_k2, 'SISTERS', '韩菱芷与妹妹韩菱纱（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_k2, 'MEMBER', @h_rui, 'SISTERS', '韩菱纱与妹妹韩菱蕊（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_zhi, 'MEMBER', @h_rui, 'SISTERS', '韩菱芷与妹妹韩菱蕊（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_head2, 'MEMBER', @h_fa, 'BROTHERS', '韩北旷与弟弟韩北陵（兄弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_head2, 'MEMBER', @h_gu, 'BROTHER_SISTER', '韩北旷与妹妹韩北雁（兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_g1, 'MEMBER', @h_gu, 'FATHER_DAUGHTER', '韩守陵之女韩北雁', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_head2, 'MEMBER', @h_zhi, 'UNCLE_NEPHEW', '韩北旷与侄女韩菱芷（伯父与侄女）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_head2, 'MEMBER', @h_rui, 'UNCLE_NEPHEW', '韩北旷与侄女韩菱蕊（伯父与侄女）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_g1, 'MEMBER', @h_zhi, 'GRANDPARENT', '韩守陵与孙女韩菱芷', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @h_g1, 'MEMBER', @h_rui, 'GRANDPARENT', '韩守陵与孙女韩菱蕊', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

COMMIT;
