From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] matrix-tuwunel: 1.4.6 -> 1.4.7
Date: Sat, 06 Dec 2025 16:21:23 +0000
Message-ID: <468453.c3620652275@nixpkgs.nixlore.dev>
In-Reply-To: <468453@nixpkgs.nixlore.dev>
References: <468453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468453#issuecomment-3620652275
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matrix-construct/tuwunel/releases/tag/v1.4.7

This is a minor version bump with some enhancements, bugfixes, and no breaking changes, so I believe it is fine to backport.

I'm running this patch on top of 25.11 on my own server and it seems to work fine.

I'll wait for the tests to pass in hydra, then approve and merge.
