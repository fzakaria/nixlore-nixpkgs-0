From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 21:39:10 +0000
Message-ID: <469865.rc2819208285@nixpkgs.nixlore.dev>
In-Reply-To: <469865.rc2818946350@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.rc2818946350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819208285
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -33,7 +34,7 @@
>  
>  buildPythonApplication rec {

Thanks. I don't think you have to anymore, that was a me problem: hadn't updated my nixpkgs. The [failing CI with the finaAttrs version](https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3917208532) are, though. Help appreciated here.
