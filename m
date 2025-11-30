From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.10.1 -> 1.10.2
Date: Sun, 30 Nov 2025 21:06:27 +0000
Message-ID: <466234.c3593390660@nixpkgs.nixlore.dev>
In-Reply-To: <466234@nixpkgs.nixlore.dev>
References: <466234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466234#issuecomment-3593390660
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 3 packages failed to build:
>
>     hamrs-pro
>     heptabase
>     krunker

hamrs-pro and heptabase are broken on master. krunker isn't though: ryantm bot doesn't seem to post the build logs so i'll re-run `nixpkgs-review` & see what that's about...
