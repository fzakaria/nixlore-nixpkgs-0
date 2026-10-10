From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installAgentSkills: skip in fixed-output derivations
Date: Sat, 10 Oct 2026 20:54:26 +0000
Message-ID: <572305.c6102075352@nixpkgs.nixlore.dev>
In-Reply-To: <572305@nixpkgs.nixlore.dev>
References: <572305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572305#issuecomment-6102075352
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> more important: how did this hook get propagated into the go vendor fods?

Line 96

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix
