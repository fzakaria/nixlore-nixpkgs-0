From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: add meta.identifiers.cpeParts
Date: Fri, 20 Nov 2026 16:27:55 +0000
Message-ID: <590900.r5995960386@nixpkgs.nixlore.dev>
In-Reply-To: <590900@nixpkgs.nixlore.dev>
References: <590900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590900#pullrequestreview-5995960386
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks correct

no need for staging-26.11 backport manually, periodics are doing master -> staging-next-26.11 -> staging-26.11 right now (when they don't fail due to conflicts, anyway)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
