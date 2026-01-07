From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lla: fix build with gcc15
Date: Wed, 07 Jan 2026 04:57:43 +0000
Message-ID: <477232.c3717321041@nixpkgs.nixlore.dev>
In-Reply-To: <477232@nixpkgs.nixlore.dev>
References: <477232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477232#issuecomment-3717321041
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a way to stop lla from vendoring Oniguruma - I believe then this PR won't be necessary anymore

Superseded by #477630
