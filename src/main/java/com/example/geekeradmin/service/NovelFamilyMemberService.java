package com.example.geekeradmin.service;

import com.example.geekeradmin.common.BusinessException;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.geekeradmin.dto.MemberImportDTO;
import com.example.geekeradmin.dto.MemberImportItemDTO;
import com.example.geekeradmin.dto.MemberQueryDTO;
import com.example.geekeradmin.dto.MemberSaveDTO;
import com.example.geekeradmin.entity.Novel;
import com.example.geekeradmin.entity.NovelFamily;
import com.example.geekeradmin.entity.NovelFamilyMember;
import com.example.geekeradmin.entity.NovelRelation;
import com.example.geekeradmin.entity.SysDictData;
import com.example.geekeradmin.mapper.NovelFamilyMapper;
import com.example.geekeradmin.mapper.NovelFamilyMemberMapper;
import com.example.geekeradmin.mapper.NovelMapper;
import com.example.geekeradmin.mapper.NovelRelationMapper;
import com.example.geekeradmin.vo.MemberDetailVO;
import com.example.geekeradmin.vo.MemberExportVO;
import com.example.geekeradmin.vo.MemberImportResultVO;
import com.example.geekeradmin.vo.MemberListVO;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * 小说家族成员
 */
@Service
public class NovelFamilyMemberService {

    private static final ObjectMapper objectMapper = new ObjectMapper();

    /** 单次批量导入条数上限 */
    private static final int MAX_IMPORT_SIZE = 500;

    @Autowired
    private NovelFamilyMemberMapper memberMapper;

    @Autowired
    private NovelFamilyMapper familyMapper;

    @Autowired
    private NovelRelationMapper relationMapper;

    @Autowired
    private NovelMapper novelMapper;

    @Autowired
    private DictService dictService;

    /**
     * 分页查询成员（含所属家族名）
     */
    public IPage<MemberListVO> getMemberPage(MemberQueryDTO query) {
        LambdaQueryWrapper<NovelFamilyMember> wrapper = buildMemberQueryWrapper(query);

        IPage<NovelFamilyMember> page = memberMapper.selectPage(
                new Page<>(query.getPageNum(), query.getPageSize()), wrapper);

        List<Long> familyIds = page.getRecords().stream()
                .map(NovelFamilyMember::getFamilyId).distinct().toList();
        Map<Long, String> familyNameMap = familyIds.isEmpty() ? Map.of()
                : familyMapper.selectBatchIds(familyIds).stream()
                        .filter(f -> f.getDeleted() == null || f.getDeleted() == 0)
                        .collect(Collectors.toMap(NovelFamily::getId, NovelFamily::getName));
        Map<Long, String> novelNameMap = getNovelNameMap(page.getRecords());

        IPage<MemberListVO> voPage = new Page<>(page.getCurrent(), page.getSize(), page.getTotal());
        voPage.setRecords(page.getRecords().stream().map(m -> {
            MemberListVO vo = new MemberListVO();
            vo.setId(m.getId());
            vo.setFamilyId(m.getFamilyId());
            vo.setFamilyName(familyNameMap.get(m.getFamilyId()));
            vo.setNovelId(m.getNovelId());
            vo.setNovelName(novelNameMap.get(m.getNovelId()));
            vo.setName(m.getName());
            vo.setAlias(m.getAlias());
            vo.setGender(m.getGender());
            vo.setGeneration(m.getGeneration());
            vo.setGenerationName(m.getGenerationName());
            vo.setTitle(m.getTitle());
            vo.setRoleType(m.getRoleType());
            vo.setAge(m.getAge());
            vo.setIsHead(m.getIsHead());
            vo.setIsCore(m.getIsCore());
            vo.setSort(m.getSort());
            vo.setUpdatedAt(m.getUpdatedAt());
            return vo;
        }).collect(Collectors.toList()));
        return voPage;
    }

