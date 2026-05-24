From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:41:36 +0000
Message-ID: <509610.rc3295203746@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295203746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -10,6 +10,8 @@
> 
> +- [Autokuma](https://github.com/BigBoot/AutoKuma), automatically setting up uptime-kuma monitors from docker container labels and from files, now also configurable using nix as [services.autokuma](#opt-services.autokuma.enable)

```suggestion
- [Autokuma](https://github.com/BigBoot/AutoKuma), automatically sets up uptime-kuma monitors from docker container labels and from files, now also configurable using nix as [services.autokuma](#opt-services.autokuma.enable)
```
