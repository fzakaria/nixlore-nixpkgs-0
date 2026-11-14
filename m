From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkProtonBinDerivation: add userSettings
Date: Sat, 14 Nov 2026 21:00:30 +0000
Message-ID: <588189.r5907133649@nixpkgs.nixlore.dev>
In-Reply-To: <588189@nixpkgs.nixlore.dev>
References: <588189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588189#pullrequestreview-5907133649
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good and works as expected.

A minor thing, maybe the addition of `__structuredAttrs` should be made in a seperate commit, and while we are at it we may want to add `strictDeps` as well.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
