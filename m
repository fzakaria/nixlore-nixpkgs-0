From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noogle-search: init at 0.2.0
Date: Fri, 13 Feb 2026 14:34:47 +0000
Message-ID: <487263.r3797626611@nixpkgs.nixlore.dev>
In-Reply-To: <487263@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263#pullrequestreview-3797626611
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd move the `passthru` below the `postInstall` hook, but this is just personal preferences.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
