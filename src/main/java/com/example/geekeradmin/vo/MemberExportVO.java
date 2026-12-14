package com.example.geekeradmin.vo;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

/**
 * 成员导出数据。
 * 结构与批量导入 JSON 保持一致（members 数组 + 相同字段），
 * 导出后可直接修改内容再导入，导入时按 id（其次家族+姓名）识别已有人物并更新。
 */
@Data
public class MemberExportVO {
    /** 导出成员列表，字段与导入项保持一致 */
    private List<Item> members = new ArrayList<>();

    @Data
    public static class Item {
        /** 成员ID，回写导入时用于精确识别已有人物 */
        private Long id;
        /** 所属家族ID */
        private Long familyId;
        /** 姓名 */
        private String name;
        /** 字/号/别称 */
        private String alias;
        /** 性别 */
        private String gender;
        /** 代数（纯数字字符串，1 = 第一代始祖） */
        private String generation;
        /** 字辈（辈分称谓，如玄字辈） */
        private String generationName;
        /** 身份/头衔 */
        private String title;
        /** 角色定位（字典 novel_member_role） */
        private String roleType;
        /** 年龄 */
        private Integer age;
        /** 性格标签 */
        private List<String> personality;
        /** 外貌描述 */
        private String appearance;
        /** 人物小传 */
        private String bio;
        /** 是否家主 */
        private Integer isHead;
        /** 是否核心角色 */
        private Integer isCore;
        /** 排序 */
        private Integer sort;
    }
}
