
package com.studentmanagement.interceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;


@Component
public class RequestAuditInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler) {

        System.out.println("========== PRE HANDLE ==========");
        System.out.println("Request URI: " + request.getRequestURI());
        System.out.println("Handler: " + handler);
        System.out.println("Controller execution starting");

        return true;
    }

    @Override
    public void postHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler,
            org.springframework.web.servlet.ModelAndView modelAndView) {

        System.out.println("========== POST HANDLE ==========");
        System.out.println("Controller execution completed");
    }

    @Override
    public void afterCompletion(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler,
            Exception ex) {

        System.out.println("========== AFTER COMPLETION ==========");
        System.out.println("Request processing completed");

        if (ex != null) {
            System.out.println("Exception: " + ex.getMessage());
        }
    }
}


