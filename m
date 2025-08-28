From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: upgrade from qt5 to qt6
Date: Thu, 28 Aug 2025 22:31:23 +0000
Message-ID: <438042.r3166742509@nixpkgs.nixlore.dev>
In-Reply-To: <438042@nixpkgs.nixlore.dev>
References: <438042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438042#pullrequestreview-3166742509
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So game loading does seem to work here, but aiui qt is only used for the actual retroarch gui as posted by @thiagokokada , not actually the games themselves. So this shouldn't really have changed at all. Changes look trivial enough. Thank you for tackling this. I am not super familiar with retroarch, happy it was this straight-forward :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
