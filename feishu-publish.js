// 飞书应用自动发布脚本
// 使用方法：
// 1. 打开 https://open.feishu.cn/app/cli_a93bac42f67a1cd6/version
// 2. 按 F12 打开开发者工具，切换到 Console
// 3. 输入 allow pasting 回车
// 4. 复制以下全部代码，粘贴到 Console，回车执行

(function() {
    console.log('%c[飞书自动发布]', 'background:#3370FF;color:white;padding:4px 8px;', '开始执行...');
    
    // 等待元素出现
    function waitForElement(selector, timeout = 10000) {
        return new Promise((resolve, reject) => {
            const start = Date.now();
            const timer = setInterval(() => {
                const el = document.querySelector(selector);
                if (el) {
                    clearInterval(timer);
                    resolve(el);
                }
                if (Date.now() - start > timeout) {
                    clearInterval(timer);
                    reject('超时');
                }
            }, 500);
        });
    }
    
    async function autoPublish() {
        try {
            // 步骤1：点击"创建版本"按钮
            console.log('步骤1：查找创建版本按钮...');
            const createBtn = await waitForElement('button:contains("创建版本"), [data-testid="create-version"], .create-version-btn');
            createBtn.click();
            console.log('%c✓', 'color:green', '已点击创建版本');
            
            // 等待弹窗出现
            await new Promise(r => setTimeout(r, 1500));
            
            // 步骤2：填写版本号
            console.log('步骤2：填写版本号...');
            const versionInput = await waitForElement('input[placeholder*="版本号"], input[name="version"], .version-input input');
            versionInput.value = '1.0.0';
            versionInput.dispatchEvent(new Event('input', {bubbles: true}));
            versionInput.dispatchEvent(new Event('change', {bubbles: true}));
            console.log('%c✓', 'color:green', '已填写版本号 1.0.0');
            
            // 步骤3：选择移动端默认能力
            console.log('步骤3：选择移动端能力...');
            const mobileSelect = await waitForElement('select[name="mobileDefaultCapability"], .mobile-capability select');
            mobileSelect.value = 'bot';
            mobileSelect.dispatchEvent(new Event('change', {bubbles: true}));
            console.log('%c✓', 'color:green', '已选择移动端能力');
            
            // 步骤4：选择桌面端默认能力
            console.log('步骤4：选择桌面端能力...');
            const desktopSelect = await waitForElement('select[name="desktopDefaultCapability"], .desktop-capability select');
            desktopSelect.value = 'bot';
            desktopSelect.dispatchEvent(new Event('change', {bubbles: true}));
            console.log('%c✓', 'color:green', '已选择桌面端能力');
            
            // 步骤5：填写更新说明
            console.log('步骤5：填写更新说明...');
            const descInput = await waitForElement('textarea[placeholder*="更新说明"], textarea[name="releaseNote"], .release-note textarea');
            descInput.value = 'AI助手初版发布';
            descInput.dispatchEvent(new Event('input', {bubbles: true}));
            console.log('%c✓', 'color:green', '已填写更新说明');
            
            // 步骤6：点击保存
            await new Promise(r => setTimeout(r, 1000));
            console.log('步骤6：点击保存...');
            const saveBtn = await waitForElement('button:contains("保存"), button[type="submit"], .save-btn');
            saveBtn.click();
            console.log('%c✓', 'color:green', '已点击保存');
            
            // 等待保存完成
            await new Promise(r => setTimeout(r, 2000));
            
            // 步骤7：点击发布
            console.log('步骤7：点击发布...');
            const publishBtn = await waitForElement('button:contains("发布"), button:contains("提交审核"), .publish-btn');
            publishBtn.click();
            console.log('%c✓', 'color:green', '已点击发布');
            
            console.log('%c[飞书自动发布]', 'background:#4CAF50;color:white;padding:4px 8px;', '✅ 全部完成！');
            
        } catch (err) {
            console.error('%c[飞书自动发布]', 'background:#f44336;color:white;padding:4px 8px;', '❌ 出错:', err);
            console.log('请手动完成发布流程');
        }
    }
    
    autoPublish();
})();