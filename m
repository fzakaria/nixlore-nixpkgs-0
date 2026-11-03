From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pay-respects: enable structuredAttrs
Date: Tue, 03 Nov 2026 10:22:29 +0000
Message-ID: <582463.c6601058280@nixpkgs.nixlore.dev>
In-Reply-To: <582463@nixpkgs.nixlore.dev>
References: <582463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582463#issuecomment-6601058280
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (and we should probably enable `strictDeps` while we're at it)

`strictDeps` is always enabled by the rust builder, no need to manually do anything.
