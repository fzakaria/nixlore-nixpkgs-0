From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lichess-bot: 2025.12.23.1 -> 1.1.3
Date: Fri, 02 Jan 2026 17:16:06 +0000
Message-ID: <476085.c3705838751@nixpkgs.nixlore.dev>
In-Reply-To: <476085@nixpkgs.nixlore.dev>
References: <476085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476085#issuecomment-3705838751
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags in the lichess-bot git repo point to very old versions (8 years ago).

The newer versions are on a bit of a rolling release with a bot that makes commit messages that increments the version after every commit or pull request. Will close this, and will see if I can fiddle with passthru.updateScript the next time I push an update.
