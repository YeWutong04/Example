package util;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

/**
 * @author:明朝
 * @date :2022/3/12 14:02
 */
public class MessageUtils {
    public static String getMeaasge(boolean isSystem,String fromName,Object message){
        try {
            ResultMessage result = new ResultMessage();
            result.setIsSystem(isSystem);
            result.setMessage(message);
            if(fromName!=null){
                result.setFromName(fromName);
            }
            ObjectMapper mapper = new ObjectMapper();
            return mapper.writeValueAsString(result);
        } catch (JsonProcessingException e) {
            e.printStackTrace();
        }return null;
    }
}
