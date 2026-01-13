From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.3.1 -> 11.3.2
Date: Tue, 13 Jan 2026 21:26:47 +0000
Message-ID: <479788.c3746646710@nixpkgs.nixlore.dev>
In-Reply-To: <479788@nixpkgs.nixlore.dev>
References: <479788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479788#issuecomment-3746646710
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks good, but the package itself looks like it is broken. The tests failed, and, after building it myself, the install page returns a 500 error. I'll need to take a look at that first.
