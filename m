From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 07:22:58 +0000
Message-ID: <447375.c3350368817@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#issuecomment-3350368817
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update is required, but there is too much weird stuff going on here. So no, not in its current form.

Thanks for reviewing this. I intend to have your review/comment rather than asking for merge. That's why I put the arguable stdenv.mkDerivation switch in last commit. I also prefer buildPythonPackage but i have worry upstream's setup script less maintained.
