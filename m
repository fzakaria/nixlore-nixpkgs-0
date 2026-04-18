From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.navbar-card: use finalAttrs, add update script, support aarch64-linux
Date: Sat, 18 Apr 2026 04:10:42 +0000
Message-ID: <508170.c4272671357@nixpkgs.nixlore.dev>
In-Reply-To: <508170@nixpkgs.nixlore.dev>
References: <508170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508170#issuecomment-4272671357
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only worked on x86_64 previously

Should we add `meta.badPlatforms` or is it a dependency that fails to build?
