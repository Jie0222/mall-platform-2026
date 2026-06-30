<template>
  <div class="container address-page">
    <div class="page-header">
      <span class="back-btn" @click="goBack">‹ 返回</span>
      <h1 class="page-title">收货地址管理</h1>
    </div>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="addressList.length" class="address-list">
        <div
          v-for="item in addressList"
          :key="item.id"
          class="address-card card"
        >
          <div class="address-card-body">
            <div class="address-name">
              {{ item.realName }}
              <span class="address-phone">{{ item.phone }}</span>
              <span v-if="item.isDefault" class="address-default">默认</span>
            </div>
            <p class="address-detail">
              {{ item.province }}{{ item.city }}{{ item.district }}{{ item.detail }}
            </p>
          </div>
          <div class="address-actions">
            <button class="btn btn-link" @click="openEdit(item)">编辑</button>
            <button class="btn btn-link danger" @click="handleDelete(item)">删除</button>
          </div>
        </div>
      </div>
      <div v-else class="empty">
        <p>暂无收货地址，点击下方按钮添加</p>
      </div>

      <button class="btn btn-primary add-btn" @click="openAdd">+ 新增收货地址</button>
    </template>

    <!-- 新增/编辑弹窗 -->
    <div v-if="showForm" class="modal-mask" @click.self="showForm = false">
      <div class="modal card">
        <h3 class="modal-title">{{ editingId ? '编辑地址' : '新增地址' }}</h3>
        <div class="form-group">
          <label>收货人姓名</label>
          <input v-model="form.realName" placeholder="请输入姓名" />
        </div>
        <div class="form-group">
          <label>手机号</label>
          <input v-model="form.phone" placeholder="请输入手机号" />
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>省</label>
            <input v-model="form.province" placeholder="省" />
          </div>
          <div class="form-group">
            <label>市</label>
            <input v-model="form.city" placeholder="市" />
          </div>
          <div class="form-group">
            <label>区/县</label>
            <input v-model="form.district" placeholder="区/县" />
          </div>
        </div>
        <div class="form-group">
          <label>详细地址</label>
          <textarea v-model="form.detail" rows="2" placeholder="街道、楼牌号等"></textarea>
        </div>
        <div class="form-group checkbox-group">
          <label>
            <input type="checkbox" v-model="form.isDefault" /> 设为默认地址
          </label>
        </div>
        <div class="modal-actions">
          <button class="btn btn-outline" @click="showForm = false">取消</button>
          <button class="btn btn-primary" :disabled="submitting" @click="handleSave">
            {{ submitting ? '保存中...' : '保存' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getAddressList, saveAddress, updateAddress, deleteAddress } from '@/api/address'
import { useStore } from '@/store'

const router = useRouter()
const { state } = useStore()

const loading = ref(false)
const submitting = ref(false)
const addressList = ref([])
const showForm = ref(false)
const editingId = ref(null)

const form = ref({
  realName: '',
  phone: '',
  province: '',
  city: '',
  district: '',
  detail: '',
  isDefault: false
})

function getUid() {
  return state.userInfo?.uid || state.userInfo?.id
}

function loadList() {
  const uid = getUid()
  if (!uid) return
  loading.value = true
  getAddressList(uid)
    .then(res => {
      const data = res.data || {}
      addressList.value = data.list || data || []
    })
    .catch(() => {
      addressList.value = []
    })
    .finally(() => {
      loading.value = false
    })
}

function resetForm() {
  form.value = {
    realName: '',
    phone: '',
    province: '',
    city: '',
    district: '',
    detail: '',
    isDefault: false
  }
  editingId.value = null
}

function openAdd() {
  resetForm()
  showForm.value = true
}

function openEdit(item) {
  editingId.value = item.id
  form.value = {
    realName: item.realName || '',
    phone: item.phone || '',
    province: item.province || '',
    city: item.city || '',
    district: item.district || '',
    detail: item.detail || '',
    isDefault: !!item.isDefault
  }
  showForm.value = true
}

function handleSave() {
  if (!form.value.realName.trim()) {
    alert('请输入收货人姓名')
    return
  }
  if (!form.value.phone.trim()) {
    alert('请输入手机号')
    return
  }
  if (!form.value.detail.trim()) {
    alert('请输入详细地址')
    return
  }

  const uid = getUid()
  if (!uid) {
    alert('请先登录')
    return
  }

  submitting.value = true
  const payload = { ...form.value, uid }

  const request = editingId.value
    ? updateAddress({ ...payload, id: editingId.value })
    : saveAddress(payload)

  request
    .then(() => {
      showForm.value = false
      loadList()
    })
    .catch(() => {
      alert('保存失败，请重试')
    })
    .finally(() => {
      submitting.value = false
    })
}

function handleDelete(item) {
  if (!confirm('确定删除该地址吗？')) return
  deleteAddress(item.id)
    .then(() => {
      loadList()
    })
    .catch(() => {
      alert('删除失败')
    })
}

function goBack() {
  router.push('/user')
}

onMounted(loadList)
</script>

<style scoped>
.address-page {
  padding-top: 20px;
}

.page-header {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 24px;
}

.back-btn {
  font-size: 16px;
  color: var(--text-light);
  cursor: pointer;
}

.back-btn:hover {
  color: var(--primary);
}

.page-title {
  font-size: 22px;
  font-weight: 600;
}

.address-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 24px;
}

.address-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 20px;
}

.address-card-body {
  flex: 1;
}

.address-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 6px;
}

.address-phone {
  font-weight: 400;
  color: var(--text-light);
  margin-left: 12px;
}

.address-default {
  display: inline-block;
  padding: 1px 8px;
  background: var(--primary);
  color: var(--white);
  font-size: 12px;
  border-radius: 3px;
  margin-left: 8px;
  font-weight: 400;
}

.address-detail {
  font-size: 13px;
  color: var(--text-light);
}

.address-actions {
  display: flex;
  gap: 8px;
  flex-shrink: 0;
}

.btn-link {
  background: none;
  border: none;
  color: var(--text-light);
  cursor: pointer;
  padding: 4px 8px;
  font-size: 14px;
}

.btn-link:hover {
  color: var(--primary);
}

.btn-link.danger:hover {
  color: #e93323;
}

.add-btn {
  width: 100%;
  padding: 14px;
  font-size: 16px;
}

/* 弹窗 */
.modal-mask {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal {
  width: 90%;
  max-width: 480px;
  padding: 28px 24px;
  max-height: 90vh;
  overflow-y: auto;
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 20px;
}

.form-group {
  margin-bottom: 14px;
}

.form-group label {
  display: block;
  font-size: 13px;
  color: var(--text-light);
  margin-bottom: 6px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid #ddd;
  border-radius: 6px;
  font-size: 14px;
  outline: none;
  transition: border-color 0.2s;
  font-family: inherit;
}

.form-group input:focus,
.form-group textarea:focus {
  border-color: var(--primary);
}

.form-row {
  display: flex;
  gap: 10px;
}

.form-row .form-group {
  flex: 1;
}

.checkbox-group label {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: var(--text-dark);
  cursor: pointer;
}

.checkbox-group input[type="checkbox"] {
  width: auto;
}

.modal-actions {
  display: flex;
  gap: 12px;
  margin-top: 20px;
}

.modal-actions .btn {
  flex: 1;
  padding: 12px;
  text-align: center;
}
</style>
