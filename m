From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: trim some leaves from KF5
Date: Sat, 30 Aug 2025 16:16:04 +0000
Message-ID: <435812.c3239375417@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812#issuecomment-3239375417
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not using Qt-integration version of LibreOffice, but won't we have a bit of version overlap for every Qt upgrade, so it might be simpler to always have numbered versions and then alias to an unnumbered one?

(dropping Qt5 is probably fine though as Qt6 has been there for some time)
