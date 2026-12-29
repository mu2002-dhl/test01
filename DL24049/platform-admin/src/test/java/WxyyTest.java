import cn.hutool.json.JSONUtil;
import cn.platform.com.auth.model.WxyyAsk;
import cn.platform.com.auth.model.WxyyAskMessage;

import java.util.ArrayList;

/**
 * Offline example of a Wenxin request payload.
 * No credentials or network requests are required.
 */
public class WxyyTest {

    public static void main(String[] args) {
        ArrayList<WxyyAsk> wxyyAsks = new ArrayList<>();
        wxyyAsks.add(new WxyyAsk("user", "hi"));
        wxyyAsks.add(new WxyyAsk("assistant", "Hello! How can I assist you today?"));
        wxyyAsks.add(new WxyyAsk("user", "介绍下武汉东湖"));
        WxyyAskMessage wxyyAskMessage = new WxyyAskMessage(wxyyAsks);
        System.out.println(JSONUtil.toJsonStr(wxyyAskMessage));
    }
}
