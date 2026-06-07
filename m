From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yscan: init at 0.1.0
Date: Sun, 07 Jun 2026 16:30:29 +0000
Message-ID: <529090.rc3369700475@nixpkgs.nixlore.dev>
In-Reply-To: <529090.patch.774f85f0091f@nixpkgs.nixlore.dev>
References: <529090@nixpkgs.nixlore.dev> <529090.patch.774f85f0091f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529090#discussion_r3369700475
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ys/yscan/package.nix b/pkgs/by-name/ys/yscan/package.nix

```suggestion
      url = "https://github.com/yetidevworks/yscan/commit/54c0d9f008e0a9205ff639db8223c0a89fe72f34.patch?full_index=1";
```

This avoids GitHub's varying the length of short commit hashes. See issue #257446
- #257446

The FOD hashes need to be recalculated afterward.
