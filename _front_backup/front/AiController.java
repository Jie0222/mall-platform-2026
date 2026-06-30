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
 * AI 鏅鸿兘瀹㈡湇鎺у埗鍣? * 杞彂璇锋眰鍒?RAG 鏈嶅姟锛屽苟鎻愪緵闄嶇骇绛栫暐锛? * - RAG 鏈嶅姟涓嶅彲鐢細杩斿洖"褰撳墠蹇欑锛岃绋嶅悗鍐嶈瘯"
 * - RAG 鍝嶅簲瓒呮椂锛氳繑鍥?鍝嶅簲瓒呮椂锛岃绋嶅悗鍐嶈瘯"
 * - 鍘嗗彶璁板綍鎺ュ彛澶辫触锛氳繑鍥炵┖鍒楄〃锛堢敤鎴锋棤鎰熺煡锛? *
 * 鏀寔澶氫細璇濈鐞嗭細浼氳瘽鍏冩暟鎹寔涔呭寲鍦?Redis锛堥€氳繃 RAG 鏈嶅姟璇诲啓锛? */
@Tag(name = "AI鏅鸿兘瀹㈡湇")
@RestController
@RequestMapping("/api/front/ai")
public class AiController {

    private static final Logger log = LoggerFactory.getLogger(AiController.class);

    private static final String FALLBACK_BUSY = "褰撳墠蹇欑锛岃绋嶅悗鍐嶈瘯";
    private static final String FALLBACK_TIMEOUT = "AI瀹㈡湇鍝嶅簲瓒呮椂锛岃绋嶅悗鍐嶈瘯";

    @Value("${rag.service.url:http://localhost:5000}")
    private String ragBaseUrl;

    // ==================== 瀵硅瘽鎺ュ彛 ====================

    @Operation(summary = "AI瀵硅瘽")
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

    @Operation(summary = "鑾峰彇瀵硅瘽鍘嗗彶")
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
            // 鍘嗗彶璁板綍澶辫触鏃堕潤榛橀檷绾э細杩斿洖绌哄垪琛?            log.warn("鑾峰彇AI瀵硅瘽鍘嗗彶澶辫触 user_id={}, err={}", user_id, e.getMessage());
            Map<String, Object> empty = new HashMap<>();
            empty.put("messages", Collections.emptyList());
            empty.put("total", 0);
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "娓呯┖瀵硅瘽鍘嗗彶")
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
            return CommonResult.success("宸叉竻绌?);
        } catch (Exception e) {
            log.warn("娓呯┖AI瀵硅瘽鍘嗗彶澶辫触 user_id={}, err={}", user_id, e.getMessage());
            return CommonResult.success("宸叉竻绌?);
        }
    }

    // ==================== 浼氳瘽绠＄悊鎺ュ彛 ====================

    @Operation(summary = "鍒涘缓浼氳瘽")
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
            log.warn("鍒涘缓浼氳瘽澶辫触: {}", e.getMessage());
            return CommonResult.failed("鍒涘缓浼氳瘽澶辫触锛岃绋嶅悗鍐嶈瘯");
        }
    }

    @Operation(summary = "鑾峰彇浼氳瘽鍒楄〃")
    @GetMapping("/conversations")
    public CommonResult<?> listConversations(@RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations?user_id=" + encode(user_id);
            String response = HttpUtil.get(url, 10000);
            JSONObject result = JSONUtil.parseObj(response);
            return CommonResult.success(result.get("data"));
        } catch (Exception e) {
            log.warn("鑾峰彇浼氳瘽鍒楄〃澶辫触 user_id={}, err={}", user_id, e.getMessage());
            // 闄嶇骇杩斿洖绌哄垪琛?            Map<String, Object> empty = new HashMap<>();
            empty.put("list", Collections.emptyList());
            empty.put("total", 0);
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "鑾峰彇浼氳瘽璇︽儏")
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
            log.warn("鑾峰彇浼氳瘽澶辫触: {}", e.getMessage());
            return CommonResult.failed("鑾峰彇浼氳瘽澶辫触");
        }
    }

    @Operation(summary = "淇敼浼氳瘽鏍囬")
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
                return CommonResult.success("宸叉洿鏂?);
            }
            return CommonResult.failed("淇敼鏍囬澶辫触");
        } catch (Exception e) {
            log.warn("淇敼浼氳瘽鏍囬澶辫触: {}", e.getMessage());
            return CommonResult.failed("淇敼鏍囬澶辫触");
        }
    }

    @Operation(summary = "鍒犻櫎浼氳瘽")
    @DeleteMapping("/conversations/{conversation_id}")
    public CommonResult<?> deleteConversation(
            @PathVariable String conversation_id,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "?user_id=" + encode(user_id);
            cn.hutool.http.HttpRequest.delete(url).timeout(10000).execute().body();
            return CommonResult.success("宸插垹闄?);
        } catch (Exception e) {
            log.warn("鍒犻櫎浼氳瘽澶辫触: {}", e.getMessage());
            return CommonResult.failed("鍒犻櫎浼氳瘽澶辫触");
        }
    }

    @Operation(summary = "鑾峰彇浼氳瘽娑堟伅鍘嗗彶")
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
            log.warn("鑾峰彇浼氳瘽娑堟伅澶辫触: {}", e.getMessage());
            Map<String, Object> empty = new HashMap<>();
            empty.put("list", Collections.emptyList());
            return CommonResult.success(empty);
        }
    }

    @Operation(summary = "娓呯┖浼氳瘽娑堟伅")
    @DeleteMapping("/conversations/{conversation_id}/messages")
    public CommonResult<?> clearConversationMessages(
            @PathVariable String conversation_id,
            @RequestParam String user_id) {
        try {
            String url = ragBaseUrl + "/conversations/" + encode(conversation_id)
                    + "/messages?user_id=" + encode(user_id);
            cn.hutool.http.HttpRequest.delete(url).timeout(10000).execute().body();
            return CommonResult.success("宸叉竻绌?);
        } catch (Exception e) {
            log.warn("娓呯┖浼氳瘽娑堟伅澶辫触: {}", e.getMessage());
            return CommonResult.success("宸叉竻绌?);
        }
    }

    // ==================== 宸ュ叿鏂规硶 ====================

    /**
     * URL 鍙傛暟缂栫爜
     */
    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    /**
     * 鏍规嵁寮傚父绫诲瀷鏋勯€犻檷绾ф秷鎭?     */
    private String buildFallbackMessage(Exception e) {
        Throwable root = e;
        while (root.getCause() != null && root.getCause() != root) {
            root = root.getCause();
        }
        if (root instanceof SocketTimeoutException) {
            log.warn("RAG 璋冪敤瓒呮椂: {}", e.getMessage());
            return FALLBACK_TIMEOUT;
        }
        if (root instanceof ConnectException) {
            log.warn("RAG 鏈嶅姟涓嶅彲鐢? {}", e.getMessage());
            return FALLBACK_BUSY;
        }
        log.error("RAG 璋冪敤寮傚父", e);
        return FALLBACK_BUSY;
    }
}
