From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 21:52:50 +0000
Message-ID: <484447.c3899706677@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#issuecomment-3899706677
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also added `writableTmpDirAsHomeHook` per your suggestion.

> Does this solve any test fail ? If not just remove it.

No, it didn't fix any test failures. Removed it.
