From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2repro: init at 0-unstable-2026-09-27
Date: Fri, 02 Oct 2026 13:47:28 +0000
Message-ID: <523993.r5392552720@nixpkgs.nixlore.dev>
In-Reply-To: <523993@nixpkgs.nixlore.dev>
References: <523993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523993#pullrequestreview-5392552720
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM, builds okay on darwin and game plays correctly. I had some initial issues with file placement but it was my mistake, during gameplay I see some errors in logs but it is a know issue upstream for Quake II, so unrelated to package: https://github.com/Paril/q2repro/issues/116

Update script works as expected, tested it.

Reviewed-by: iedame <iedame@users.noreply.github.com>
