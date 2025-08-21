From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] Backport of #413251
Date: Thu, 21 Aug 2025 14:50:05 +0000
Message-ID: <435588.c3210929310@nixpkgs.nixlore.dev>
In-Reply-To: <435588@nixpkgs.nixlore.dev>
References: <435588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435588#issuecomment-3210929310
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not correct, please read the backporting instructions. Specifically:

- which branch to target for the PR
- how to apply the commit from master to your fork (`git cherry-pick -x`)
- how to title the PR
