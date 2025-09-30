From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 08:11:06 +0000
Message-ID: <447375.c3350558495@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#issuecomment-3350558495
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant to revisit freecad in detail, potentially adding a wrapper package that allows easily adding more python modules without eating a full rebuild. Until i find time for that, dropping `py-slvs` from freecad might be a decent enough stopgap solution. But that is a different PR and discussion to be had.
