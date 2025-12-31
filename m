From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Wed, 31 Dec 2025 01:52:04 +0000
Message-ID: <475182.r3620027993@nixpkgs.nixlore.dev>
In-Reply-To: <475182@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#pullrequestreview-3620027993
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These commits should be squashed. Otherwise LGTM, with the upstream patch always applying over our substitution - since this seems to affect non pico-enabled builds (`speechd-minimal`) as well

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
