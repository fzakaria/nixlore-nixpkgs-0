From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sun, 16 Aug 2026 18:41:03 +0000
Message-ID: <551676.rc3792540095@nixpkgs.nixlore.dev>
In-Reply-To: <551676.patch.05a11d30d645@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev> <551676.patch.05a11d30d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#discussion_r3792540095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix

```suggestion
    homepage = "https://github.com/hudson-trading/slang-server";
    changelog = "https://github.com/hudson-trading/slang-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
