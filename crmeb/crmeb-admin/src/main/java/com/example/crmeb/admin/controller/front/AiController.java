package com.example.crmeb.admin.controller.front;

import cn.hutool.http.HttpUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

import java.net.ConnectException;
import java.net.SocketTimeoutException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * AI 智能客服控制器
 * 转发请求到 RAG 服务，并提供降级策略：
 * - RAG 服务不可用：返回"当前忙碌，请稍后再试"
 * - RAG 响应超时：返回"响应超时，请稍后再试"
 * - 历史记录接口失败：返回空列表（用户无感知）
 *
 * 支持多会话管理：会话元数据持久化在 Redis（通过 RAG 服务读写）
 */
@Tag(name = "AI智能客服")
@RestController
@RequestMapping("/api/front/ai")
public class AiController {

    private static final Logger log = LoggerFactory.getLogger(AiController.class);

    private static final String FALLBACK_BUSY = "当前忙碌，请稍后再试";
    private static final String FALLBACK_TIMEOUT = "AI客服响应超时，请稍后再试";

    @Value("${rag.service.url:http://localhost:5000}")
    private String ragBaseUrl;

    // ==================== 对话接口 ====================

    @Operation(summary = "AI对话")
    @PostMapping("/chat/completions")
    public CommonResult<?> chatCompletions(@RequestBody Map<String, Object> body) {
        try {
            String response = HttpUtil.post(
                ragBaseUrl + "/chat/completions",
                JSONUtil.toJsonStr(body),
                120000
            );
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result);
        } catch (Exception e) {
            return CommonResult.failed(buildFallbackMessage(e));
        }
    }

    @Operation(summary = "获取对话历史")
    @GetMapping("/chat/history")
    public CommonResult<?> chatHistory(
            @RequestParam String user_id,
            @RequestParam(defaultValue = "50") int limit,
            @RequestParam(defaultValue = "0") int offset,
            @RequestParam(required = false) String conversation_id) {
        try {
            StringBuilder url = new StringBuilder()
                .append(ragBaseUrl).append("/chat/history")
                .append("?user_id=").append(encode(user_id))
                .append("&limit=").append(limit)
                .append("&offset=").append(offset);
            if (conversation_id != null && !conversation_id.isEmpty()) {
                url.append("&conversation_id=").append(encode(conversation_id));
            }
            String response = HttpUtil.get(url.toString(), 10000);
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result);
        } catch (Exception e) {
            // 历史记录失败时静默降级：返回空列表
            log.warn("获取AI对话历史失败 user_id={}, err={}", user_id, e.getMessage());
            Map<String, Object> empty = new HashMap<>();
            empty.put("messages", Collections.emptyList());
            empty.put("total", 0);
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "清空对话历史")
    @DeleteMapping("/chat/history")
    public CommonResult<?> clearHistory(
            @RequestParam String user_id,
            @RequestParam(required = false) String conversation_id) {
        try {
            StringBuilder url = new StringBuilder()
                .append(ragBaseUrl).append("/chat/history")
                .append("?user_id=").append(encode(user_id));
            if (conversation_id != null && !conversation_id.isEmpty()) {
                url.append("&conversation_id=").append(encode(conversation_id));
            }
            cn.hutool.http.HttpRequest.delete(url.toString()).timeout(10000).execute().body();
            return CommonResult.success("已清空");
        } catch (Exception e) {
            log.warn("清空AI对话历史失败 user_id={}, err={}", user_id, e.getMessage());
            return CommonResult.success("已清空");
        }
    }

    // ==================== 会话管理接口 ====================

    @Operation(summary = "创建会话")
    @PostMapping("/conversations")
    public CommonResult<?> createConversation(@RequestBody Map<String, Object> body) {
        try {
            String response = HttpUtil.post(
                ragBaseUrl + "/conversations",
                JSONUtil.toJsonStr(body),
                10000
            );
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result.get("data"));
        } catch (Exception e) {
            log.warn("创建会话失败: {}", e.getMessage());
            return CommonResult.failed("创建会话失败，请稍后再试");
        }
    }

    @Operation(summary = "获取会话列表")
    @GetMapping("/conversations")
    public CommonResult<?> listConversations(@RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations?user_id=" + encode(user_id);
            String response = HttpUtil.get(url, 10000);
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result.get("data"));
        } catch (Exception e) {
            log.warn("获取会话列表失败 user_id={}, err={}", user_id, e.getMessage());
            // 降级返回空列表
            Map<String, Object> empty = new HashMap<>();
            empty.put("list", Collections.emptyList());
            empty.put("total", 0);
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "获取会话详情")
    @GetMapping("/conversations/{conversation_id}")
    public CommonResult<?> getConversation(
            @PathVariable String conversation_id,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "?user_id=" + encode(user_id);
            String response = HttpUtil.get(url, 10000);
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result.get("data"));
        } catch (Exception e) {
            log.warn("获取会话失败: {}", e.getMessage());
            return CommonResult.failed("获取会话失败");
        }
    }

    @Operation(summary = "修改会话标题")
    @PatchMapping("/conversations/{conversation_id}/title")
    public CommonResult<?> updateTitle(
            @PathVariable String conversation_id,
            @RequestBody Map<String, Object> body,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "/title?user_id=" + encode(user_id);
            String response = cn.hutool.http.HttpRequest.of(url)
                    .method(cn.hutool.http.Method.PATCH)
                    .body(JSONUtil.toJsonStr(body))
                    .timeout(10000)
                    .execute()
                    .body();
            JSONObject result = JSONUtil.parseObj(response);
            if (result.getInt("code", -1) == 0) {
                return CommonResult.success("已更新");
            }
            return CommonResult.failed("修改标题失败");
        } catch (Exception e) {
            log.warn("修改会话标题失败: {}", e.getMessage());
            return CommonResult.failed("修改标题失败");
        }
    }

    @Operation(summary = "删除会话")
    @DeleteMapping("/conversations/{conversation_id}")
    public CommonResult<?> deleteConversation(
            @PathVariable String conversation_id,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "?user_id=" + encode(user_id);
            cn.hutool.http.HttpRequest.delete(url).timeout(10000).execute().body();
            return CommonResult.success("已删除");
        } catch (Exception e) {
            log.warn("删除会话失败: {}", e.getMessage());
            return CommonResult.failed("删除会话失败");
        }
    }

    @Operation(summary = "获取会话消息历史")
    @GetMapping("/conversations/{conversation_id}/messages")
    public CommonResult<?> conversationMessages(
            @PathVariable String conversation_id,
            @RequestParam String user_id,
            @RequestParam(defaultValue = "50") int limit,
            @RequestParam(defaultValue = "0") int offset) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "/messages?user_id=" + encode(user_id)
                    + "&limit=" + limit + "&offset=" + offset;
            String response = HttpUtil.get(url, 10000);
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result.get("data"));
        } catch (Exception e) {
            log.warn("获取会话消息失败: {}", e.getMessage());
            Map<String, Object> empty = new HashMap<>();
            empty.put("list", Collections.emptyList());
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "清空会话消息")
    @DeleteMapping("/conversations/{conversation_id}/messages")
    public CommonResult<?> clearConversationMessages(
            @PathVariable String conversation_id,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "/messages?user_id=" + encode(user_id);
            cn.hutool.http.HttpRequest.delete(url).timeout(10000).execute().body();
            return CommonResult.success("已清空");
        } catch (Exception e) {
            log.warn("清空会话消息失败: {}", e.getMessage());
            return CommonResult.success("已清空");
        }
    }

    // ==================== 工具方法 ====================

    /**
     * URL 参数编码
     */
    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    /**
     * 根据异常类型构造降级消息
     */
    private String buildFallbackMessage(Exception e) {
        Throwable root = e;
        while (root.getCause() != null && root.getCause() != root) {
            root = root.getCause();
        }
        if (root instanceof SocketTimeoutException) {
            log.warn("RAG 调用超时: {}", e.getMessage());
            return FALLBACK_TIMEOUT;
        }
        if (root instanceof ConnectException) {
            log.warn("RAG 服务不可用: {}", e.getMessage());
            return FALLBACK_BUSY;
        }
        log.error("RAG 调用异常", e);
        return FALLBACK_BUSY;
    }
}
