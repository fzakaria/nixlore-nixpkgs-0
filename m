From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Mon, 04 Aug 2025 15:33:19 +0000
Message-ID: <428168.rc2251850436@nixpkgs.nixlore.dev>
In-Reply-To: <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev> <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#discussion_r2251850436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -62,6 +62,8 @@
>  
>  - The systemd initrd will now respect `x-systemd.wants` and `x-systemd.requires` for reliably unlocking multi-disk bcachefs volumes.
>  
> +- `installShellCompletion`: Now supports Nushell completion files

```suggestion
- `installShellCompletion` now supports Nushell completion files
```
