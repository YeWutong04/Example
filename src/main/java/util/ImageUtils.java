package util;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * @author:明朝
 * @date :2022/3/10 18:42
 */
public class ImageUtils {
    public String imageFile(Part image, String path) throws IOException {
        //获取文件的原始名称
        String imageName = image.getSubmittedFileName();
        //通过UUID生成新的名称(*.(file))
        String newImageName = UUID.randomUUID().toString() + imageName.substring(imageName.lastIndexOf("."));


        image.write(path + File.separator + newImageName);

        System.out.println("imagePath:"+path);
        //返回图片名
        return newImageName;
    }
}
