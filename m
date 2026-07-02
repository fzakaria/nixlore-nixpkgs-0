From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 09:26:44 +0000
Message-ID: <537659.c4864221720@nixpkgs.nixlore.dev>
In-Reply-To: <537659@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#issuecomment-4864221720
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also suggest providing a reproducible script how eval improvement numbers were measured, such that a reviewer can run it and verify the numbers.

The nixpkgs CI has numbers: https://github.com/NixOS/nixpkgs/actions/runs/28564629238?pr=537659.
These would actually be useful if the PR was split up. All we know now is that some of this is valid, but not exactly what.
