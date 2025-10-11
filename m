From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 11 Oct 2025 08:00:08 +0000
Message-ID: <444742.rc2422580363@nixpkgs.nixlore.dev>
In-Reply-To: <444742@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2422580363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix

```suggestion
    homepage = "https://github.com/tenstorrent/tt-topology";
    changelog = "https://github.com/tenstorrent/tt-topology/blob/${src.tag}/CHANGELOG.md";
```
