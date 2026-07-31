From: "sshine" <sshine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: 1.51.0 -> 1.53.0
Date: Fri, 31 Jul 2026 20:55:06 +0000
Message-ID: <547440.r4832133410@nixpkgs.nixlore.dev>
In-Reply-To: <547440@nixpkgs.nixlore.dev>
References: <547440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547440#pullrequestreview-4832133410
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great! Two questions:
- [v1.54.0 just released 20 hours ago](https://github.com/jdx/hk/releases/tag/v1.54.0), why not bump to that?
- #546621 was supposed to activate r-ryantm; am I just being impatient? [nixpkgs-update-logs for hk](https://nixpkgs-update-logs.nix-community.org/hk/) don't mention any failure yet.

We can merge to v1.53.0 and use v1.54.0 to test the auto-updater.

Reviewed-by: sshine <sshine@users.noreply.github.com>
