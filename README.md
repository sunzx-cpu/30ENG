

# 叁拾工程询价App (30ENG)

## 平台简介

叁拾工程询价App是一个基于 **UniApp** 跨平台框架开发的工程询价应用前端项目。本项目旨在为工程行业提供高效、便捷的移动端询价与业务流程支持。

*   **框架核心:** Vue.js, UniApp (支持多端运行：iOS、Android、H5、微信小程序等)。
*   **UI组件库:** Element UI, tm-vuetify (基于Vue 3)。
*   **样式预处理器:** SCSS。
*   **状态管理:** Vuex。

## 内置功能

本项目包含以下核心业务模块：

1.  **用户中心:** 用户注册、登录、管理个人资料。
2.  **首页:** 应用入口，展示主要功能入口、轮播图或公告信息。
3.  **询价中心 (Quote):** 工程项目的在线询价功能，填写参数并提交。
4.  **案例展示 (Case):** 展示过往工程案例，支持详情查看。
5.  **联系与关于:** 公司/团队联系信息及平台介绍。
6.  **权限认证:** 基于 JWT (JSON Web Token) 的无状态认证机制。
7.  **动态菜单:** 根据用户角色动态加载侧边栏或底部TabBar菜单。

## 项目结构

```text
30ENG-APP/
├── api/                  # 接口封装 (axios等)
│   ├── login.js
│   └── system/           # 系统相关接口
├── components/           # 公共组件
│   ├── menubar.vue       # 菜单栏组件
│   ├── tabbar.vue        # 底部导航栏组件
│   └── u-parse/          # 富文本解析组件
├── pages/                # 业务页面
│   ├── index/            # 首页
│   ├── login/            # 登录页
│   ├── quote/            # 询价页
│   ├── case/             # 案例页
│   └── ...
├── plugins/              # 插件 (如弹窗、权限检查)
├── static/               # 静态资源 (图片、图标、样式)
├── store/                # Vuex 状态管理
│   └── user.js           # 用户状态模块
├── tm-vuetify/           # 第三方UI组件库 (tm-vuetify)
├── App.vue               # 应用入口组件
├── main.js               # 应用入口文件
├── pages.json            # 页面路由配置
├── manifest.json         # 应用配置文件
└── config.js             # 应用程序配置
```

## 技术亮点

*   **跨平台开发:** 使用 UniApp，只需一套代码，即可发布到多个平台。
*   **组件化开发:** 页面逻辑与UI组件分离，通过 `components` 目录复用通用UI。
*   **富文本支持:** 集成 `u-parse` 用于渲染案例详情等HTML内容。
*   **样式管理:** 使用 SCSS 进行样式编写，支持变量和混入 (Mixins)。

## 快速开始

### 环境准备

确保已安装 [Node.js](https://nodejs.org/) (建议 v14+) 和 [HBuilderX](https://www.dcloud.io/hbuilderx.html) (推荐用于UniApp开发) 或者使用命令行工具。

### 安装依赖

在项目根目录 `30ENG-APP` 下打开终端：

```bash
# 使用 npm (速度较慢，可以使用 cnpm 或 yarn)
npm install

# 或者使用 cnpm
# cnpm install
```

### 运行项目

#### 方式一：HBuilderX (推荐)
1.  打开 HBuilderX。
2.  导入 `30ENG-APP` 文件夹。
3.  顶部菜单选择 **运行** -> **运行到浏览器** 或 **运行到手机/模拟器**。

#### 方式二：命令行 (以 H5 为例)

```bash
# 安装 uni-app 命令行工具
npm install -g @vue/cli-init
# 或者使用已有脚本

# 开发模式
npm run dev
# 构建生产版本
npm run build
```

### 配置说明

*   **接口配置:** 在 `config.js` 或 `store/user.js` 中配置 `baseUrl` (后端服务接口地址)。
*   **权限控制:** 路由守卫逻辑位于 `permission.js`，未登录用户将被重定向至登录页。

## 许可证

本项目仅供学习研究使用，禁止用于任何商业目的。作者对使用本项目产生的任何后果不承担任何责任，如不同意请立即停止使用并删除所有相关文件。

**Copyright (c) 2023 叁拾工程**