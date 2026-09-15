From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: 0.11.3 -> 0.21.1, update source
Date: Tue, 15 Sep 2026 23:12:09 +0000
Message-ID: <563727.r5216765237@nixpkgs.nixlore.dev>
In-Reply-To: <563727@nixpkgs.nixlore.dev>
References: <563727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563727#pullrequestreview-5216765237
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! It builds and runs as expected.

For context, the new upstream source is under the same GitHub organization as the Prometheus-compatible Cortex server itself, which is linked directly in the old repository's README:

> "This repo contains tools used for interacting with [Cortex](https://github.com/cortexproject/cortex)."

Reviewed-by: iedame <iedame@users.noreply.github.com>
