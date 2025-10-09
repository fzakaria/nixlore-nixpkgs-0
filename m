From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: init module
Date: Thu, 09 Oct 2025 23:51:31 +0000
Message-ID: <439935.rc2418202704@nixpkgs.nixlore.dev>
In-Reply-To: <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
References: <439935@nixpkgs.nixlore.dev> <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439935#discussion_r2418202704
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -124,6 +124,8 @@
>  
>  - [Prometheus Storagebox Exporter](https://github.com/fleaz/prometheus-storagebox-exporter), a Prometheus exporter for Hetzner storage boxes.
>  
> +- [pmount]("https://salsa.debian.org/debian/pmount"), a tool that allows normal users to mount removable devices without requiring root privileges Available at [programs.pmount](#opt-programs.pmount.enable).

I don't think this will render correctly

```suggestion
- [pmount](https://salsa.debian.org/debian/pmount), a tool that allows normal users to mount removable devices without requiring root privileges Available at [programs.pmount](#opt-programs.pmount.enable).
```
