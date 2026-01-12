From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.0 -> 1.3.1
Date: Mon, 12 Jan 2026 05:07:06 +0000
Message-ID: <475590.c3736899739@nixpkgs.nixlore.dev>
In-Reply-To: <475590@nixpkgs.nixlore.dev>
References: <475590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475590#issuecomment-3736899739
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. ~~This fixes a bug with autologin where `hyprland-uwsm.desktop`  is selected over `hyprland.desktop`, even with auto_login_session = "hyprland" .~~

Never mind, it doesn't fix that bug.
