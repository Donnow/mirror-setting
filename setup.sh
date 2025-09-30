# 设置默认 HTTP 代理（使用V2rayN）

shell=$0  # 修正：移除 $ 前缀
cat >> ~/.${shell}rc << 'EOF'
export http_proxy="http://127.0.0.1:10808"
export https_proxy="http://127.0.0.1:10808"
export all_proxy="socks5://127.0.0.1:10808"
EOF

# 设置 git 代理地址
if command -v git > /dev/null 2>&1; then
    git config --global http.proxy http://127.0.0.1:10809  # 修正：使用 10809，与初始一致
    git config --global https.proxy http://127.0.0.1:10809
    echo "Git 代理设置完成。"
else
    echo "Git 未安装，跳过 git 代理设置。"
fi

# 设置 apt 镜像（仅适用于 Debian/Ubuntu/Kali）
if command -v apt > /dev/null 2>&1; then
    echo "检测到 apt，开始设置镜像..."
    # 备份原文件（如果未备份）
    if [ ! -f /etc/apt/sources.list.backup ]; then
        sudo cp /etc/apt/sources.list /etc/apt/sources.list.backup
        echo "已备份 sources.list。"
    else
        echo "备份已存在，跳过备份。"
    fi
    # 使用国内镜像进行替换
    sudo tee /etc/apt/sources.list > /dev/null << 'EOF'
deb http://mirrors.ustc.edu.cn/kali kali-rolling main non-free contrib
deb-src http://mirrors.ustc.edu.cn/kali kali-rolling main non-free contrib
EOF
    echo "Apt 镜像设置完成。请运行 'sudo apt update' 更新。"
else
    echo "未检测到 apt，跳过 apt 镜像设置。"
fi