-- ============================================================
-- 《仙剑奇侠传四同人》云家族谱扩展
-- 新增 6 人：温玉娘（云苍妻）、云远（云苍胞弟，已故）、何秀娘（云远妻）、
--           云铮（云远长子、云芊芊/云菲菲之兄）、陆行舟（云汀兰夫）、云澈（云天河堂弟）
-- 新增 21 条关系
-- ============================================================

START TRANSACTION;

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '温玉娘', '温氏', 'F', 'G1', '云家老太夫人', 'MINOR_SUPPORT', 68,
 '["慈和","精明","护家"]', '银发梳得一丝不乱，穿深青褙子，手边一柄旧蒲扇',
 '云苍之妻，云天青与云汀兰的母亲。年轻时随云苍上青鸾峰，一手把云庐从三间草屋撑成如今的样子。她不管剑，只管家；云家三个男人都怕她，包括云苍。',
 0, 1, 13, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_pop := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '云远', '字行远', 'M', 'G1', '云家二老太爷（已故）', 'MINOR_SUPPORT', 55,
 '["温和","寡言","恋山"]', '生前清瘦，眉目与云苍有五分像，总穿一件洗旧的灰袍',
 '云苍胞弟，云芊芊、云菲菲、云铮的父亲。剑法不如兄长，脾气却比兄长好；早年在后山采药坠崖，留下妻子何秀娘与三个孩子。云苍把他葬在青鸾峰南坡，每年清明全家去扫。',
 0, 0, 14, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_yuan := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '何秀娘', '何氏', 'F', 'G1', '云家二老太太', 'MINOR_SUPPORT', 54,
 '["坚韧","寡言","勤恳"]', '鬓角花白，手上常年有针线与药草的痕迹',
 '云远之妻，丈夫坠崖后独自把三个孩子拉扯大，在云庐后山种一片药田。她话不多，谁提到云远，她就低头去锄药，锄着锄着，一上午就过去了。',
 0, 1, 15, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_he := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '云铮', '云家猎户', 'M', 'G2', '云家旁支·猎户', 'MINOR_SUPPORT', 38,
 '["直爽","好斗","讲义气"]', '肩宽背厚，脸上有一道旧伤，背一张猎弓',
 '云远与何秀娘的长子，云芊芊、云菲菲的兄长。不爱学剑，爱猎；在青鸾峰后山打猎，顺带巡山。他和云天河最投缘，两人常一起下山闯祸，回来一起挨温玉娘的蒲扇。',
 0, 1, 16, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_zheng := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '陆行舟', '云家姑爷', 'M', 'G2', '云家女婿·猎户', 'MINOR_SUPPORT', 40,
 '["憨厚","怕老婆","手巧"]', '中等身材，笑起来眼角有褶，腰间别一把编竹刀',
 '云汀兰的丈夫，原是山下猎户，入赘云家。怕老婆怕得理直气壮，说汀兰骂他是为他好；手巧，会编竹器，云庐的竹篮、竹篓、竹蜻蜓都出自他手。',
 0, 0, 17, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_lu := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '云澈', '云天河堂弟', 'M', 'G3', '云家孙辈·云天河堂弟', 'MINOR_SUPPORT', 12,
 '["机灵","嘴甜","爱哭"]', '圆脸，个头不高，手里总攥着一只竹蜻蜓',
 '云汀兰与陆行舟之子，云天河的堂弟。嘴甜机灵，最爱缠着云天河讲下山的事；胆子小，一听要下青鸾峰就哭，哭完又追着问什么时候出发。',
 0, 0, 18, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_che := LAST_INSERT_ID();

-- 取已有成员 id
SELECT id INTO @y_cang FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云苍' AND deleted=0;
SELECT id INTO @y_tianqing FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云天青' AND deleted=0;
SELECT id INTO @y_tlan FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云汀兰' AND deleted=0;
SELECT id INTO @y_th FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云天河' AND deleted=0;
SELECT id INTO @y_qian2 FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云芊芊' AND deleted=0;
SELECT id INTO @y_fei2 FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云菲菲' AND deleted=0;

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(5, 'MEMBER', @y_cang, 'MEMBER', @y_pop, 'SPOUSE', '云苍与妻子温玉娘', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_pop, 'MEMBER', @y_tianqing, 'MOTHER_SON', '温玉娘之子云天青', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_pop, 'MEMBER', @y_tlan, 'MOTHER_DAUGHTER', '温玉娘之女云汀兰', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_cang, 'MEMBER', @y_yuan, 'BROTHERS', '云苍与胞弟云远（兄弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_yuan, 'MEMBER', @y_he, 'SPOUSE', '云远与妻子何秀娘', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_yuan, 'MEMBER', @y_qian2, 'FATHER_DAUGHTER', '云远之女云芊芊', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_yuan, 'MEMBER', @y_fei2, 'FATHER_DAUGHTER', '云远之女云菲菲', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_he, 'MEMBER', @y_qian2, 'MOTHER_DAUGHTER', '何秀娘之女云芊芊', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_he, 'MEMBER', @y_fei2, 'MOTHER_DAUGHTER', '何秀娘之女云菲菲', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_yuan, 'MEMBER', @y_zheng, 'FATHER_SON', '云远长子云铮', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_he, 'MEMBER', @y_zheng, 'MOTHER_SON', '何秀娘之子云铮', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_zheng, 'MEMBER', @y_qian2, 'BROTHER_SISTER', '云铮与妹妹云芊芊（兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_zheng, 'MEMBER', @y_fei2, 'BROTHER_SISTER', '云铮与妹妹云菲菲（兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_zheng, 'MEMBER', @y_th, 'COUSIN_PATERNAL', '云铮与堂弟云天河（堂兄弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_cang, 'MEMBER', @y_zheng, 'UNCLE_NEPHEW', '云苍与侄云铮（伯父与侄）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_tianqing, 'MEMBER', @y_zheng, 'COUSIN_PATERNAL', '云天青与堂弟云铮（堂兄弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_tlan, 'MEMBER', @y_lu, 'SPOUSE', '云汀兰与丈夫陆行舟', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_lu, 'MEMBER', @y_che, 'FATHER_SON', '陆行舟之子云澈', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_tlan, 'MEMBER', @y_che, 'MOTHER_SON', '云汀兰之子云澈', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_th, 'MEMBER', @y_che, 'COUSIN_PATERNAL', '云天河与堂弟云澈（堂兄弟）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_lu, 'MEMBER', @y_zheng, 'CLOSE_FRIEND', '陆行舟与云铮（同住峰上的老友）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

UPDATE novel_family
SET background = '云家祖上以剑术立家，云苍曾任琼华派剑试客卿，后因不满门派内斗携家隐居青鸾峰。云苍之弟云远一家同住峰上，云远早年后山采药坠崖，留下妻子何秀娘与三个孩子，由云苍照看。云天青原为琼华弟子，因与夙玉相恋、又不愿门派借望舒剑行险，自逐出门，与妻隐居至今。'
WHERE novel_id = 5 AND id = 20 AND deleted = 0;

COMMIT;
