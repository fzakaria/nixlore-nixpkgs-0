From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets: add comma, nix-prefetch-github, nixos-option
Date: Tue, 05 May 2026 11:33:56 +0000
Message-ID: <462022.c4378819311@nixpkgs.nixlore.dev>
In-Reply-To: <462022@nixpkgs.nixlore.dev>
References: <462022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462022#issuecomment-4378819311
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol: not quite sure I read your logs right, but it seems to me that lix (dependency) did not build correctly on x86-darwin? locally it seems to be just 'lix-2.96.0' (git) that doesn't work, which is something that upstream lix probably has to take care of - which means those failures should not hinder this getting merged.
