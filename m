From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble, murmur: 1.5.915 -> 1.5.939
Date: Mon, 12 Oct 2026 23:44:29 +0000
Message-ID: <572809.rc4253311838@nixpkgs.nixlore.dev>
In-Reply-To: <572809.rc4253243251@nixpkgs.nixlore.dev>
References: <572809@nixpkgs.nixlore.dev> <572809.rc4253243251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572809#discussion_r4253311838
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix

well, afair this makes 1.5 working with latest GCC. you can try though, but I wouldn't invest too much time into this anymore since 1.6 is coming soon(ish) and then it's definitely superfluous.
