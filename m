From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unison-ucm: 0.5.47 -> 0.5.48
Date: Mon, 22 Sep 2025 16:25:57 +0000
Message-ID: <445262.r3253883595@nixpkgs.nixlore.dev>
In-Reply-To: <445262@nixpkgs.nixlore.dev>
References: <445262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445262#pullrequestreview-3253883595
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but since you've added aarch64-linux I think that you should add it to the `platforms` metadata for the derivation.

Reviewed-by: ceedubs <ceedubs@users.noreply.github.com>
