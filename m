From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devede: make various improvements to the derivation
Date: Sun, 24 May 2026 20:14:25 +0000
Message-ID: <521088.c4529846137@nixpkgs.nixlore.dev>
In-Reply-To: <521088@nixpkgs.nixlore.dev>
References: <521088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521088#issuecomment-4529846137
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work, yes. I've made it easy to override, just in case people want either the default 'arial' or another font without hacking the derivation with `overrideAttrs` or something.
