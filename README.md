# AI心理健康咨询助手（前端与接口测试）

> 基于 SpringBoot + Vue 的 AI 心理健康咨询平台  
> **负责部分**：前端开发 + 接口测试

---

## 项目简介

为用户提供 7×24 小时 AI 心理支持，管理员可进行数据监控与内容管理。  
前端采用 Vue + Element UI + ECharts，后端为 SpringBoot。

---

## 技术栈

- **前端**：Vue 2/3 + Vue Router + Vuex + Element UI + Axios + WebSocket + ECharts
- **测试**：Postman + JMeter + Spring Boot Test（MockMvc）

---

## 核心功能（前端）

- 用户端：注册/登录、AI对话（WebSocket）、情绪日记、知识库浏览与收藏、个人信息管理
- 管理员端：情绪热力图、数据统计仪表盘、用户管理、文章管理（含分类树）、咨询记录查看、AI任务队列监控

---

## 快速启动（前端）

bash
cd frontend
npm install
# 配置 vue.config.js 代理后端地址
npm run serve   # 开发
npm run build   # 生产