From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Sun, 26 Oct 2025 01:13:46 +0000
Message-ID: <455432.c3447914351@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-3447914351
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn’t be too hard to get the Chromium source package to build on Darwin – we build Qt WebEngine, which is a Chromium. It would just require someone to put in the work (and more critically to step up to keep it maintained, since I doubt Chromium maintainers would be willing to hold back updates for Darwin issues).
