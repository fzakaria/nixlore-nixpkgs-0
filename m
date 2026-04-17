From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-session: enable strictDeps
Date: Fri, 17 Apr 2026 00:07:58 +0000
Message-ID: <510550.c4264267413@nixpkgs.nixlore.dev>
In-Reply-To: <510550@nixpkgs.nixlore.dev>
References: <510550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510550#issuecomment-4264267413
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:joy: `libxfce4ui` `libxfce4util` `libxfce4windowing` `xfconf` looks weird to me, is that an issue of `XDT_CHECK_PACKAGE`? (and if yes, will it be easy to patch `xfce4-dev-tools` instead, or just wait for Xfce 4.22 where meson will be the preferred build system...)
