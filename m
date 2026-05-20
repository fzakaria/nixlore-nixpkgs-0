From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: 15.0.13 -> 15.0.14, mullvad-browser: 15.0.12 -> 15.0.14
Date: Wed, 20 May 2026 13:23:10 +0000
Message-ID: <521923.c4498830480@nixpkgs.nixlore.dev>
In-Reply-To: <521923@nixpkgs.nixlore.dev>
References: <521923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521923#issuecomment-4498830480
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is security critical I think it's best we don't wait for the tor-browser's maintainers' review. I've tested the basic functionality for both browsers in a review shell and everything seems to work. If there are regressions, we can fix them later.
