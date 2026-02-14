From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Sat, 14 Feb 2026 00:11:42 +0000
Message-ID: <490264.rc2806602298@nixpkgs.nixlore.dev>
In-Reply-To: <490264.patch.ed0a5a637c84@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev> <490264.patch.ed0a5a637c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264#discussion_r2806602298
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts.nix b/pkgs/by-name/mp/mpv/scripts.nix

```suggestion
    mpv-cheatsheet = throw "'mpv-cheatsheet' is no longer maintained, use 'mpv-cheatsheet-ng' instead"; # added 2026-02-13
```
