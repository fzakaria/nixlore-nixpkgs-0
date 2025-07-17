From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swag: 1.16.4 -> 1.16.5
Date: Thu, 17 Jul 2025 14:42:09 +0000
Message-ID: <426021.c3084347888@nixpkgs.nixlore.dev>
In-Reply-To: <426021@nixpkgs.nixlore.dev>
References: <426021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426021#issuecomment-3084347888
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie ... I see that `pufferpanel` failed to build with this PR, and it takes a dependency on `go-swag`:

https://github.com/NixOS/nixpkgs/blob/0f7ea5e75f46b5b13d5ec6d6978ff4d6d9210528/pkgs/by-name/pu/pufferpanel/package.nix#L7

Do you have any insight into what's going on?
