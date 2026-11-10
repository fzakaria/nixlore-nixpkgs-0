From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.7.2 -> 3.3.13
Date: Tue, 10 Nov 2026 09:26:30 +0000
Message-ID: <581890.c6763773817@nixpkgs.nixlore.dev>
In-Reply-To: <581890@nixpkgs.nixlore.dev>
References: <581890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581890#issuecomment-6763773817
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the version here is yet again outdated by one security release.

If we had merged this in time, we could simply open a diff for a minor version—which would also be easy to review—instead of continuing to carry along this massive upgrade PR containing numerous changes, all without any of those changes being noticeable to the users of the packages.
