From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sat, 14 Feb 2026 20:04:32 +0000
Message-ID: <490123.c3902435047@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#issuecomment-3902435047
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't you applying the patch twice?

I don't think so... I am applying it to bin if it is non open driver, and to open if it is open driver. At least, this is my intention.