    /**
     * 按筛选条件导出成员（字段与导入项一致，导出后可直接修改再导入回写）
     */
    public MemberExportVO exportMembers(MemberQueryDTO query) {
        LambdaQueryWrapper<NovelFamilyMember> wrapper = buildMemberQueryWrapper(query);
        long total = memberMapper.selectCount(wrapper);
        if (total > MAX_IMPORT_SIZE) {
            throw new BusinessException("当前筛选结果共 " + total + " 条，超过单次导入上限 "
                    + MAX_IMPORT_SIZE + " 条，请缩小筛选范围后再导出");
        }
        List<NovelFamilyMember> members = memberMapper.selectList(wrapper);
        MemberExportVO vo = new MemberExportVO();
        for (NovelFamilyMember m : members) {
            MemberExportVO.Item item = new MemberExportVO.Item();
            item.setId(m.getId());
            item.setFamilyId(m.getFamilyId());
            item.setName(m.getName());
            item.setAlias(m.getAlias());
            item.setGender(m.getGender());
            item.setGeneration(m.getGeneration());
            item.setGenerationName(m.getGenerationName());
            item.setTitle(m.getTitle());
            item.setRoleType(m.getRoleType());
            item.setAge(m.getAge());
            item.setPersonality(parsePersonality(m.getPersonality()));
            item.setAppearance(m.getAppearance());
            item.setBio(m.getBio());
            item.setIsHead(m.getIsHead());
            item.setIsCore(m.getIsCore());
            item.setSort(m.getSort());
            vo.getMembers().add(item);
        }
        return vo;
    }

    /**
     * 成员详情（含家族名、性格标签）
     */
    public MemberDetailVO getMemberDetail(Long id) {
        NovelFamilyMember member = getExistMember(id);
        MemberDetailVO vo = new MemberDetailVO();
        vo.setId(member.getId());
        vo.setFamilyId(member.getFamilyId());
        vo.setFamilyName(getFamilyName(member.getFamilyId()));
        vo.setNovelId(member.getNovelId());
        vo.setNovelName(getNovelName(member.getNovelId()));
        vo.setName(member.getName());
        vo.setAlias(member.getAlias());
        vo.setGender(member.getGender());
        vo.setGeneration(member.getGeneration());
        vo.setGenerationName(member.getGenerationName());
        vo.setTitle(member.getTitle());
        vo.setRoleType(member.getRoleType());
        vo.setAge(member.getAge());
        vo.setPersonality(parsePersonality(member.getPersonality()));
        vo.setAppearance(member.getAppearance());
        vo.setBio(member.getBio());
        vo.setIsHead(member.getIsHead());
        vo.setIsCore(member.getIsCore());
        vo.setSort(member.getSort());
        vo.setCreatedBy(member.getCreatedBy());
        vo.setCreatedAt(member.getCreatedAt());
        vo.setUpdatedAt(member.getUpdatedAt());
        return vo;
    }

    /**
     * 新增成员
     */
    public Long addMember(MemberSaveDTO dto) {
        validateSaveDTO(dto);
        NovelFamilyMember member = new NovelFamilyMember();
        applySaveDTO(member, dto);
        member.setDeleted(0);
        member.setCreatedBy(getCurrentUsername());
        member.setCreatedAt(LocalDateTime.now());
        member.setUpdatedBy(member.getCreatedBy());
        member.setUpdatedAt(member.getCreatedAt());
        memberMapper.insert(member);
        return member.getId();
    }

