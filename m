From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Sat, 28 Nov 2026 07:20:04 +0000
Message-ID: <573214.rc4726001844@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214#discussion_r4726001844
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -33,6 +33,8 @@
>  - [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
>    is available through [services.dufs](#opt-services.dufs.enable).
>  
> +- [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).

Unless you want this in 26.11 release, this should be in 27.05 release notes.
