From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.46.99 -> 4.46.101
Date: Wed, 08 Oct 2025 12:11:34 +0000
Message-ID: <449817.rc2413650429@nixpkgs.nixlore.dev>
In-Reply-To: <449817.patch.b33c310ce2ff@nixpkgs.nixlore.dev>
References: <449817@nixpkgs.nixlore.dev> <449817.patch.b33c310ce2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449817#discussion_r2413650429
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack/sources.nix b/pkgs/by-name/sl/slack/sources.nix
> @@ -1,26 +1,26 @@
> [...]
> -      url = "https://downloads.slack-edge.com/desktop-releases/mac/x64/4.46.99/Slack-4.46.99-macOS.dmg";
> -      hash = "sha256-rDuRCf1sHZaie91kW0qrdSUrvugCTq1mxnooxoZVPdY=";
> +      url = "https://downloads.slack-edge.com/desktop-releases/mac/x64/4.46.101/Slack-4.46.101-macOS.dmg";
> +      hash = "sha256-fNNgslRmporwMM4059ZSQcJ3WEPg/BwZTl+kZC8/bfQ=";
>      };
>    };
>    x86_64-linux = {
>      version = "4.46.99";

```suggestion
    version = "4.46.101";
```
