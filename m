From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vuls: init
Date: Wed, 13 Aug 2025 22:04:15 +0000
Message-ID: <429283.rc2274746885@nixpkgs.nixlore.dev>
In-Reply-To: <429283.patch.dd6b706dd33e@nixpkgs.nixlore.dev>
References: <429283@nixpkgs.nixlore.dev> <429283.patch.dd6b706dd33e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429283#discussion_r2274746885
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -80,6 +80,8 @@
>  
>  - [paisa](https://github.com/ananthakumaran/paisa), a personal finance tracker and dashboard. Available as [services.paisa](#opt-services.paisa.enable).
>  
> +- [vuls](https://github.com/future-architect/vuls), a agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries and Network devices. Available as [services.vuls](#opt-services.vuls.enable)

```suggestion
- [vuls](https://github.com/future-architect/vuls), an agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries and Network devices. Available as [services.vuls](#opt-services.vuls.enable)
```
