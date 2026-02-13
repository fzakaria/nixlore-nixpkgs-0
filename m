From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: init at 4.31.0
Date: Fri, 13 Feb 2026 15:17:35 +0000
Message-ID: <480935.rc2804729002@nixpkgs.nixlore.dev>
In-Reply-To: <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
References: <480935@nixpkgs.nixlore.dev> <480935.patch.f6f584bf3060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480935#discussion_r2804729002
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix

```suggestion
    homepage = "https://crazymax.dev/diun";
    changelog = "https://crazymax.dev/diun/changelog/";
```

This one is to include a changelog for the update script https://github.com/NixOS/nixpkgs/pull/480935/changes#r2804723967 so it's displayed when @r-ryantm updates this package.
