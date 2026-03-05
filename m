From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.steampy: init at 1.2.1
Date: Thu, 05 Mar 2026 21:08:30 +0000
Message-ID: <490823.rc2892336300@nixpkgs.nixlore.dev>
In-Reply-To: <490823.patch.53d447b93071@nixpkgs.nixlore.dev>
References: <490823@nixpkgs.nixlore.dev> <490823.patch.53d447b93071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490823#discussion_r2892336300
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steampy/default.nix b/pkgs/development/python-modules/steampy/default.nix

```suggestion
  setuptools,
  
  # dependencies
  beautifulsoup4
  requests
  rsa
```
