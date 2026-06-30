<template>
  <!-- 悬浮按钮 - 左下角，不遮挡任何功能 -->
  <div class="ai-chat-fab" @click="toggleChat" :class="{ active: isOpen }">
    <span v-if="!isOpen" class="fab-icon">AI</span>
    <span v-else class="fab-icon">✕</span>
  </div>

  <!-- 聊天窗口 -->
  <transition name="slide-up">
    <div v-if="isOpen" class="ai-chat-window">
      <!-- 头部 -->
      <div class="chat-header">
        <div class="chat-title">
          <span class="chat-avatar">小R</span>
          <div class="chat-meta">
            <h3>智能客服</h3>
            <span class="status">在线</span>
          </div>
        </div>
        <div class="chat-actions">
          <button class="icon-btn" @click="openConversations" title="会话列表">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="8" y1="6" x2="21" y2="6"></line><line x1="8" y1="12" x2="21" y2="12"></line><line x1="8" y1="18" x2="21" y2="18"></line><line x1="3" y1="6" x2="3.01" y2="6"></line><line x1="3" y1="12" x2="3.01" y2="12"></line><line x1="3" y1="18" x2="3.01" y2="18"></line></svg>
          </button>
          <button class="icon-btn" @click="createNewConversation" title="新会话">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
          </button>
          <button class="chat-close" @click="toggleChat">✕</button>
        </div>
      </div>

      <!-- 当前会话标题栏 -->
      <div v-if="currentConversationId" class="current-conv-bar">
        <span class="conv-name" @click="openConversations" :title="currentTitle || '新会话'">
          {{ currentTitle || '新会话' }}
        </span>
        <button class="edit-name" @click="editTitle" title="重命名">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
        </button>
      </div>

      <!-- 会话列表面板（覆盖在消息列表上） -->
      <transition name="fade">
        <div v-if="showConversations" class="conversations-panel">
          <div class="panel-header">
            <span>会话列表</span>
            <button class="new-btn" @click="createNewConversation">+ 新建</button>
          </div>
          <div class="panel-body">
            <div v-if="conversationsLoading" class="empty-tip">加载中...</div>
            <div v-else-if="conversations.length === 0" class="empty-tip">暂无会话</div>
            <div
              v-else
              v-for="conv in conversations"
              :key="conv.conversation_id"
              class="conv-item"
              :class="{ active: conv.conversation_id === currentConversationId }"
              @click="switchConversation(conv)"
            >
              <div class="conv-item-main">
                <div class="conv-item-title">{{ conv.title || '新会话' }}</div>
                <div class="conv-item-meta">
                  <span class="conv-item-last">{{ conv.last_message || '暂无消息' }}</span>
                  <span class="conv-item-count">{{ conv.message_count }}条</span>
                </div>
              </div>
              <div class="conv-item-actions" @click.stop>
                <button class="icon-mini" @click="renameConversation(conv)" title="重命名">
                  <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
                </button>
                <button class="icon-mini danger" @click="deleteConversation(conv)" title="删除">
                  <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                </button>
              </div>
            </div>
          </div>
          <div class="panel-footer">
            <button class="close-panel" @click="showConversations = false">关闭</button>
          </div>
        </div>
      </transition>

      <!-- 消息列表 -->
      <div class="chat-body" ref="messagesRef">
        <div v-for="(msg, i) in messages" :key="i" class="msg" :class="msg.role">
          <div v-if="msg.role === 'assistant'" class="msg-avatar">小R</div>
          <div class="msg-bubble">
            <div v-if="msg.loading" class="typing">
              <span></span><span></span><span></span>
            </div>
            <div v-else v-html="formatMessage(msg.content)"></div>
          </div>
        </div>
      </div>

      <!-- 推荐商品 -->
      <div v-if="recommendations.length" class="recommendations">
        <div class="rec-title">为您推荐：</div>
        <div class="rec-list">
          <div v-for="rec in recommendations" :key="rec.goods_id" class="rec-item" @click="goProduct(rec.goods_id)">
            <span class="rec-name">{{ rec.goods_name }}</span>
            <span class="rec-price">¥{{ rec.price }}</span>
          </div>
        </div>
      </div>

      <!-- 输入区 -->
      <div class="chat-footer">
        <input
          v-model="input"
          @keyup.enter="sendMessage"
          placeholder="输入您的问题..."
          :disabled="loading"
          class="chat-input"
        />
        <button @click="sendMessage" :disabled="loading || !input.trim()" class="chat-send">
          {{ loading ? '...' : '发送' }}
        </button>
      </div>
    </div>
  </transition>
