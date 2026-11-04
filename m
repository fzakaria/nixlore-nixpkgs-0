From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix closing to the tray
Date: Wed, 04 Nov 2026 16:27:22 +0000
Message-ID: <583181.c6635986433@nixpkgs.nixlore.dev>
In-Reply-To: <583181@nixpkgs.nixlore.dev>
References: <583181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583181#issuecomment-6635986433
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO this is not worth us patching. It is not a critical fix, is an upstream issue (not one with our packaging), upstream doesn’t consider it important enough for a minor release, and it should be in release in <2 weeks anyway.
>
> Further, this is only backporting one part of a commit, and the wider implications of that are not clear (even if tests pass).

Makes sense. Closing this then. Thanks for taking the time to review!
