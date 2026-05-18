From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: 0.73.0 -> 0.75.3 and change source repo
Date: Mon, 18 May 2026 10:46:18 +0000
Message-ID: <520018.rc3258255732@nixpkgs.nixlore.dev>
In-Reply-To: <520018.patch.550326b1163c@nixpkgs.nixlore.dev>
References: <520018@nixpkgs.nixlore.dev> <520018.patch.550326b1163c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520018#discussion_r3258255732
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix

I missed this ;)

```diff
-    changelog = "https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/CHANGELOG.md";
+    changelog = "https://github.com/earendil-works/pi/blob/main/packages/coding-agent/CHANGELOG.md";
```
