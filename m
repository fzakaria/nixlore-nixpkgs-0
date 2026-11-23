From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpp-utilities: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig, modernize
Date: Mon, 23 Nov 2026 19:50:22 +0000
Message-ID: <592218.c7112175982@nixpkgs.nixlore.dev>
In-Reply-To: <592218@nixpkgs.nixlore.dev>
References: <592218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592218#issuecomment-7112175982
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: derivation '/nix/store/w7wfx03ykg2x8rgl36r7fvinj2abqray-qtutilities-6.22.2.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
┏━ 1 Errors: 
┃ error: derivation '/nix/store/w7wfx03ykg2x8rgl36r7fvinj2abqray-qtutilities-6.22.2.drv' specifies a sandbox profile, but this is only allowed whe…
┣━ Dependency Graph with 5 roots:
```
