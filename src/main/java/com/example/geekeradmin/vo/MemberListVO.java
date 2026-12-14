package com.example.geekeradmin.vo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 成员列表 VO
 */
@Data
public class MemberListVO {
    private Long id;
    private Long familyId;
    private String familyName;
    /** 所属小说ID */
    private Long novelId;
    /** 所属小说名称 */
    private String novelName;
    private String name;
    private String alias;
    private String gender;
    /** 代数（纯数字字符串，1 = 第一代始祖） */
    private String generation;
    /** 字辈（辈分称谓，如玄字辈） */
    private String generationName;
    private String title;
    private String roleType;
    private Integer age;
    private Integer isHead;
    private Integer isCore;
    private Integer sort;
    private LocalDateTime updatedAt;
}
