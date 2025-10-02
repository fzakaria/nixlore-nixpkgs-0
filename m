From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.dreo: init at 1.3.3
Date: Thu, 02 Oct 2025 12:13:52 +0000
Message-ID: <447707.rc2398586519@nixpkgs.nixlore.dev>
In-Reply-To: <447707.patch.1e106f645359@nixpkgs.nixlore.dev>
References: <447707@nixpkgs.nixlore.dev> <447707.patch.1e106f645359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447707#discussion_r2398586519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/dreo/package.nix b/pkgs/servers/home-assistant/custom-components/dreo/package.nix

Please use `pytestCheckHook`.
