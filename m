From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] openssl: disable failing test on cross to musl
Date: Sun, 12 Oct 2025 12:56:09 +0000
Message-ID: <451291.r3328474467@nixpkgs.nixlore.dev>
In-Reply-To: <451291@nixpkgs.nixlore.dev>
References: <451291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451291#pullrequestreview-3328474467
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Unless we somehow force tests to use musl perl, which I don't know if it's possible, this is a good isolated solution.

Reviewed-by: booxter <booxter@users.noreply.github.com>
