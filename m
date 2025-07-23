From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/meilisearch: harden
Date: Wed, 23 Jul 2025 23:40:33 +0000
Message-ID: <427768.r3049444153@nixpkgs.nixlore.dev>
In-Reply-To: <427768@nixpkgs.nixlore.dev>
References: <427768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427768#pullrequestreview-3049444153
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good.
I sometimes wish we had hardening options groups that we could just merge into the config. There could be a tcp_server group and we would think just once what goes into the group and not need to rethink it on every service.

Leaving a couple of days open in case someone else wants to review.

Reviewed-by: happysalada <happysalada@users.noreply.github.com>
