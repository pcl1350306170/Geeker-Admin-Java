-- ============================================================
-- 小说《仙剑奇侠传四同人》与四个组织：云家、韩家、柳家、琼华派
-- 目标小说：新建 novel（仙剑奇侠传四同人）
-- 结构：云家 5 人 / 韩家 3 人 / 柳家 4 人 / 琼华派 5 人，共 17 人、23 条关系
-- 关系含家族内血缘、婚姻、师徒、同门，以及同人向的跨组织关系
-- 执行方式：mysql --execute="source D:/CODE/Java/Geeker-Admin-Java/src/main/resources/novel_xianjian4_families.sql"
-- ============================================================

START TRANSACTION;

INSERT INTO novel
(name, alias, author, introduction, status, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
('仙剑奇侠传四同人', '仙剑四·同人', '佚名',
 '以《仙剑奇侠传四》为背景的同人故事：青鸾峰少年云天河下山，与盗墓少女韩菱纱、寿阳才女柳梦璃、琼华派首席弟子慕容紫英相遇，四人被卷入琼华派与妖界之间关于望舒剑的旧怨，修仙问道与人间情义彼此纠缠。',
 'ACTIVE', 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @novel := LAST_INSERT_ID();

-- ---------------- 一、云家（青鸾峰隐世剑家） ----------------
INSERT INTO novel_family
(novel_id, name, alias, type, status, introduction, background, creed, territory, emblem, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, '云家', '青鸾峰云氏', 'HERMIT', 'SECOND',
 '青鸾峰隐世剑家，云天青与夙玉携子隐居于此，不问江湖事。',
 '云家祖上以剑术立家，云苍曾任琼华派剑试客卿，后因不满门派内斗携家隐居青鸾峰。云天青原为琼华弟子，因与夙玉相恋、又不愿门派借望舒剑行险，自逐出门，与妻隐居至今。',
 '剑不轻出，出必护人',
 '青鸾峰·云庐',
 '青鸾衔剑',
 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @f_yun := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_yun, @novel, '云苍', '字卧云', 'M', 'G1', '云家老太爷·前代家主', 'MINOR_SUPPORT', 72,
 '["孤傲","护短","念旧"]', '白发束成一髻，身形清瘦，腰间悬一柄无鞘旧剑',
 '云家上代家主。年轻时在琼华派剑试中连胜三场，得了个云三剑的名号；后因不满门派内斗，携家隐居青鸾峰。如今在峰顶结庐，每日只与孙儿云天河说剑，常说剑是护人的，不是争胜的。',
 0, 1, 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_g1 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_yun, @novel, '云天青', '字青崖', 'M', 'G2', '云家家主·琼华弃徒', 'MAJOR_SUPPORT', 45,
 '["洒脱","重情","不羁"]', '青衫落拓，散发不冠，笑起来像个游侠，握剑时却极稳',
 '原琼华派弟子，剑法潇洒。因与夙玉相恋，又不愿门派借望舒剑行险，自逐出门，携妻隐居青鸾峰。平日打猎采药，看似吊儿郎当，剑一出鞘便判若两人。他从不提琼华二字，只在喝醉时哼半段门中旧调。',
 1, 1, 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_head := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_yun, @novel, '夙玉', NULL, 'F', 'G2', '云家主母·原琼华弟子', 'MAJOR_SUPPORT', 42,
 '["清冷","坚韧","外柔内刚"]', '素白衣衫，眉目清冷，指尖常年带着一点寒气',
 '琼华派前代弟子，与夙瑶同门；因望舒剑之争与门派决裂，随云天青隐居。寒气伤身，常在山洞中调息，性子清冷，却把云天河护得极紧。她从不解释当年的事，只说那是她与云天青自己选的路。',
 0, 1, 3, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_w := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_yun, @novel, '云汀兰', NULL, 'F', 'G2', '云家管事·云天青之妹', 'MINOR_SUPPORT', 38,
 '["爽利","泼辣","护家"]', '利落短发，挽着袖子，腰间挂一串药铺旧钥匙',
 '云天青之妹。未上山前在寿阳经营一间药铺，后上山照料云家起居；性子爽利，是云家唯一敢跟老太爷顶嘴的人，也是云天河最怕的人。她总说云家三个男人都不会过日子，全靠她一个人撑着。',
 0, 0, 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_aunt := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_yun, @novel, '云天河', '字野人', 'M', 'G3', '云家独子', 'PROTAGONIST', 18,
 '["天真","率直","重情"]', '个头高挑，眉眼干净，衣着朴素，肩上常扛一柄旧剑',
 '自幼在青鸾峰长大，不通人情世故，力大无穷；剑法由祖父与父亲所授。第一次下山便因不懂规矩闯出一串祸事，也因此结识韩菱纱与柳梦璃。他心里没有门派与妖界之分，只认谁对他好。',
 0, 1, 5, 'admin', NOW(), 'admin', NOW(), 0);
SET @y_k := LAST_INSERT_ID();

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, 'MEMBER', @y_g1, 'MEMBER', @y_head, 'FATHER_SON', '云苍之子云天青', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_g1, 'MEMBER', @y_aunt, 'FATHER_DAUGHTER', '云苍之女云汀兰', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_head, 'MEMBER', @y_w, 'SPOUSE', '云天青与妻子夙玉', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_head, 'MEMBER', @y_aunt, 'BROTHER_SISTER', '云天青与妹妹云汀兰', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_head, 'MEMBER', @y_k, 'FATHER_SON', '云天青之子云天河', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_w, 'MEMBER', @y_k, 'MOTHER_SON', '夙玉之子云天河', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

-- ---------------- 二、韩家（韩家村盗墓世家） ----------------
INSERT INTO novel_family
(novel_id, name, alias, type, status, introduction, background, creed, territory, emblem, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, '韩家', '寿阳韩家村韩氏', 'OTHER', 'THIRD',
 '韩家村盗墓世家，明面务农，暗里探墓，韩菱纱出身于此。',
 '韩家祖上是守陵人，后来靠探墓营生。韩守陵一生探过十七座古墓，金盆洗手后在村里守着一座无名古墓。韩北旷接家后明面做村长，暗里仍带人下墓，把亡弟留下的独女菱纱养大。',
 '墓里的东西可以拿，墓里的规矩不能破',
 '寿阳·韩家村',
 '无字墓碑',
 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @f_han := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_han, @novel, '韩守陵', '绰号韩半仙', 'M', 'G1', '韩家老太爷·前代家主', 'MINOR_SUPPORT', 70,
 '["多疑","迷信","护短"]', '精瘦，山羊胡，眼窝深陷，腰间挂一串旧铜钱',
 '韩家上代家主，一生探过十七座古墓，最信墓里的规矩；晚年金盆洗手，在韩家村守着一座无名古墓，不许任何人动。他常说墓里的东西可以拿，墓里的规矩不能破，破了规矩的人早晚要还。',
 0, 1, 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_g1 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_han, @novel, '韩北旷', '字野川', 'M', 'G2', '韩家家主·韩家村村长', 'MAJOR_SUPPORT', 48,
 '["粗豪","仗义","嘴硬"]', '身形壮实，皮肤黝黑，手掌粗糙，说话嗓门大',
 '明面是韩家村村长，暗里仍带人下墓；粗豪仗义，对亡弟留下的独女菱纱又疼又管不住，常被她气得跳脚。他嘴上说菱纱再闯祸就不管了，转头还是把最好的探墓家伙留给她。',
 1, 1, 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_head := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_han, @novel, '韩菱纱', NULL, 'F', 'G3', '韩家独女·盗墓少女', 'MAJOR_SUPPORT', 19,
 '["机灵","财迷","重情"]', '身形轻巧，扎高马尾，腰挎一只旧皮囊，笑起来眼睛弯弯',
 '父母早亡，由伯父养大，自幼学了一身探墓本事；嘴快心热，见钱眼开却从不坑朋友。她最大的心愿是找到传说中的长生之法，嘴上说是为了赚钱，心里其实是不想再送走身边的人。',
 0, 1, 3, 'admin', NOW(), 'admin', NOW(), 0);
SET @h_k := LAST_INSERT_ID();

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, 'MEMBER', @h_g1, 'MEMBER', @h_head, 'FATHER_SON', '韩守陵之子韩北旷', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @h_head, 'MEMBER', @h_k, 'UNCLE_NEPHEW', '韩北旷与侄女韩菱纱（伯父与侄女）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @h_g1, 'MEMBER', @h_k, 'GRANDPARENT', '韩守陵与孙女韩菱纱', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

-- ---------------- 三、柳家（寿阳官宦书香） ----------------
INSERT INTO novel_family
(novel_id, name, alias, type, status, introduction, background, creed, territory, emblem, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, '柳家', '寿阳柳氏', 'OFFICIAL', 'SECOND',
 '寿阳柳氏，世代书香，现任县令柳世封之家，养女柳梦璃名动寿阳。',
 '柳家上代柳承礼做过寿阳县丞，致仕后修族谱、重清名。柳世封接家后考中进士，做了寿阳县令，为官清廉；多年无子，收养孤女梦璃，视如己出。',
 '清白传家，诗书继世',
 '寿阳·柳府',
 '柳叶映月',
 3, 'admin', NOW(), 'admin', NOW(), 0);
SET @f_liu := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_liu, @novel, '柳承礼', '字守正', 'M', 'G1', '柳家老太爷·前代寿阳县丞', 'MINOR_SUPPORT', 68,
 '["方正","迂腐","爱面子"]', '清瘦，蓄长须，常着深灰长衫，手里一卷族谱',
 '柳家上代当家人，做过寿阳县丞，致仕后在家修族谱；最看重柳家清名，常拿家训训孙辈。他嘴上嫌儿子做县令太软，心里又怕柳家哪一天真断在儿子手里。',
 0, 1, 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @li_g1 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_liu, @novel, '柳世封', '字伯安', 'M', 'G2', '柳家家主·寿阳县令', 'MAJOR_SUPPORT', 50,
 '["仁厚","惧内","爱女"]', '面容温和，蓄短须，官袍总是穿得整整齐齐',
 '柳承礼之子，现任寿阳县令，为官清廉却怕老婆；多年无子，收养孤女梦璃，视如己出。谁在他面前说梦璃不是，他都要翻脸，连上官也不例外。',
 1, 1, 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @li_head := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_liu, @novel, '阮慈', NULL, 'F', 'G2', '柳家主母', 'MINOR_SUPPORT', 46,
 '["温婉","精明","护短"]', '衣着素雅，发间一支玉簪，说话慢而稳',
 '柳世封之妻，出身寿阳绸商阮家；掌柳家中馈，最疼养女梦璃，谁提养女二字她都不爱听。她把梦璃的琴、衣、药都亲自经手，比亲生母亲还细。',
 0, 1, 3, 'admin', NOW(), 'admin', NOW(), 0);
SET @li_w := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_liu, @novel, '柳梦璃', NULL, 'F', 'G3', '柳家养女·寿阳才女', 'MAJOR_SUPPORT', 19,
 '["温婉","聪慧","疏离"]', '眉眼如画，常着浅紫衣裙，怀抱一面古琴',
 '柳家养女，实为妖界婵幽之女；擅琴与幻术，常在夜里梦见一片不属于人间的柳林，却从不敢对人说。她待柳家父母极孝，心里却始终有一块地方，连她自己也不敢碰。',
 0, 1, 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @li_k := LAST_INSERT_ID();

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, 'MEMBER', @li_g1, 'MEMBER', @li_head, 'FATHER_SON', '柳承礼之子柳世封', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @li_head, 'MEMBER', @li_w, 'SPOUSE', '柳世封与妻子阮慈', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @li_head, 'MEMBER', @li_k, 'FATHER_DAUGHTER', '柳世封与养女柳梦璃（养父女）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @li_w, 'MEMBER', @li_k, 'MOTHER_DAUGHTER', '阮慈与养女柳梦璃（养母女）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

-- ---------------- 四、琼华派（昆仑修仙剑门） ----------------
INSERT INTO novel_family
(novel_id, name, alias, type, status, introduction, background, creed, territory, emblem, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, '琼华派', '昆仑琼华派', 'SECT', 'TOP',
 '昆仑琼华派，修仙剑门，掌门夙瑶掌望舒、羲和双剑之秘。',
 '琼华派立派千年，以剑入道，门中分剑术、丹房、铸剑三脉。上一代因望舒剑之争分裂，夙玉叛门、云天青自逐；夙瑶接掌后一心重振门派，却与妖界的旧怨越结越深。',
 '以剑证道，以门规束心',
 '昆仑·琼华宫',
 '双剑拱月',
 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @f_qiong := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_qiong, @novel, '夙瑶', '字琼音', 'F', 'G1', '琼华派掌门', 'MAJOR_SUPPORT', 45,
 '["强势","执念","果决"]', '高髻华服，眉目凌厉，袖口绣双剑暗纹',
 '琼华派现任掌门，修为高深，一心借望舒剑重振琼华；对门下极严，对叛门的夙玉始终不肯原谅。她嘴上说门规大于一切，夜里却常独自在剑台坐到天明。',
 1, 1, 1, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_head := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_qiong, @novel, '重光', '字砺锋', 'M', 'G1', '琼华派长老·剑术首座', 'MINOR_SUPPORT', 70,
 '["孤高","严苛","惜才"]', '白发白须，身姿如剑，掌心一层薄茧',
 '琼华派剑术长老，一生只信剑；曾指点慕容紫英剑法，最看不起以仙术走捷径的弟子。他常说剑道无捷径，能走多快就走多快，走不动就停在原地，别往下掉。',
 0, 1, 2, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_c1 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_qiong, @novel, '青阳', '字和光', 'M', 'G1', '琼华派长老·丹房首座', 'MINOR_SUPPORT', 65,
 '["温和","圆融","护短"]', '面容和润，身上有淡淡药香，袖口常沾丹砂',
 '琼华派丹房长老，擅炼药炼丹；门派里唯一敢在夙瑶面前替弟子说话的人。他炼丹时不问对错，只问这炉丹会不会伤到吃丹的人。',
 0, 0, 3, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_c2 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_qiong, @novel, '宗炼', '字铸之', 'M', 'G1', '琼华派长老·铸剑首座', 'MINOR_SUPPORT', 60,
 '["固执","痴迷","寡言"]', '手臂粗壮，衣上多有火星烧出的细孔，沉默寡言',
 '琼华派铸剑长老，一生痴于铸剑；望舒、羲和两剑的剑匣都由他看管。他一年说不了几句话，剑炉一开却能三天三夜不眠不休。',
 0, 0, 4, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_c3 := LAST_INSERT_ID();

INSERT INTO novel_family_member
(family_id, novel_id, name, alias, gender, generation, title, role_type, age, personality, appearance, bio, is_head, is_core, sort, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@f_qiong, @novel, '慕容紫英', '字紫英', 'M', 'G2', '琼华派首席弟子', 'MAJOR_SUPPORT', 20,
 '["冷峻","守礼","重诺"]', '白衣束发，身姿挺拔，佩剑从不离身，神情寡淡',
 '琼华派首席弟子，剑术天赋极高，被重光视为衣钵传人；表面冷硬，心里把师门的规矩看得比命重。他第一次下山时，才知道世上有许多事，门规里没有写。',
 0, 1, 5, 'admin', NOW(), 'admin', NOW(), 0);
SET @q_d := LAST_INSERT_ID();

INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, 'MEMBER', @q_head, 'MEMBER', @q_c1, 'FELLOW', '夙瑶与长老重光（同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @q_head, 'MEMBER', @q_c2, 'FELLOW', '夙瑶与长老青阳（同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @q_head, 'MEMBER', @q_c3, 'FELLOW', '夙瑶与长老宗炼（同门）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @q_c1, 'MEMBER', @q_d, 'MASTER_APPRENTICE', '重光与弟子慕容紫英（师徒）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @q_head, 'MEMBER', @q_d, 'MASTER_APPRENTICE', '夙瑶与弟子慕容紫英（掌门与首席弟子）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

-- ---------------- 五、跨组织关系（同人向） ----------------
INSERT INTO novel_relation
(novel_id, source_type, source_id, target_type, target_id, relation_type, description, status, created_by, created_at, updated_by, updated_at, deleted)
VALUES
(@novel, 'MEMBER', @y_w, 'MEMBER', @q_head, 'FELLOW', '夙玉与夙瑶（琼华同门师姐妹）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_head, 'MEMBER', @q_head, 'FELLOW', '云天青与夙瑶（琼华同门，因望舒剑生隙）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_k, 'MEMBER', @h_k, 'LOVER', '云天河与韩菱纱（同人设定）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_k, 'MEMBER', @li_k, 'CLOSE_FRIEND', '云天河与柳梦璃（知己）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0),
(@novel, 'MEMBER', @y_k, 'MEMBER', @q_d, 'FELLOW', '云天河与慕容紫英（并肩同伴）', 'ACTIVE', 'admin', NOW(), 'admin', NOW(), 0);

COMMIT;
