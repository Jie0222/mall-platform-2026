<template>
  <div class="update-password">
    <el-card shadow="never">
      <template #header><span>修改密码</span></template>
      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px" style="max-width: 500px">
        <el-form-item label="旧密码" prop="oldPwd">
          <el-input v-model="form.oldPwd" type="password" show-password placeholder="请输入旧密码" />
        </el-form-item>
        <el-form-item label="新密码" prop="newPwd">
          <el-input v-model="form.newPwd" type="password" show-password placeholder="请输入新密码" />
        </el-form-item>
        <el-form-item label="确认密码" prop="confirmPwd">
          <el-input v-model="form.confirmPwd" type="password" show-password placeholder="请再次输入新密码" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="onSave">确认修改</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script>
import { updatePasswordApi } from '@/api/user';
export default {
  name: 'MaintainUpdate',
  data() {
    const validateConfirm = (rule, value, callback) => {
      if (value !== this.form.newPwd) callback(new Error('两次输入的密码不一致'));
      else callback();
    };
    return {
      loading: false,
      formRef: null,
      form: { oldPwd: '', newPwd: '', confirmPwd: '' },
      rules: {
        oldPwd: [{ required: true, message: '请输入旧密码', trigger: 'blur' }],
        newPwd: [{ required: true, message: '请输入新密码', trigger: 'blur' }, { min: 6, message: '密码至少6位', trigger: 'blur' }],
        confirmPwd: [{ required: true, message: '请确认密码', trigger: 'blur' }, { validator: validateConfirm, trigger: 'blur' }],
      },
    };
  },
  methods: {
    onSave() {
      this.$refs.formRef.validate(async (valid) => {
        if (!valid) return;
        this.loading = true;
        try {
          await updatePasswordApi({ oldPwd: this.form.oldPwd, newPwd: this.form.newPwd });
          this.$message.success('密码修改成功，请重新登录');
          setTimeout(() => {
            this.$store.dispatch('user/handleLogout');
            this.$router.push('/login');
          }, 1500);
        } catch (e) {
          this.$message.error(e.message || '修改失败');
        } finally {
          this.loading = false;
        }
      });
    },
  },
};
</script>
