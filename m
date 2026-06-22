From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.22.0 -> 7.23.0
Date: Mon, 22 Jun 2026 10:37:53 +0000
Message-ID: <532169.r4543259553@nixpkgs.nixlore.dev>
In-Reply-To: <532169@nixpkgs.nixlore.dev>
References: <532169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532169#pullrequestreview-4543259553
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This version broke `warpgate` (and other TS consumers): https://github.com/OpenAPITools/openapi-generator/issues/23980 We will have to wait for a new release / fix landed for the regression.
