From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustedCheckHook: init
Date: Fri, 23 Jan 2026 16:36:15 +0000
Message-ID: <481930.rc2721983665@nixpkgs.nixlore.dev>
In-Reply-To: <481930.rc2721904052@nixpkgs.nixlore.dev>
References: <481930@nixpkgs.nixlore.dev> <481930.rc2721904052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481930#discussion_r2721983665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/busted-check-hook.sh b/pkgs/development/interpreters/lua-5/hooks/busted-check-hook.sh
> @@ -0,0 +1,23 @@
> +# Setup hook for checking whether Python imports succeed

Now I better understand how plagiarists get caught :o (I copy/pasted the pytest-check-hook ^^')
