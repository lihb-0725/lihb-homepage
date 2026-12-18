---
title: "无限数独 Infinite Sudoku：一个 60 KB 的离线安卓数独游戏"
date: 2026-12-18T12:30:00+01:00
draft: false
tags: ["Android", "开源", "小工具"]
categories: ["项目"]
summary: "3 种难度、无尽关卡、每局唯一解、16 种语言、零权限、装上就能玩 —— 一个我做的离线安卓数独，APK 只有 60 KB。"
---

**Infinite Sudoku（无限数独）** 是我做的一个轻量离线安卓数独游戏。写它的初衷很简单：应用商店里的数独要么塞满广告，要么要各种权限，要么动辄几十上百 MB。于是我想，一个数独到底需要多大？答案是——**60 KB**。

## 特点

- **3 种难度，无尽关卡** —— 简单 / 中等 / 困难，每一档的提示数会随着关卡递增而减少（简单 44→38，中等 35→30，困难 29→24）
- **每局唯一解** —— 所有题目在设备本地生成，保证唯一解
- **段位系统** —— 简单 +1 分、中等 +2 分、困难 +3 分；从 Rookie 一路升到 Legend，然后是 Legend Lv.1、Lv.2……没有尽头
- **实用功能** —— 星级评分、最佳用时、笔记（候选数）、撤销、擦除、提示、错误高亮、自动存档
- **16 种语言** —— 简体中文、繁體中文、English、Español、Français、Deutsch、Italiano、Português、Polski、Русский、Українська、Türkçe、日本語、한국어、Tiếng Việt、Bahasa Indonesia
- **零权限、完全离线** —— 不联网、不申请任何权限，Android 5.0 及以上均可运行

## 安装

[⬇️ 下载 InfiniteSudoku-v1.2.apk](https://github.com/lihb-0725/infinite-sudoku/blob/main/apk/InfiniteSudoku-v1.2.apk)（在页面里点 **Download raw file**），在手机上打开并允许"安装未知来源应用"即可。

## 项目地址

👉 [github.com/lihb-0725/infinite-sudoku](https://github.com/lihb-0725/infinite-sudoku)

## 一些小技术细节

- 不用 Gradle：直接 `aapt` + `javac` + `d8` + `apksigner` 一组命令行工具就能打出 APK，构建脚本在仓库的 `build.sh` 里
- 题目生成用的是回溯 + 唯一解验证，棋盘数据结构很紧凑，这也是体积能做到这么小的原因之一
- 16 种语言的文案集中在 `tools/translations.py`，改完后 `python3 tools/gen_i18n.py` 重新生成即可

如果你玩了发现 bug，或者想加什么功能，欢迎在 GitHub 上提 issue。
