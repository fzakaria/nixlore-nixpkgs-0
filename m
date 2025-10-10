From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Fri, 10 Oct 2025 18:02:38 +0000
Message-ID: <443059.c3391577194@nixpkgs.nixlore.dev>
In-Reply-To: <443059@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#issuecomment-3391577194
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, it's not
1. Ofborg's Darwin machines are always busy, it's a rare luck to see those jobs start before merge (and many folks use Nixpkgs-review-gha to build on demand, which uses less busy Github's resources). Also KDE is unavailable on Mac, so it doesn't matter anyway.
2. `1 workflow awaiting approval` is just another marker of first-timers (i don't remember if it's shown only for non-maintainers (as in `lib.maintainers`) or for non-contributors too)

there's nothing blocking here
