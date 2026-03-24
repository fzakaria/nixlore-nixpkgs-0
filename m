From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Tue, 24 Mar 2026 20:21:11 +0000
Message-ID: <498992.c4121116118@nixpkgs.nixlore.dev>
In-Reply-To: <498992@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#issuecomment-4121116118
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could disable the tests with a note, if that fixes the build, else please mark it as broken and add a note as well.

Marked package as broken for `aarch64-darwin` system. Made #502578. Will unmark broken when that is resolved.
