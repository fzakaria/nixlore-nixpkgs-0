From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 12:55:47 +0000
Message-ID: <476644.rc2659645904@nixpkgs.nixlore.dev>
In-Reply-To: <476644.rc2659634633@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.rc2659634633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659645904
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/accept-date-range-error-message-from-py3.14.patch b/pkgs/development/python-modules/fava/accept-date-range-error-message-from-py3.14.patch

Oh wait, we can directly use:
- https://github.com/beancount/fava/commit/91fba48fe22f5061b03b2f4d0f7ea3624d0f3a1b
