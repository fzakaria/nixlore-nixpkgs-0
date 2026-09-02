From: "bradfitz" <bradfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: 0.3.0 -> 0.6.0
Date: Wed, 02 Sep 2026 23:20:48 +0000
Message-ID: <558650.c5517816741@nixpkgs.nixlore.dev>
In-Reply-To: <558650@nixpkgs.nixlore.dev>
References: <558650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558650#issuecomment-5517816741
X-GitHub-Login: bradfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I _just_ tagged 0.5.0 for some other reported bugs just moments before noticing that this hadn't gone in because of that test flake.

I'll work on deflaking the tests under load and tag 0.6.0 and then bump this PR.