    /**
     * 批量导入成员：先全量校验，任一校验不通过则整批不写库（事务内）。
     * 顶层家族可选：未指定时要求每条数据自带 familyId，按各自家族归属。
     * 带 id（或家族内同名）的数据视为已有人物，执行更新且只覆盖 JSON 中出现的字段；
     * 其余数据按新增处理，未指定 sort 时自动接当前家族最大排序递增。
     */
    @Transactional(rollbackFor = Exception.class)
    public MemberImportResultVO importMembers(MemberImportDTO dto) {
        if (dto == null) {
            throw new BusinessException("导入数据不能为空");
        }
        NovelFamily baseFamily = null;
        if (dto.getFamilyId() != null) {
            baseFamily = familyMapper.selectById(dto.getFamilyId());
            if (baseFamily == null || (baseFamily.getDeleted() != null && baseFamily.getDeleted() == 1)) {
                throw new BusinessException("导入目标家族不存在或已被删除");
            }
        }
        List<MemberImportItemDTO> items = dto.getMembers();
        if (items == null || items.isEmpty()) {
            throw new BusinessException("导入数据为空，至少提供一条成员");
        }
        if (items.size() > MAX_IMPORT_SIZE) {
            throw new BusinessException("单次最多导入 " + MAX_IMPORT_SIZE + " 条成员");
        }

        Set<String> roleValues = dictService.getEnabledDictDataByType("novel_member_role").stream()
                .map(SysDictData::getValue)
                .filter(StringUtils::hasText)
                .collect(Collectors.toSet());

        MemberImportResultVO result = new MemberImportResultVO();
        result.setTotal(items.size());

        Map<Long, NovelFamily> familyCache = new HashMap<>();
        if (baseFamily != null) {
            familyCache.put(baseFamily.getId(), baseFamily);
        }
        Map<Long, Map<String, NovelFamilyMember>> existingMemberCache = new HashMap<>();
        Map<Long, Set<String>> batchNameCache = new HashMap<>();
        Map<Long, Integer> nextSortCache = new HashMap<>();
        Set<Long> touchedIds = new HashSet<>();
        List<NovelFamilyMember> pendingInserts = new ArrayList<>();
        List<NovelFamilyMember> pendingUpdates = new ArrayList<>();

        for (int i = 0; i < items.size(); i++) {
            int no = i + 1;
            MemberImportItemDTO item = items.get(i);
            if (item == null) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, "", "数据项为空"));
                continue;
            }
            String itemName = item.getName() == null ? "" : item.getName().trim();

            // 识别已有人物：id 仅在「存在、未删除且同家族」时可信；
            // 跨库/过期快照导出的 id 可能失效或指向他人，此时丢弃 id，改按姓名兜底或新增
            NovelFamilyMember target = null;
            if (item.getId() != null) {
                NovelFamilyMember byId = memberMapper.selectById(item.getId());
                boolean alive = byId != null && (byId.getDeleted() == null || byId.getDeleted() == 0);
                boolean sameFamily = byId != null
                        && (item.getFamilyId() == null || Objects.equals(item.getFamilyId(), byId.getFamilyId()));
                if (alive && sameFamily) {
                    target = byId;
                } else if (alive && StringUtils.hasText(itemName) && itemName.equals(byId.getName())) {
                    // id 指向的确实是同一个人，但家族变了：系统不支持通过导入移动成员
                    result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName,
                            "家族与成员当前所属家族不一致，导入不支持移动成员"));
                    continue;
                }
            }

            Long familyId = target != null ? target.getFamilyId()
                    : (item.getFamilyId() != null ? item.getFamilyId()
                    : (baseFamily != null ? baseFamily.getId() : null));
            if (familyId == null) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName,
                        "缺少家族ID：未选择默认导入家族时，每条数据必须提供 familyId"));
                continue;
            }
            NovelFamily family = loadFamilyForImport(familyId, familyCache);
            if (family == null) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName, "家族不存在或已被删除"));
                continue;
            }
            if (baseFamily != null && !Objects.equals(family.getNovelId(), baseFamily.getNovelId())) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName,
                        "不能跨小说导入，成员所属家族须与默认导入家族同属一部小说"));
                continue;
            }

            Map<String, NovelFamilyMember> existingMembers =
                    existingMemberCache.computeIfAbsent(familyId, this::loadExistingMemberMap);
            // 姓名兜底：id 缺失或不可信时，家族内同名成员视为已有人物
            if (target == null && StringUtils.hasText(itemName)) {
                target = existingMembers.get(itemName);
            }
            if (target != null && !touchedIds.add(target.getId())) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName,
                        "本批数据中重复引用同一成员（id=" + target.getId() + "）"));
                continue;
            }

            List<String> itemErrors = new ArrayList<>();
            if (!StringUtils.hasText(itemName)) {
                itemErrors.add("姓名不能为空");
            } else if (itemName.length() > 100) {
                itemErrors.add("姓名长度不能超过 100 个字符");
            }
            checkLength(item.getAlias(), 200, "字/号/别称", itemErrors);
            // 代数归一化：兼容 G3 / 第三代 / 3；无数字的写法视为字辈（兼容旧导入文件）
            String rawGeneration = item.getGeneration() == null ? null : item.getGeneration().trim();
            String generation = normalizeGeneration(rawGeneration);
            String generationName = item.getGenerationName() == null ? null : item.getGenerationName().trim();
            if (!StringUtils.hasText(generation) && StringUtils.hasText(rawGeneration)
                    && !StringUtils.hasText(generationName)) {
                generationName = rawGeneration;
                item.setGenerationName(generationName);
            }
            checkLength(item.getGeneration(), 50, "辈分", itemErrors);
            checkLength(generationName, 50, "字辈", itemErrors);
            checkLength(item.getTitle(), 100, "身份/头衔", itemErrors);
            checkLength(item.getAppearance(), 1000, "外貌描述", itemErrors);
            checkLength(item.getBio(), 20000, "人物小传", itemErrors);

            String roleType = StringUtils.hasText(item.getRoleType()) ? item.getRoleType().trim() : null;
            if (roleType != null && !roleValues.contains(roleType)) {
                itemErrors.add("角色定位「" + item.getRoleType() + "」不在字典 novel_member_role 中");
            }

            String gender = normalizeGender(item.getGender());
            if (StringUtils.hasText(item.getGender()) && gender == null) {
                itemErrors.add("性别「" + item.getGender() + "」不支持，请使用 M/F/男/女/未知");
            }

            Integer age = parseInteger(item.getAge());
            if (item.getAge() != null && age == null) {
                itemErrors.add("年龄必须是整数");
            } else if (age != null && (age < 0 || age > 9999)) {
                itemErrors.add("年龄必须在 0-9999 之间");
            }

            Integer isHead = parseFlag01(item.getIsHead(), "是否家主", itemErrors);
            Integer isCore = parseFlag01(item.getIsCore(), "核心角色", itemErrors);

            Integer sort = parseInteger(item.getSort());
            if (item.getSort() != null && (sort == null || sort < 0)) {
                itemErrors.add("排序必须是非负整数");
            }

            List<String> personality = parsePersonalityInput(item.getPersonality());
            if (item.getPersonality() != null) {
                String personalityJson = serializePersonality(personality);
                if (personalityJson != null && personalityJson.length() > 500) {
                    itemErrors.add("性格标签总长度超出限制（最多 500 字符）");
                }
            }

            // 重名校验：排除自身（更新自己时不算冲突）
            if (StringUtils.hasText(itemName)) {
                NovelFamilyMember conflict = existingMembers.get(itemName);
                if (conflict != null && (target == null || !Objects.equals(conflict.getId(), target.getId()))) {
                    itemErrors.add("该家族已存在同名成员「" + itemName + "」");
                } else {
                    Set<String> batchNames = batchNameCache.computeIfAbsent(familyId, k -> new HashSet<>());
                    if (!batchNames.add(itemName)) {
                        itemErrors.add("本批数据中存在重复姓名「" + itemName + "」");
                    }
                }
            }

            if (!itemErrors.isEmpty()) {
                result.getErrors().add(new MemberImportResultVO.ErrorItem(no, itemName, String.join("；", itemErrors)));
                continue;
            }

            if (target != null) {
                // 更新：只覆盖 JSON 中出现的字段
                String oldName = target.getName() == null ? "" : target.getName().trim();
                applyImportPatch(target, item, itemName, roleType, gender, age, isHead, isCore, sort, personality,
                        generation, generationName);
                target.setUpdatedBy(getCurrentUsername());
                target.setUpdatedAt(LocalDateTime.now());
                pendingUpdates.add(target);
                if (!Objects.equals(oldName, itemName)) {
                    existingMembers.remove(oldName);
                    existingMembers.put(itemName, target);
                }
            } else {
                Integer autoSort = nextSortCache.computeIfAbsent(familyId, this::loadNextSort);
                int finalSort = sort != null ? sort : autoSort;
                nextSortCache.put(familyId, Math.max(autoSort, finalSort + 1));

                MemberSaveDTO saveDTO = new MemberSaveDTO();
                saveDTO.setFamilyId(familyId);
                saveDTO.setName(itemName);
                saveDTO.setAlias(item.getAlias());
                saveDTO.setGender(gender);
                saveDTO.setGeneration(generation);
                saveDTO.setGenerationName(generationName);
                saveDTO.setTitle(item.getTitle());
                saveDTO.setRoleType(roleType);
                saveDTO.setAge(age);
                saveDTO.setPersonality(personality);
                saveDTO.setAppearance(item.getAppearance());
                saveDTO.setBio(item.getBio());
                saveDTO.setIsHead(isHead);
                saveDTO.setIsCore(isCore);
                saveDTO.setSort(finalSort);

                NovelFamilyMember member = new NovelFamilyMember();
                applySaveDTO(member, saveDTO, family);
                member.setDeleted(0);
                member.setCreatedBy(getCurrentUsername());
                member.setCreatedAt(LocalDateTime.now());
                member.setUpdatedBy(member.getCreatedBy());
                member.setUpdatedAt(member.getCreatedAt());
                pendingInserts.add(member);
                existingMembers.put(itemName, member);
            }
        }

        if (!result.getErrors().isEmpty()) {
            result.setOk(false);
            result.setSuccessCount(0);
            return result;
        }

        for (NovelFamilyMember member : pendingInserts) {
            memberMapper.insert(member);
            result.getIds().add(member.getId());
        }
        for (NovelFamilyMember member : pendingUpdates) {
            memberMapper.updateById(member);
        }
        result.setOk(true);
        result.setCreatedCount(pendingInserts.size());
        result.setUpdatedCount(pendingUpdates.size());
        result.setSuccessCount(pendingInserts.size() + pendingUpdates.size());
        return result;
    }

    /**
     * 编辑成员
     */
    public void updateMember(Long id, MemberSaveDTO dto) {
        getExistMember(id);
        validateSaveDTO(dto);
        NovelFamilyMember member = getExistMember(id);
        applySaveDTO(member, dto);
        member.setUpdatedBy(getCurrentUsername());
        member.setUpdatedAt(LocalDateTime.now());
        memberMapper.updateById(member);
    }

    /**
     * 删除成员：逻辑删除成员并级联逻辑删除其相关关系
     */
    @Transactional(rollbackFor = Exception.class)
    public void deleteMember(Long id) {
        getExistMember(id);
        LambdaUpdateWrapper<NovelFamilyMember> memberWrapper = new LambdaUpdateWrapper<>();
        memberWrapper.eq(NovelFamilyMember::getId, id)
                .set(NovelFamilyMember::getDeleted, 1)
                .set(NovelFamilyMember::getUpdatedBy, getCurrentUsername())
                .set(NovelFamilyMember::getUpdatedAt, LocalDateTime.now());
        memberMapper.update(null, memberWrapper);

        LambdaUpdateWrapper<NovelRelation> relationWrapper = new LambdaUpdateWrapper<>();
        relationWrapper.eq(NovelRelation::getDeleted, 0).eq(NovelRelation::getSourceType, "MEMBER")
                .and(w -> w.eq(NovelRelation::getSourceId, id).or().eq(NovelRelation::getTargetId, id))
                .set(NovelRelation::getDeleted, 1)
                .set(NovelRelation::getUpdatedBy, getCurrentUsername())
                .set(NovelRelation::getUpdatedAt, LocalDateTime.now());
        relationMapper.update(null, relationWrapper);
    }

    // ==================== 私有方法 ====================

    // ==================== 批量导入辅助 ====================

    /**
     * 加载并缓存导入目标家族（无效家族缓存为 null）
     */
    private NovelFamily loadFamilyForImport(Long familyId, Map<Long, NovelFamily> cache) {
        if (cache.containsKey(familyId)) {
            return cache.get(familyId);
        }
        NovelFamily family = familyMapper.selectById(familyId);
        if (family != null && family.getDeleted() != null && family.getDeleted() == 1) {
            family = null;
        }
        cache.put(familyId, family);
        return family;
    }

    /**
     * 成员筛选条件（列表分页与导出共用）
     */
    private LambdaQueryWrapper<NovelFamilyMember> buildMemberQueryWrapper(MemberQueryDTO query) {
        LambdaQueryWrapper<NovelFamilyMember> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(NovelFamilyMember::getDeleted, 0);
        if (StringUtils.hasText(query.getKeyword())) {
            String kw = query.getKeyword().trim();
            wrapper.and(w -> w.like(NovelFamilyMember::getName, kw)
                    .or().like(NovelFamilyMember::getAlias, kw)
                    .or().like(NovelFamilyMember::getTitle, kw));
        }
        if (query.getFamilyId() != null) {
            wrapper.eq(NovelFamilyMember::getFamilyId, query.getFamilyId());
        }
        if (query.getNovelId() != null) {
            wrapper.eq(NovelFamilyMember::getNovelId, query.getNovelId());
        }
        if (StringUtils.hasText(query.getGeneration())) {
            // 兼容 G3 / 第三代 等旧写法，统一按数字代数筛选
            String generation = normalizeGeneration(query.getGeneration());
            if (StringUtils.hasText(generation)) {
                wrapper.eq(NovelFamilyMember::getGeneration, generation);
            }
        }
        if (StringUtils.hasText(query.getRoleType())) {
            wrapper.eq(NovelFamilyMember::getRoleType, query.getRoleType());
        }
        if (query.getIsCore() != null) {
            wrapper.eq(NovelFamilyMember::getIsCore, query.getIsCore());
        }
        wrapper.orderByAsc(NovelFamilyMember::getSort).orderByDesc(NovelFamilyMember::getUpdatedAt);
        return wrapper;
    }

    /**
     * 查询家族内未删除成员（按姓名索引，用于识别已有人物与重名校验）
     */
    private Map<String, NovelFamilyMember> loadExistingMemberMap(Long familyId) {
        LambdaQueryWrapper<NovelFamilyMember> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(NovelFamilyMember::getFamilyId, familyId)
                .eq(NovelFamilyMember::getDeleted, 0);
        Map<String, NovelFamilyMember> map = new HashMap<>();
        for (NovelFamilyMember m : memberMapper.selectList(wrapper)) {
            if (StringUtils.hasText(m.getName())) {
                map.put(m.getName().trim(), m);
            }
        }
        return map;
    }

    /**
     * 导入更新：只覆盖 JSON 中出现的字段，未出现的字段保持原值
     */
    private void applyImportPatch(NovelFamilyMember member, MemberImportItemDTO item, String itemName,
                                  String roleType, String gender, Integer age,
                                  Integer isHead, Integer isCore, Integer sort, List<String> personality,
                                  String generation, String generationName) {
        member.setName(itemName);
        if (item.getAlias() != null) {
            member.setAlias(item.getAlias());
        }
        if (item.getGender() != null) {
            member.setGender(gender != null ? gender : item.getGender());
        }
        if (item.getGeneration() != null) {
            member.setGeneration(generation);
        }
        if (item.getGenerationName() != null) {
            member.setGenerationName(generationName);
        }
        if (item.getTitle() != null) {
            member.setTitle(item.getTitle());
        }
        if (item.getRoleType() != null) {
            member.setRoleType(roleType != null ? roleType : item.getRoleType().trim());
        }
        if (item.getAge() != null) {
            member.setAge(age);
        }
        if (item.getPersonality() != null) {
            member.setPersonality(serializePersonality(personality));
        }
        if (item.getAppearance() != null) {
            member.setAppearance(item.getAppearance());
        }
        if (item.getBio() != null) {
            member.setBio(item.getBio());
        }
        if (item.getIsHead() != null) {
            member.setIsHead(isHead);
        }
        if (item.getIsCore() != null) {
            member.setIsCore(isCore);
        }
        if (item.getSort() != null) {
            member.setSort(sort);
        }
    }

    /**
     * 家族内下一个排序值（当前最大 sort + 1）
     */
    private Integer loadNextSort(Long familyId) {
        LambdaQueryWrapper<NovelFamilyMember> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(NovelFamilyMember::getFamilyId, familyId)
                .eq(NovelFamilyMember::getDeleted, 0)
                .orderByDesc(NovelFamilyMember::getSort)
                .last("LIMIT 1");
        NovelFamilyMember last = memberMapper.selectOne(wrapper);
        return last == null || last.getSort() == null ? 1 : last.getSort() + 1;
    }

    private void checkLength(String value, int max, String field, List<String> errors) {
        if (value != null && value.length() > max) {
            errors.add(field + "长度不能超过 " + max + " 个字符");
        }
    }

    /**
     * 代数归一化：提取数字（兼容 G3 / 第三代 / 3）；null 返回 null，无数字返回空串
     */
    private String normalizeGeneration(String value) {
        if (value == null) {
            return null;
        }
        return value.replaceAll("\\D+", "");
    }

    /**
     * 性别归一化为 M / F / 未知；无法识别返回 null
     */
    private String normalizeGender(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        String text = value.trim();
        String key = text.toLowerCase();
        if ("m".equals(key) || "male".equals(key) || "男".equals(text)) {
            return "M";
        }
        if ("f".equals(key) || "female".equals(key) || "女".equals(text)) {
            return "F";
        }
        if ("未知".equals(text) || "unknown".equals(key) || "u".equals(key)) {
            return "未知";
        }
        return null;
    }

    /**
     * 宽松整数解析：支持数字与字符串数字，非整数返回 null
     */
    private Integer parseInteger(Object value) {
        if (value == null) {
            return null;
        }
        if (value instanceof Number number) {
            double d = number.doubleValue();
            if (d != Math.rint(d) || d > Integer.MAX_VALUE || d < Integer.MIN_VALUE) {
                return null;
            }
            return (int) d;
        }
        String text = value.toString().trim();
        if (!text.matches("-?\\d+")) {
            return null;
        }
        try {
            return Integer.parseInt(text);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /**
     * 宽松 0/1 解析：支持 0/1、true/false、"0"/"1"
     */
    private Integer parseFlag01(Object value, String field, List<String> errors) {
        if (value == null) {
            return 0;
        }
        if (value instanceof Boolean b) {
            return b ? 1 : 0;
        }
        if (value instanceof Number number) {
            double d = number.doubleValue();
            if (d == 0) {
                return 0;
            }
            if (d == 1) {
                return 1;
            }
            errors.add(field + "只能是 0 或 1");
            return 0;
        }
        String text = value.toString().trim().toLowerCase();
        if ("1".equals(text) || "true".equals(text)) {
            return 1;
        }
        if ("0".equals(text) || "false".equals(text)) {
            return 0;
        }
        errors.add(field + "只能是 0/1 或 true/false");
        return 0;
    }

    /**
     * 性格标签宽松解析：数组或逗号分隔字符串
     */
    private List<String> parsePersonalityInput(Object value) {
        List<String> list = new ArrayList<>();
        if (value == null) {
            return list;
        }
        if (value instanceof List<?> raw) {
            for (Object item : raw) {
                if (item != null && StringUtils.hasText(item.toString())) {
                    list.add(item.toString().trim());
                }
            }
        } else {
            for (String part : value.toString().split("[,，、|]")) {
                if (StringUtils.hasText(part)) {
                    list.add(part.trim());
                }
            }
        }
        return list.stream().distinct().toList();
    }

    private NovelFamilyMember getExistMember(Long id) {
        NovelFamilyMember member = memberMapper.selectById(id);
        if (member == null || (member.getDeleted() != null && member.getDeleted() == 1)) {
            throw new BusinessException("成员不存在或已被删除");
        }
        return member;
    }

    private void validateSaveDTO(MemberSaveDTO dto) {
        if (dto.getFamilyId() == null) {
            throw new BusinessException("所属家族不能为空");
        }
        NovelFamily family = familyMapper.selectById(dto.getFamilyId());
        if (family == null || (family.getDeleted() != null && family.getDeleted() == 1)) {
            throw new BusinessException("所属家族不存在或已被删除");
        }
        if (!StringUtils.hasText(dto.getName())) {
            throw new BusinessException("成员姓名不能为空");
        }
        if (dto.getGenerationName() != null && dto.getGenerationName().trim().length() > 50) {
            throw new BusinessException("字辈长度不能超过 50 个字符");
        }
    }

    private void applySaveDTO(NovelFamilyMember member, MemberSaveDTO dto) {
        NovelFamily family = familyMapper.selectById(dto.getFamilyId());
        applySaveDTO(member, dto, family);
    }

    private void applySaveDTO(NovelFamilyMember member, MemberSaveDTO dto, NovelFamily family) {
        member.setFamilyId(dto.getFamilyId());
        // 所属小说以所属家族为准
        member.setNovelId(family == null ? null : family.getNovelId());
        member.setName(dto.getName().trim());
        member.setAlias(dto.getAlias());
        // 性别统一为 M/F/未知，兼容历史中文值
        String normalizedGender = normalizeGender(dto.getGender());
        member.setGender(normalizedGender != null ? normalizedGender : dto.getGender());
        member.setGeneration(normalizeGeneration(dto.getGeneration()));
        member.setGenerationName(dto.getGenerationName() == null ? null : dto.getGenerationName().trim());
        member.setTitle(dto.getTitle());
        member.setRoleType(dto.getRoleType());
        member.setAge(dto.getAge());
        member.setPersonality(serializePersonality(dto.getPersonality()));
        member.setAppearance(dto.getAppearance());
        member.setBio(dto.getBio());
        member.setIsHead(dto.getIsHead() == null ? 0 : dto.getIsHead());
        member.setIsCore(dto.getIsCore() == null ? 0 : dto.getIsCore());
        member.setSort(dto.getSort() == null ? 0 : dto.getSort());
    }

    private String getFamilyName(Long familyId) {
        NovelFamily family = familyMapper.selectById(familyId);
        return family == null ? null : family.getName();
    }

    /**
     * 批量查询小说名称
     */
    private Map<Long, String> getNovelNameMap(List<NovelFamilyMember> members) {
        List<Long> novelIds = members.stream()
                .map(NovelFamilyMember::getNovelId)
                .filter(java.util.Objects::nonNull)
                .distinct().toList();
        if (novelIds.isEmpty()) {
            return Map.of();
        }
        return novelMapper.selectBatchIds(novelIds).stream()
                .filter(n -> n.getDeleted() == null || n.getDeleted() == 0)
                .collect(Collectors.toMap(Novel::getId, Novel::getName, (a, b) -> a));
    }

    private String getNovelName(Long novelId) {
        if (novelId == null) {
            return null;
        }
        Novel novel = novelMapper.selectById(novelId);
        return novel == null || (novel.getDeleted() != null && novel.getDeleted() == 1) ? null : novel.getName();
    }

    private List<String> parsePersonality(String personality) {
        if (!StringUtils.hasText(personality)) {
            return new ArrayList<>();
        }
        try {
            return objectMapper.readValue(personality, new TypeReference<List<String>>() {});
        } catch (Exception e) {
            // 兼容非 JSON 格式的旧数据
            return java.util.Arrays.asList(personality.split(","));
        }
    }

    private String serializePersonality(List<String> personality) {
        if (personality == null || personality.isEmpty()) {
            return null;
        }
        try {
            return objectMapper.writeValueAsString(personality.stream()
                    .filter(StringUtils::hasText)
                    .map(String::trim)
                    .distinct()
                    .toList());
        } catch (Exception e) {
            throw new BusinessException("性格标签序列化失败");
        }
    }

    private String getCurrentUsername() {
        var authentication = SecurityContextHolder.getContext().getAuthentication();
        Object principal = authentication == null ? null : authentication.getPrincipal();
        return principal == null ? "" : principal.toString();
    }
}
