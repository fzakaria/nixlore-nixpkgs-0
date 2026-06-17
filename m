From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 17 Jun 2026 21:29:19 +0000
Message-ID: <529980.rc3431581738@nixpkgs.nixlore.dev>
In-Reply-To: <529980.patch.6d82d0dbab6e@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev> <529980.patch.6d82d0dbab6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#discussion_r3431581738
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix

```suggestion
    maintainers = with lib.maintainers; [ flacks khaneliman ];
```
