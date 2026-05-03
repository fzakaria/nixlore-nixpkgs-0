From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sun, 03 May 2026 02:49:01 +0000
Message-ID: <515713.c4365245791@nixpkgs.nixlore.dev>
In-Reply-To: <515713@nixpkgs.nixlore.dev>
References: <515713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515713#issuecomment-4365245791
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering this is a desktop app, it seems worth it to add a desktop item using the `makeDesktopItem` function (reference: https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/trivial-build-helpers.chapter.md#makedesktopitem-trivial-builder-makedesktopitem).
