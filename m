From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 138.0.7204.100 -> 138.0.7204.157
Date: Tue, 22 Jul 2025 21:32:46 +0000
Message-ID: <427401.c3104894718@nixpkgs.nixlore.dev>
In-Reply-To: <427401@nixpkgs.nixlore.dev>
References: <427401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427401#issuecomment-3104894718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We aim to ship security releases in less than a week and google-chrome regularly skirts that timeframe. I wonder why that is the case for a binary release.

https://chromereleases.googleblog.com/2025/07/stable-channel-update-for-desktop_15.html

It is also a best practice to reference the release notes and CVEs in the commit message. What's being done here seems like the bare minimum.
