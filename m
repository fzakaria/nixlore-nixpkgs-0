From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sun, 01 Mar 2026 20:47:26 +0000
Message-ID: <490123.rc2869784773@nixpkgs.nixlore.dev>
In-Reply-To: <490123.patch.6d1a9a26e00b@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev> <490123.patch.6d1a9a26e00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#discussion_r2869784773
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch b/pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch

Please rebase this PR, there was a new 580.xx driver that makes this redundant
