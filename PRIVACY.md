# Privacy Policy / 隐私政策 — Dance Score

_Last updated / 最后更新：2026-12-17_

## English

Dance Score is a free, open-source browser game that scores dancing with your camera. The developer does not run any server for it and does not collect, receive, store or sell any of your data.

- **Camera.** Video from your camera is processed locally in your own browser (MediaPipe pose detection). Camera images are never uploaded by the app.
- **Recording (optional).** If you turn on recording, the video is created in your browser and you can download it. It stays on your device unless you choose the Google Drive option below.
- **Google Drive sharing (optional).** If you tick "scan QR to download" and sign in with Google, the app asks for one permission, `https://www.googleapis.com/auth/drive.file`, which only lets the app create and manage files that the app itself created. The recorded video is uploaded to **your own** Google Drive, set to "anyone with the link can view" so the QR code works, and the app deletes the app's own files older than 12 hours. You can also delete the file at once from the page. The access token is kept in browser memory only; the developer never receives it, your video or your Google account details.
- **Local settings.** Your choices (for example music style, effects, whether sharing is ticked) are saved in your browser's local storage on your device only.
- **Third-party services loaded by the page.** The page loads the MediaPipe library and model files from public CDNs, and, only if you choose YouTube music, the YouTube player. Those services may see your IP address under their own policies.
- **Children.** The app is not directed at children under 13.
- **Contact.** Open an issue at https://github.com/HappySamuel/dance-score/issues

## 中文

Dance Score 是一个免费、开源的浏览器小游戏，用摄像头给跳舞打分。开发者没有为它运行任何服务器，不会收集、接收、保存或出售你的任何数据。

- **摄像头**：摄像头画面只在你自己的浏览器里本地处理（MediaPipe 人体识别），应用不会上传摄像头画面。
- **录像（可选）**：开启录像后，视频在你的浏览器里生成，可以下载；除非你选择下面的 Google Drive 方式，否则只留在你的设备上。
- **Google Drive 分享（可选）**：勾选“扫码下载”并用 Google 登录后，应用只申请一项权限 `drive.file`，它只允许应用创建和管理**应用自己创建**的文件。录像会上传到**你自己的** Google Drive，设为“知道链接的人可查看”以便二维码使用，应用也会删除自己创建、超过 12 小时的旧文件；你也可以在页面上立即删除。访问令牌只保存在浏览器内存里，开发者不会收到令牌、你的视频或你的 Google 账号信息。
- **本地设置**：你的选择（如音乐风格、效果、是否勾选分享）只保存在你设备浏览器的本地存储里。
- **页面加载的第三方服务**：页面会从公共 CDN 加载 MediaPipe 库和模型文件；只有在你选择 YouTube 音乐时才会加载 YouTube 播放器。这些服务可能按各自的政策看到你的 IP 地址。
- **儿童**：本应用不面向 13 岁以下儿童。
- **联系方式**：在 https://github.com/HappySamuel/dance-score/issues 提交 issue。
