From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 13:20:55 +0000
Message-ID: <599980.c7587390218@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7587390218
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, forgot to mention #527922 would be needed too. And yes, I have a custom binary which replaces the `activate` script as well. So a few more pieces needed to actually achieve the bashless switch.
