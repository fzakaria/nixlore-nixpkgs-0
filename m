From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickable: 8.6.0 -> 8.7.0
Date: Mon, 26 Jan 2026 09:44:09 +0000
Message-ID: <482861.r3705284808@nixpkgs.nixlore.dev>
In-Reply-To: <482861@nixpkgs.nixlore.dev>
References: <482861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482861#pullrequestreview-3705284808
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

aarch64-linux seems fine now :)

Good chance that we could provide a fake `docker` binary for the tests instead of pulling in the real one, but eh…

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