</template>

<script setup>
import { ref, nextTick, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import axios from 'axios'

const router = useRouter()

const isOpen = ref(false)
const input = ref('')
const loading = ref(false)
const messages = ref([
  {
    role: 'assistant',
    content: '您好！我是小R，您的智能购物助手。有什么可以帮您的吗？您可以问我商品推荐、价格、优惠等信息。'
  }
])
const recommendations = ref([])
const messagesRef = ref(null)

// 会话状态
const conversations = ref([])
const conversationsLoading = ref(false)
const showConversations = ref(false)
const currentConversationId = ref('')
const currentTitle = ref('')

// 统一通过 Java 后端转发（前端 API 代理到 8080）
const aiAxios = axios.create({
  baseURL: '/api/front/ai',
  timeout: 120000
})

function getUserId() {
  return String(localStorage.getItem('uid') || `guest_${Date.now()}`)
}

function toggleChat() {
  isOpen.value = !isOpen.value
  if (isOpen.value) {
    // 首次打开时加载会话列表
    if (conversations.value.length === 0) {
      loadConversations()
    }
    nextTick(() => scrollToBottom())
  }
}

function scrollToBottom() {
  if (messagesRef.value) {
    messagesRef.value.scrollTop = messagesRef.value.scrollHeight
  }
}

function formatMessage(text) {
  if (!text) return ''
  return text.replace(/\n/g, '<br>')
}

// ==================== 会话管理 ====================

async function loadConversations() {
  conversationsLoading.value = true
  try {
    const res = await aiAxios.get('/conversations', {
      params: { user_id: getUserId() }
    })
    const data = res.data?.data || res.data
    conversations.value = Array.isArray(data) ? data : (data?.list || [])
  } catch (e) {
    console.warn('加载会话列表失败:', e)
    conversations.value = []
  } finally {
    conversationsLoading.value = false
  }
}

function openConversations() {
  showConversations.value = !showConversations.value
  if (showConversations.value) {
    loadConversations()
  }
}

async function createNewConversation() {
  try {
    const res = await aiAxios.post('/conversations', {
      user_id: getUserId(),
      title: '新会话'
    })
    const data = res.data?.data || res.data
    if (data?.conversation_id) {
      currentConversationId.value = data.conversation_id
      currentTitle.value = data.title || '新会话'
      // 重置消息列表
      messages.value = [
        {
          role: 'assistant',
          content: '您好！我是小R，您的智能购物助手。有什么可以帮您的吗？'
        }
      ]
      recommendations.value = []
      showConversations.value = false
      await loadConversations()
    }
  } catch (e) {
    console.error('创建会话失败:', e)
    // 失败时仍允许发送（使用默认会话）
    currentConversationId.value = ''
    showConversations.value = false
  }
}

async function switchConversation(conv) {
  currentConversationId.value = conv.conversation_id
  currentTitle.value = conv.title || '新会话'
  showConversations.value = false
  recommendations.value = []
  // 加载该会话的消息历史
  try {
    const res = await aiAxios.get(`/conversations/${conv.conversation_id}/messages`, {
      params: { user_id: getUserId(), limit: 50 }
    })
    const data = res.data?.data || res.data
    const list = Array.isArray(data) ? data : (data?.list || [])
    if (list.length === 0) {
      messages.value = [
        { role: 'assistant', content: '您好！我是小R，您的智能购物助手。有什么可以帮您的吗？' }
      ]
    } else {
      messages.value = list.map(m => ({
        role: m.role,
        content: m.content,
        timestamp: m.timestamp
      }))
    }
    nextTick(() => scrollToBottom())
  } catch (e) {
    console.warn('加载会话消息失败:', e)
    messages.value = [
      { role: 'assistant', content: '加载会话历史失败，请重新打开。' }
    ]
  }
}

async function deleteConversation(conv) {
  if (!confirm(`确定删除会话「${conv.title || '新会话'}」吗？`)) return
  try {
    await aiAxios.delete(`/conversations/${conv.conversation_id}`, {
      params: { user_id: getUserId() }
    })
    // 如果删除的是当前会话，清空当前状态
    if (conv.conversation_id === currentConversationId.value) {
      currentConversationId.value = ''
      currentTitle.value = ''
      messages.value = [
        { role: 'assistant', content: '您好！我是小R，您的智能购物助手。有什么可以帮您的吗？' }
      ]
      recommendations.value = []
    }
    await loadConversations()
  } catch (e) {
    console.error('删除会话失败:', e)
    alert('删除失败，请稍后再试')
  }
}

async function renameConversation(conv) {
  const title = prompt('请输入新的会话标题', conv.title || '新会话')
  if (!title || title === conv.title) return
  try {
    await aiAxios.patch(
      `/conversations/${conv.conversation_id}/title`,
      { title },
      { params: { user_id: getUserId() } }
    )
    if (conv.conversation_id === currentConversationId.value) {
      currentTitle.value = title
    }
    await loadConversations()
  } catch (e) {
    console.error('修改标题失败:', e)
    alert('修改失败，请稍后再试')
  }
}

function editTitle() {
  if (!currentConversationId.value) return
  const conv = conversations.value.find(c => c.conversation_id === currentConversationId.value)
  if (conv) {
    renameConversation(conv)
  } else {
    const title = prompt('请输入新的会话标题', currentTitle.value || '新会话')
    if (title) {
      doUpdateTitle(currentConversationId.value, title)
    }
  }
}

async function doUpdateTitle(conversationId, title) {
  try {
    await aiAxios.patch(
      `/conversations/${conversationId}/title`,
      { title },
      { params: { user_id: getUserId() } }
    )
    currentTitle.value = title
    await loadConversations()
  } catch (e) {
    console.error('修改标题失败:', e)
  }
}

// ==================== 发送消息 ====================

async function sendMessage() {
  const text = input.value.trim()
  if (!text || loading.value) return

  messages.value.push({ role: 'user', content: text })
  input.value = ''
  loading.value = true

  // 添加加载占位
  messages.value.push({ role: 'assistant', content: '', loading: true })

  try {
    const payload = {
      question: text,
      user_id: getUserId(),
      stream: false,
      top_k: 5
    }
    // 如果有当前会话，传递 chat_id
    if (currentConversationId.value) {
      payload.chat_id = currentConversationId.value
    }

    const res = await aiAxios.post('/chat/completions', payload)

    // 移除加载占位
    messages.value.pop()

    const data = res.data?.data || res.data || {}
    const answer = data.answer || data.content || '抱歉，我暂时无法回答这个问题。'
    messages.value.push({ role: 'assistant', content: answer })

    // 更新推荐商品
    recommendations.value = data.references || data.recommendations || []

    // 如果会话 ID 在响应中返回（且本地没有），则保存
    if (!currentConversationId.value && data.conversation_id && data.conversation_id !== 'default') {
      currentConversationId.value = data.conversation_id
    }
    // 发送后刷新会话标题（首条消息会自动更新标题）
    if (currentConversationId.value) {
      // 不阻塞用户操作，后台刷新
      setTimeout(() => loadConversations().then(() => {
        const cur = conversations.value.find(c => c.conversation_id === currentConversationId.value)
        if (cur) currentTitle.value = cur.title
      }), 200)
    }
  } catch (e) {
    messages.value.pop()
    const errMsg = e.response?.data?.detail || e.response?.data?.message || e.message || '网络异常'
    messages.value.push({
      role: 'assistant',
      content: `抱歉，服务暂时不可用：${errMsg}。请稍后再试。`
    })
  } finally {
    loading.value = false
    nextTick(() => scrollToBottom())
  }
}

function goProduct(id) {
  router.push(`/product/${id}`)
  isOpen.value = false
}

onMounted(() => {
  // 启动时不主动打开，等待用户点击
})
</script>

<style scoped>
/* 悬浮按钮 - 左下角 */
.ai-chat-fab {
  position: fixed;
  left: 24px;
  bottom: 24px;
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
  z-index: 9998;
  transition: all 0.3s ease;
  user-select: none;
}

.ai-chat-fab:hover {
  transform: scale(1.1);
  box-shadow: 0 6px 24px rgba(102, 126, 234, 0.5);
}

.ai-chat-fab.active {
  background: linear-gradient(135deg, #e93323 0%, #c9211f 100%);
}

.fab-icon {
  font-size: 18px;
  font-weight: 700;
}

/* 聊天窗口 */
.ai-chat-window {
  position: fixed;
  left: 24px;
  bottom: 96px;
  width: 380px;
  height: 560px;
  background: #fff;
  border-radius: 16px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
  z-index: 9999;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

/* 头部 */
.chat-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  padding: 12px 16px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.chat-title {
  display: flex;
  align-items: center;
  gap: 10px;
}

.chat-avatar {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.25);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 600;
}

.chat-meta h3 {
  margin: 0;
  font-size: 14px;
  font-weight: 600;
}

.chat-meta .status {
  font-size: 11px;
  opacity: 0.85;
}

.chat-actions {
  display: flex;
  align-items: center;
  gap: 4px;
}

.icon-btn {
  background: rgba(255, 255, 255, 0.15);
  border: none;
  color: #fff;
  width: 28px;
  height: 28px;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: background 0.2s;
}

.icon-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

.chat-close {
  background: rgba(255, 255, 255, 0.15);
  border: none;
  color: #fff;
  font-size: 14px;
  cursor: pointer;
  width: 28px;
  height: 28px;
  border-radius: 6px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.chat-close:hover {
  background: rgba(255, 255, 255, 0.3);
}

/* 当前会话标题栏 */
.current-conv-bar {
  padding: 6px 14px;
  background: #f0f4ff;
  border-bottom: 1px solid #e0e8ff;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 12px;
}

.conv-name {
  flex: 1;
  color: #555;
  font-weight: 500;
  cursor: pointer;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.conv-name:hover {
  color: #667eea;
}

.edit-name {
  background: none;
  border: none;
  color: #888;
  cursor: pointer;
  padding: 2px;
  display: flex;
  align-items: center;
  border-radius: 4px;
}

.edit-name:hover {
  color: #667eea;
  background: #fff;
}

/* 会话列表面板 */
.conversations-panel {
  position: absolute;
  top: 56px;
  left: 0;
  right: 0;
  bottom: 0;
  background: #fff;
  z-index: 10;
  display: flex;
  flex-direction: column;
}

.panel-header {
  padding: 12px 14px;
  background: #f7f8fa;
  border-bottom: 1px solid #eee;
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 13px;
  font-weight: 600;
  color: #333;
}

.new-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  border: none;
  padding: 4px 10px;
  border-radius: 4px;
  font-size: 12px;
  cursor: pointer;
}

.new-btn:hover {
  opacity: 0.9;
}

.panel-body {
  flex: 1;
  overflow-y: auto;
  padding: 6px;
}

.empty-tip {
  padding: 24px;
  text-align: center;
  color: #999;
  font-size: 13px;
}

.conv-item {
  display: flex;
  align-items: center;
  padding: 8px 10px;
  border-radius: 6px;
  cursor: pointer;
  transition: background 0.2s;
  margin-bottom: 2px;
}

.conv-item:hover {
  background: #f0f4ff;
}

.conv-item.active {
  background: #e0e8ff;
}

.conv-item-main {
  flex: 1;
  overflow: hidden;
}

.conv-item-title {
  font-size: 13px;
  color: #333;
  font-weight: 500;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.conv-item-meta {
  display: flex;
  justify-content: space-between;
  margin-top: 2px;
  font-size: 11px;
  color: #999;
}

.conv-item-last {
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.conv-item-count {
  margin-left: 6px;
  flex-shrink: 0;
}

.conv-item-actions {
  display: flex;
  gap: 2px;
  margin-left: 6px;
  opacity: 0;
  transition: opacity 0.2s;
}

.conv-item:hover .conv-item-actions {
  opacity: 1;
}

.icon-mini {
  background: none;
  border: none;
  color: #888;
  width: 22px;
  height: 22px;
  border-radius: 4px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0;
}

.icon-mini:hover {
  background: #fff;
  color: #667eea;
}

.icon-mini.danger:hover {
  color: #e93323;
}

.panel-footer {
  padding: 8px 14px;
  border-top: 1px solid #eee;
  text-align: center;
}

.close-panel {
  background: #f7f8fa;
  border: 1px solid #ddd;
  color: #555;
  padding: 6px 16px;
  border-radius: 4px;
  font-size: 12px;
  cursor: pointer;
  width: 100%;
}

.close-panel:hover {
  background: #eee;
}

/* 消息列表 */
.chat-body {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  background: #f7f8fa;
}

.msg {
  display: flex;
  margin-bottom: 14px;
  gap: 8px;
}

.msg.user {
  flex-direction: row-reverse;
}

.msg-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  font-weight: 600;
  flex-shrink: 0;
}

.msg-bubble {
  max-width: 75%;
  padding: 10px 14px;
  border-radius: 14px;
  font-size: 13px;
  line-height: 1.6;
  word-break: break-word;
}

.msg.assistant .msg-bubble {
  background: #fff;
  color: #333;
  border: 1px solid #eee;
  border-top-left-radius: 4px;
}

.msg.user .msg-bubble {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  border-top-right-radius: 4px;
}

/* 打字动画 */
.typing {
  display: flex;
  gap: 4px;
  padding: 4px 0;
}

.typing span {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #bbb;
  animation: typing 1.4s infinite;
}

.typing span:nth-child(2) { animation-delay: 0.2s; }
.typing span:nth-child(3) { animation-delay: 0.4s; }

@keyframes typing {
  0%, 60%, 100% { opacity: 0.3; transform: scale(0.8); }
  30% { opacity: 1; transform: scale(1); }
}

/* 推荐商品 */
.recommendations {
  padding: 8px 12px;
  background: #f0f4ff;
  border-top: 1px solid #e0e8ff;
  max-height: 120px;
  overflow-y: auto;
}

.rec-title {
  font-size: 12px;
  color: #667eea;
  font-weight: 600;
  margin-bottom: 6px;
}

.rec-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.rec-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 6px 10px;
  background: #fff;
  border-radius: 6px;
  cursor: pointer;
  font-size: 12px;
  transition: all 0.2s;
}

.rec-item:hover {
  background: #667eea;
  color: #fff;
}

.rec-item:hover .rec-price {
  color: #ffe;
}

.rec-name {
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.rec-price {
  color: #e93323;
  font-weight: 600;
  margin-left: 8px;
}

/* 输入区 */
.chat-footer {
  padding: 12px;
  background: #fff;
  border-top: 1px solid #eee;
  display: flex;
  gap: 8px;
}

.chat-input {
  flex: 1;
  border: 1px solid #ddd;
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 13px;
  outline: none;
  transition: border-color 0.2s;
}

.chat-input:focus {
  border-color: #667eea;
}

.chat-send {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  border: none;
  border-radius: 20px;
  padding: 8px 18px;
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  transition: opacity 0.2s;
}

.chat-send:hover:not(:disabled) {
  opacity: 0.9;
}

.chat-send:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

/* 动画 */
.slide-up-enter-active, .slide-up-leave-active {
  transition: all 0.3s ease;
}

.slide-up-enter-from, .slide-up-leave-to {
  opacity: 0;
  transform: translateY(20px);
}

.fade-enter-active, .fade-leave-active {
  transition: opacity 0.2s;
}

.fade-enter-from, .fade-leave-to {
  opacity: 0;
}

/* 响应式 */
@media (max-width: 768px) {
  .ai-chat-window {
    width: calc(100vw - 48px);
    height: calc(100vh - 200px);
    left: 24px;
    bottom: 96px;
  }
}
</style>
