From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: enable strictDeps
Date: Tue, 30 Jun 2026 21:27:21 +0000
Message-ID: <537164.rc3501927865@nixpkgs.nixlore.dev>
In-Reply-To: <537164.patch.65f28bb3d062@nixpkgs.nixlore.dev>
References: <537164@nixpkgs.nixlore.dev> <537164.patch.65f28bb3d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537164#discussion_r3501927865
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj/package.nix b/pkgs/by-name/pr/proj/package.nix

```nix
buildInputs = [ writableTmpDirAsHomeHook ];
```
?
