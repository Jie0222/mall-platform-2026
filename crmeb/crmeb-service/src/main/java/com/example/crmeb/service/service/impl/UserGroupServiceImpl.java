package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserGroup;
import com.example.crmeb.service.mapper.UserGroupMapper;
import com.example.crmeb.service.service.UserGroupService;
import org.springframework.stereotype.Service;

/**
 * 用户分组 Service 实现
 */
@Service
public class UserGroupServiceImpl extends ServiceImpl<UserGroupMapper, UserGroup> implements UserGroupService {
}
