<!--
 * @Author: From-wh from-wh@hotmail.com
 * @Date: 2023-03-09 15:45:51
 * @FilePath: /admin/src/layout/navMenu/subItem.vue
 * @Description:
-->
<template>
  <div>
    <template v-for="val in chil">
      <el-sub-menu :index="val.path" :key="val.path" v-if="val.children && val.children.length > 0">
        <template #title>
          <el-icon><component :is="$iconName(val.icon)" /></el-icon>
          <span>{{ val.title }}</span>
        </template>
        <sub-item :chil="val.children" />
      </el-sub-menu>
      <template v-else>
        <el-menu-item :index="val.path" :key="val.path">
          <template>
            <el-icon v-if="val.icon"><component :is="$iconName(val.icon)" /></el-icon>
            <span>{{ val.title }}</span>
          </template>
        </el-menu-item>
      </template>
    </template>
  </div>
</template>

<script>
export default {
  name: 'subItem',
  props: {
    chil: {
      type: Array,
      default() {
        return [];
      },
    },
  },
};
</script>
