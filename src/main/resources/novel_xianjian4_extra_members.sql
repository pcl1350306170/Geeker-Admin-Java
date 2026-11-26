-- ============================================================
-- 《仙剑奇侠传四同人》补充角色
-- 云家（family_id=20）：云芊芊、云菲菲、杨幂、姜佩瑶、琴姬、楚寒镜、楚碧痕
-- 琼华派（family_id=23）：夙汐、夙莘
-- 合计新增 9 人、16 条关系
-- ============================================================

START TRANSACTION;

-- ---------------- 云家补充 ----------------
INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '云芊芊', '云天青堂妹', 'F', 'G2', '云家堂姑·双胞胎之姊', 'MINOR_SUPPORT', 36,
 '["爽朗","好动","嘴快"]', '与妹妹同脸同衣，唯一区别是左眉一颗小痣，惯束高马尾',
 '云天青的双胞胎堂妹，其父云远早逝，自幼由云苍带大。性子爽朗好动，是云家唯一能把云天河骗下山的人；嘴上老说堂兄云天青当年拐走夙玉不厚道，心里最佩服他。',
 0, 0, 6, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_qian := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '云菲菲', '云天青堂妹', 'F', 'G2', '云家堂姑·双胞胎之妹', 'MINOR_SUPPORT', 36,
 '["安静","细心","认死理"]', '与姐姐同脸同衣，发间常别一支素木簪，说话慢',
 '云芊芊的双胞胎妹妹，性子和姐姐相反，安静细心，掌云家的账与药。她认定的事九头牛也拉不回，比如认定夙玉当年不是叛门，只是选了另一条路。',
 0, 0, 7, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_fei := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '杨幂', '淮南王妃', 'F', 'G3', '淮南王陵·王妃残魂', 'MINOR_SUPPORT', 28,
 '["温婉","执念","疏离"]', '素白嫁衣，长发及腰，肌肤近乎透明，走路没有声音',
 '淮南王陵深处的王妃残魂，千年不散。云天河一行入陵时，他以九阳晶石之力助她重聚肉身；她记起的只有大婚那日的红烛与鼓乐，连自己的名字都是听陵中碑文才想起来的。她随云家下山，说不清是报恩，还是无处可去。',
 0, 0, 8, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_yang := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '姜佩瑶', '陈州姜氏', 'F', 'G3', '陈州殉情姜氏', 'MINOR_SUPPORT', 24,
 '["温顺","痴情","茫然"]', '素衣，腕上一道旧痕，眼神常空茫，见水便退',
 '陈州姜氏女，与心上人约好同死，投水后被云天河救回。为免她再寻短见，云天河请青阳长老封了她的记忆；她如今只记得自己姓姜，见了水就发抖，却不知道为什么。她常在夜里梦见一支红烛，醒来枕边是湿的。',
 0, 0, 9, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_jiang := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '琴姬', '陈州琴娘', 'F', 'G3', '江湖琴师', 'MINOR_SUPPORT', 26,
 '["清冷","痴情","傲气"]', '抱一面旧琴，素白衣裙，鬓边一支白玉簪，指腹有弦痕',
 '陈州琴师，琴艺绝伦，曾以一曲《子夜歌》名动一方；丈夫病故后携琴出走，在江湖上流浪。到青鸾峰脚下时被云天河收留，她说只借住一冬，结果住了三年。她从不弹《子夜歌》，谁点都不弹。',
 0, 0, 10, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_qin := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '楚寒镜', '楚氏长女', 'F', 'G3', '楚氏长女·云家客卿', 'MINOR_SUPPORT', 22,
 '["冷硬","护妹","嘴利"]', '高挑，眉眼锋利，惯穿深色劲装，腰后一对短刃',
 '江湖楚氏长女，带着妹妹碧痕四处寻医；性子冷硬，说话像刀，唯独对妹妹极软。因妹妹的病在青鸾峰落脚，替云家守山换药钱，嘴上说云家给的药钱太少，巡山却从没漏过一夜。',
 0, 0, 11, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_bing := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(20, 5, '楚碧痕', '楚氏次女', 'F', 'G3', '楚氏次女', 'MINOR_SUPPORT', 18,
 '["温软","怯生","懂事"]', '瘦弱，脸色偏白，常披一件过大的外袍，袖里藏着半截琴谱',
 '楚寒镜之妹，自幼体弱，跟着姐姐走遍江湖求医；话少，笑起来很轻。她偷偷学琴，说等病好了要弹给姐姐听，可那半截琴谱已经翻得起了毛边。',
 0, 0, 12, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_bih := LAST_INSERT_ID();

-- 取已有成员 id（变量不跨脚本保留）
SELECT id INTO @y_head FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云天青' AND deleted=0;
SELECT id INTO @y_k FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='云天河' AND deleted=0;
SELECT id INTO @y_w FROM novel_family_member WHERE family_id=20 AND novel_id=5 AND name='夙玉' AND deleted=0;
SELECT id INTO @q_head FROM novel_family_member WHERE family_id=23 AND novel_id=5 AND name='夙瑶' AND deleted=0;

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(5, 'MEMBER', @y_head, 'MEMBER', @y_qian, 'COUSIN_PATERNAL', '云天青与堂妹云芊芊（堂兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_head, 'MEMBER', @y_fei, 'COUSIN_PATERNAL', '云天青与堂妹云菲菲（堂兄妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_qian, 'MEMBER', @y_fei, 'SISTERS', '云芊芊与云菲菲（双胞胎姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_k, 'MEMBER', @y_yang, 'BENEFACTOR', '云天河以九阳晶石助王妃残魂复身（恩人）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_k, 'MEMBER', @y_jiang, 'BENEFACTOR', '云天河自陈州水底救回殉情姜氏（恩人）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_k, 'MEMBER', @y_qin, 'CLOSE_FRIEND', '云天河与琴姬（收留与知交）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_k, 'MEMBER', @y_bing, 'FELLOW', '云天河与楚寒镜（同路）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_k, 'MEMBER', @y_bih, 'FELLOW', '云天河与楚碧痕（同路）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_bing, 'MEMBER', @y_bih, 'SISTERS', '楚寒镜与楚碧痕（姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_yang, 'MEMBER', @y_jiang, 'FELLOW', '杨幂与姜佩瑶（同寄云家）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_qin, 'MEMBER', @y_bing, 'CLOSE_FRIEND', '琴姬与楚寒镜（同是漂泊人）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

-- ---------------- 琼华派补充：夙字辈 ----------------
INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(23, 5, '夙汐', '字静澜', 'F', 'G1', '琼华派夙字辈弟子·司礼', 'MINOR_SUPPORT', 40,
 '["温婉","谨慎","念旧"]', '素蓝道袍，发髻一丝不苟，腕间一串旧玉珠',
 '琼华派夙字辈弟子，掌门派礼仪与典册；性子温和，是夙字辈里唯一肯替夙玉说句话的人。她常年在藏书阁抄录门史，把夙玉那一页抄了又改，改了又抄，最后还是留着。',
 0, 0, 6, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_xi := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(23, 5, '夙莘', '字采薇', 'F', 'G1', '琼华派夙字辈弟子·药庐', 'MINOR_SUPPORT', 38,
 '["爽直","心软","怕事"]', '圆脸，鬓边别一朵干花，袖口常沾药汁',
 '琼华派夙字辈弟子，在药庐当值；嘴快心软，最怕门派里吵起来。她偷偷给下山的弟子塞伤药，被夙瑶罚过两次，还是照塞。她私下说过，夙玉当年若肯低一次头，或许就不必走。',
 0, 0, 7, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_shen := LAST_INSERT_ID();

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(5, 'MEMBER', @q_head, 'MEMBER', @q_xi, 'FELLOW', '夙瑶与夙汐（夙字辈同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @q_head, 'MEMBER', @q_shen, 'FELLOW', '夙瑶与夙莘（夙字辈同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @q_xi, 'MEMBER', @q_shen, 'FELLOW', '夙汐与夙莘（夙字辈同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_w, 'MEMBER', @q_xi, 'FELLOW', '夙玉与夙汐（夙字辈同门师姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(5, 'MEMBER', @y_w, 'MEMBER', @q_shen, 'FELLOW', '夙玉与夙莘（夙字辈同门师姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

COMMIT;
