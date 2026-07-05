From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: add wamserma to maintainers
Date: Sun, 05 Jul 2026 08:14:30 +0000
Message-ID: <535517.c4885353666@nixpkgs.nixlore.dev>
In-Reply-To: <535517@nixpkgs.nixlore.dev>
References: <535517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535517#issuecomment-4885353666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't be critical to maintain this on the stable branch - you'd get notifications for any PR that targets `master`, and nowadays we don't allow PRs to target the stable branches when the commits haven't directly reached `master` branch first.
