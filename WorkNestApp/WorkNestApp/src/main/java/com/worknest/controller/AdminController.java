package com.worknest.controller;

import com.worknest.model.Task;
import com.worknest.model.User;
import com.worknest.service.TaskService;
import com.worknest.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.sql.Date;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @Autowired
    private TaskService taskService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model){
        User u = (User) session.getAttribute("user");
        if(u == null || !"ADMIN".equalsIgnoreCase(u.getRole())){
            return "redirect:/login";
        }
        model.addAttribute("users", userService.all());
        model.addAttribute("tasks", taskService.all());
        return "admin-dashboard";
    }

    @PostMapping("/tasks/allocate")
    public String allocate(@RequestParam String title,
                           @RequestParam(required=false) String description,
                           @RequestParam(required=false) String startDate,
                           @RequestParam(required=false) String dueDate,
                           @RequestParam int userId){
        Date start = (startDate==null || startDate.isEmpty()) ? null : Date.valueOf(startDate);
        Date due = (dueDate==null || dueDate.isEmpty()) ? null : Date.valueOf(dueDate);
        User assignee = userService.byId(userId);
        taskService.allocate(title, description, start, due, assignee);
        return "redirect:/admin/dashboard";
    }
}
