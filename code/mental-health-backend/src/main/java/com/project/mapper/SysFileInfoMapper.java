package com.project.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import com.project.entity.SysFileInfo;

/**
 * 文件信息数据访问接口
 *
 * @author system
 */
@Mapper
public interface SysFileInfoMapper extends BaseMapper<SysFileInfo> {
    // 使用MyBatis-Plus构造器查询，不需要自定义方法
} 