From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nixpkgs-updaters-library: 3.0.0 -> 3.1.1
Date: Sat, 24 Jan 2026 21:52:07 +0000
Message-ID: <483456.c3795604517@nixpkgs.nixlore.dev>
In-Reply-To: <483456@nixpkgs.nixlore.dev>
References: <483456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483456#issuecomment-3795604517
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Then let's disable it on python>=3.14.

The `inject` library has already fixed its tests, and it will be available in the next release. I don't really see a reason to disable it right now, just to put it back soon enough. I am also pretty sure I will forget to remove that line for a while
