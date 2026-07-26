From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 02:51:17 +0000
Message-ID: <545814.rc3651603364@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6b486acbd901@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6b486acbd901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651603364
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -22,6 +22,11 @@
> 
> +- [Freenet](https://freenet.org/), a peer-to-peer platform for decentralized
> +  applications, is now available as
> +  [services.freenet-core](#opt-services.freenet-core.enable). The `-core`
> +  suffix distinguishes it from the existing Java/Hyphanet service.

Should be more specific about comparison between Freenet and Hyphanet
