From: "0hlov3" <0hlov3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.12.7 -> 1.13.0
Date: Wed, 29 Apr 2026 21:24:59 +0000
Message-ID: <514741.rc3164262330@nixpkgs.nixlore.dev>
In-Reply-To: <514741.rc3164178418@nixpkgs.nixlore.dev>
References: <514741@nixpkgs.nixlore.dev> <514741.rc3164178418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514741#discussion_r3164262330
X-GitHub-Login: 0hlov3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -6,19 +6,18 @@
>    installShellFiles,
>    versionCheckHook,
>  }:
> -

Sorry, I'll fix this, seems that `treefmt pkgs/by-name/ta/talosctl/package.nix` removes the whitespaces. 😮
