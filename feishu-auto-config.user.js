// ==UserScript==
// @name         Feishu Bot Auto Config
// @namespace    http://tampermonkey.net/
// @version      1.0
// @description  自动配置飞书机器人权限和设置
// @match        https://open.feishu.cn/app/*
// @match        https://open.larksuite.com/app/*
// @grant        none
// ==/UserScript==

(function() {
    'use strict';

    const APP_ID = 'cli_a93bac42f67a1cd6';
    const REQUIRED_PERMISSIONS = [
        'im:message:send_as_bot',
        'im:message:readonly',
        'im:message.group_at_msg:readonly',
        'im:chat:readonly',
        'im:chat.members:readonly',
        'im:chat.access_event.bot_p2p_chat:readonly'
    ];

    const EVENTS = ['im.message.receive_v1'];

    function sleep(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }

    function log(msg) {
        console.log('[飞书自动配置]', msg);
        const div = document.createElement('div');
        div.style.cssText = 'position:fixed;top:10px;right:10px;background:#4CAF50;color:white;padding:15px;border-radius:5px;z-index:99999;font-size:14px;max-width:300px;';
        div.textContent = msg;
        document.body.appendChild(div);
        setTimeout(() => div.remove(), 5000);
    }

    async function waitForSelector(selector, timeout = 10000) {
        const start = Date.now();
        while (Date.now() - start < timeout) {
            const el = document.querySelector(selector);
            if (el) return el;
            await sleep(500);
        }
        throw new Error(`等待元素超时: ${selector}`);
    }

    async function clickElement(selector) {
        const el = await waitForSelector(selector);
        el.click();
        await sleep(1000);
    }

    // 步骤1: 配置权限
    async function configurePermissions() {
        log('开始配置权限...');

        // 点击权限管理
        const permMenu = await waitForSelector('a[href*="permission"]');
        permMenu.click();
        await sleep(2000);

        // 点击批量添加权限
        const addBtn = await waitForSelector('button:contains("批量添加")');
        addBtn.click();
        await sleep(2000);

        // 搜索并添加每个权限
        for (const perm of REQUIRED_PERMISSIONS) {
            const searchBox = await waitForSelector('input[placeholder*="搜索"]');
            searchBox.value = perm;
            searchBox.dispatchEvent(new Event('input', { bubbles: true }));
            await sleep(1000);

            // 勾选找到的权限
            const checkbox = document.querySelector('.permission-item input[type="checkbox"]');
            if (checkbox && !checkbox.checked) {
                checkbox.click();
                await sleep(500);
            }
        }

        // 确认添加
        const confirmBtn = await waitForSelector('button:contains("确定")');
        confirmBtn.click();
        log('权限配置完成');
        await sleep(2000);
    }

    // 步骤2: 启用机器人能力
    async function enableBotCapability() {
        log('启用机器人能力...');

        // 点击应用能力
        const capabilityMenu = await waitForSelector('a[href*="capability"]');
        capabilityMenu.click();
        await sleep(2000);

        // 找到机器人开关并启用
        const botToggle = await waitForSelector('.bot-capability .switch');
        if (botToggle.getAttribute('aria-checked') !== 'true') {
            botToggle.click();
            log('机器人能力已启用');
        } else {
            log('机器人能力已是启用状态');
        }
        await sleep(2000);
    }

    // 步骤3: 配置事件订阅
    async function configureEvents() {
        log('配置事件订阅...');

        // 点击事件与回调
        const eventMenu = await waitForSelector('a[href*="event"]');
        eventMenu.click();
        await sleep(2000);

        // 选择长连接模式
        const wsMode = await waitForSelector('input[value="websocket"], .websocket-option');
        wsMode.click();
        await sleep(1000);

        // 添加事件
        const addEventBtn = await waitForSelector('button:contains("添加事件")');
        addEventBtn.click();
        await sleep(1000);

        for (const event of EVENTS) {
            const eventCheckbox = await waitForSelector(`input[value="${event}"]`);
            if (!eventCheckbox.checked) {
                eventCheckbox.click();
                await sleep(500);
            }
        }

        // 确认
        const confirmBtn = await waitForSelector('button:contains("确定")');
        confirmBtn.click();
        log('事件订阅配置完成');
        await sleep(2000);
    }

    // 步骤4: 发布应用
    async function publishApp() {
        log('准备发布应用...');

        // 点击版本管理与发布
        const versionMenu = await waitForSelector('a[href*="version"]');
        versionMenu.click();
        await sleep(2000);

        // 创建版本
        const createBtn = await waitForSelector('button:contains("创建版本")');
        createBtn.click();
        await sleep(2000);

        // 填写版本信息
        const versionInput = await waitForSelector('input[placeholder*="版本号"]');
        versionInput.value = '1.0.0';
        versionInput.dispatchEvent(new Event('input', { bubbles: true }));

        const descInput = await waitForSelector('textarea[placeholder*="更新说明"]');
        descInput.value = 'AI助手初版发布';
        descInput.dispatchEvent(new Event('input', { bubbles: true }));

        // 提交审核
        const submitBtn = await waitForSelector('button:contains("提交审核")');
        submitBtn.click();
        log('应用已提交审核/发布');
    }

    // 主流程
    async function main() {
        try {
            log('🚀 开始自动配置飞书机器人...');

            // 检查是否在正确的应用页面
            if (!window.location.href.includes(APP_ID)) {
                log('⚠️ 请先进入正确的应用页面');
                window.location.href = `https://open.feishu.cn/app/${APP_ID}/baseinfo`;
                return;
            }

            await configurePermissions();
            await enableBotCapability();
            await configureEvents();
            await publishApp();

            log('✅ 全部配置完成！请在飞书中搜索机器人开始对话');

        } catch (error) {
            log('❌ 配置出错: ' + error.message);
            console.error(error);
        }
    }

    // 添加启动按钮
    const btn = document.createElement('button');
    btn.textContent = '🚀 自动配置飞书机器人';
    btn.style.cssText = 'position:fixed;top:10px;left:10px;background:#3370FF;color:white;padding:10px 20px;border:none;border-radius:5px;z-index:99999;cursor:pointer;font-size:14px;';
    btn.onclick = main;
    document.body.appendChild(btn);

    log('自动配置脚本已加载，点击左上角按钮开始');
})();