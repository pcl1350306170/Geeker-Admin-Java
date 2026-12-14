package com.example.geekeradmin.dto;

import lombok.Data;

import java.util.List;

/**
 * 成员批量导入入参
 */
@Data
public class MemberImportDTO {
    /** 默认导入家族ID（可选）：未指定时，每条数据必须自带 familyId */
    private Long familyId;
    /** 待导入成员列表，可按成员自身 familyId 覆盖默认家族（指定默认家族时须与其同小说） */
    private List<MemberImportItemDTO> members;
}
