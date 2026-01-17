From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/acme: fix ReadWritePaths for acme-${domain}.service
Date: Sat, 17 Jan 2026 19:43:13 +0000
Message-ID: <481131.r3674380932@nixpkgs.nixlore.dev>
In-Reply-To: <481131@nixpkgs.nixlore.dev>
References: <481131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481131#pullrequestreview-3674380932
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A nixosTests.acme` passes.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
