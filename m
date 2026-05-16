From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SOGo before 5.12.7, when PostgreSQL is used, allows SQL injection.
Date: Sat, 16 May 2026 09:51:18 +0000
Message-ID: <520458.c4466510409@nixpkgs.nixlore.dev>
In-Reply-To: <520458@nixpkgs.nixlore.dev>
References: <520458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520458#issuecomment-4466510409
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has already been resolved via the update from 5.12.7 -> 5.12.8: https://github.com/NixOS/nixpkgs/pull/519616
We're just waiting for the backport to unstable and stable to happen. Not sure what to do about it.
