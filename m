From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-clasp: fix postInstall rm on missing symlinks
Date: Tue, 13 Jan 2026 14:52:03 +0000
Message-ID: <476952.c3744785883@nixpkgs.nixlore.dev>
In-Reply-To: <476952@nixpkgs.nixlore.dev>
References: <476952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476952#issuecomment-3744785883
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package actually needs a major version bump, and it isn't a trivial one:

- https://github.com/NixOS/nixpkgs/pull/479708

I'm closing this PR in favor of the above.
