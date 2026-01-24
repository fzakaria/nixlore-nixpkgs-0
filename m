From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Sat, 24 Jan 2026 18:23:45 +0000
Message-ID: <481526.c3795307083@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526#issuecomment-3795307083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe reach out to upstream via e.g. mailing list?
The problem with an escape hatch is IMHO that if this is actually unsupported behavior (or subtly broken behavior that we just didn't notice during testing), then this shouldn't be the default in the first place.
