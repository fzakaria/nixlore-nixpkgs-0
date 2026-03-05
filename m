From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: build web assets from source
Date: Thu, 05 Mar 2026 01:48:41 +0000
Message-ID: <495006.r3893093360@nixpkgs.nixlore.dev>
In-Reply-To: <495006@nixpkgs.nixlore.dev>
References: <495006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495006#pullrequestreview-3893093360
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a great change. I believe it also will allow us to start auto updating to new released package versions via nixpkgs-update / updateScript. I believe the main blocker before was this inner web-assets derivation.

Reviewed-by: blakesmith <blakesmith@users.noreply.github.com>
