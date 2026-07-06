From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: fix src hash
Date: Mon, 06 Jul 2026 00:24:07 +0000
Message-ID: <538805.c4888140117@nixpkgs.nixlore.dev>
In-Reply-To: <538805@nixpkgs.nixlore.dev>
References: <538805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538805#issuecomment-4888140117
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which for some reason had a different hash for the src fod.

Probably https://github.com/OpenNMT/CTranslate2/activity?ref=refs/tags/v4.8.1

Unfortunately GitHub already GC'ed https://github.com/OpenNMT/CTranslate2/commit/cb6facb84efc6b6b05bc6af538c3cf596e2062a8 :(
