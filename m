From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moosefs: 4.58.2 -> 4.58.3
Date: Tue, 23 Dec 2025 13:17:57 +0000
Message-ID: <473270.c3686611546@nixpkgs.nixlore.dev>
In-Reply-To: <473270@nixpkgs.nixlore.dev>
References: <473270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473270#issuecomment-3686611546
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version is also broken on darwin (e.g., see https://hydra.nixos.org/build/314398950/nixlog/2/tail) for the same reason.

I do not have the means to fix darwin issues. I suggest fixing this issue in a separate PR.
