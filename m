From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Sun, 04 Oct 2026 00:16:34 +0000
Message-ID: <554025.c5974914832@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#issuecomment-5974914832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't have time to finish this up. The cython bump at the last minute was not smart. There's breakages like dm-tree wanting to download abseil-cpp from github, a failing test at hass-nabucasa.
