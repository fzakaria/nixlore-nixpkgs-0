From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5-qt6-5.1.10
Date: Wed, 22 Oct 2025 06:55:27 +0000
Message-ID: <454439.c3430742371@nixpkgs.nixlore.dev>
In-Reply-To: <454439@nixpkgs.nixlore.dev>
References: <454439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454439#issuecomment-3430742371
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://doc-snapshots.qt.io/qt6-6.10/whatsnew610.html#build-system-changes

> Usage of a private Qt module Foo now requires a call to find_package(Qt6 COMPONENTS FooPrivate) to make the Qt6::FooPrivate target available.
