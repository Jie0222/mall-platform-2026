<template>
  <div class="person-center">
    <el-card shadow="never">
      <template #header><span>个人中心</span></template>
      <el-form :model="form" label-width="100px" style="max-width: 500px">
        <el-form-item label="登录账号">
          <el-input v-model="form.account" disabled />
        </el-form-item>
        <el-form-item label="真实姓名">
          <el-input v-model="form.realName" placeholder="请输入真实姓名" />
        </el-form-item>
        <el-form-item label="手机号">
          <el-input v-model="form.phone" placeholder="请输入手机号" />
        </el-form-item>
        <el-form-item label="头像">
          <el-input v-model="form.avatar" placeholder="头像URL" disabled />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="onSave">保存</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script>
import { editFormApi } from '@/api/user';
export default {
  name: 'MaintainUser',
  data() {
    return {
      loading: false,
      form: {
        account: '',
        realName: '',
        phone: '',
        avatar: '',
      },
    };
  },
  mounted() {
    const userInfo = this.$store.state.user;
    this.form.account = userInfo.name || '';
    this.form.realName = userInfo.realName || '';
    this.form.phone = userInfo.phone || '';
    this.form.avatar = userInfo.avatar || '';
  },
  methods: {
    async onSave() {
      this.loading = true;
      try {
        await editFormApi({ realName: this.form.realName, phone: this.form.phone });
        this.$message.success('保存成功');
      } catch (e) {
        this.$message.error(e.message || '保存失败');
      } finally {
        this.loading = false;
      }
    },
  },
};
</script>
