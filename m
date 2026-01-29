From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: 0-unstable-2026-01-27 -> 0.1.0
Date: Thu, 29 Jan 2026 22:14:42 +0000
Message-ID: <485153.rc2743773166@nixpkgs.nixlore.dev>
In-Reply-To: <485153.patch.055b5a79e4ff@nixpkgs.nixlore.dev>
References: <485153@nixpkgs.nixlore.dev> <485153.patch.055b5a79e4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485153#discussion_r2743773166
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
```

Meh, you get the idea.
