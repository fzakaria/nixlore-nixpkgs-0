From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: clean up disabled tests
Date: Tue, 24 Mar 2026 14:28:35 +0000
Message-ID: <499853.rc2982006959@nixpkgs.nixlore.dev>
In-Reply-To: <499853.patch.e1e70b7ec4e4@nixpkgs.nixlore.dev>
References: <499853@nixpkgs.nixlore.dev> <499853.patch.e1e70b7ec4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499853#discussion_r2982006959
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -19,6 +20,9 @@
>    pytestCheckHook,
>    requests,

Why these blank lines?
