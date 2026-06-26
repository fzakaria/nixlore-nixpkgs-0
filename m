From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Fri, 26 Jun 2026 11:20:16 +0000
Message-ID: <527621.r4579046443@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#pullrequestreview-4579046443
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Pushed a fix to repair chekcMeta=true evaluation, `meta.teams` doesn't exist (yet) for tests.

Looking good now, though.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
