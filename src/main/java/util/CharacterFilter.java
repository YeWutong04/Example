package util;

import javax.servlet.*;
import javax.servlet.annotation.*;
import java.io.IOException;

/*
编码过滤器解决form表单中post请求引起的乱码
 */

@WebFilter("/*")
public class CharacterFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {

        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        chain.doFilter(request, response);
    }
}
