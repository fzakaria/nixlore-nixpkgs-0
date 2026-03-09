From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-tiler: add optional-dependencies
Date: Mon, 09 Mar 2026 11:27:37 +0000
Message-ID: <498189.c4023080801@nixpkgs.nixlore.dev>
In-Reply-To: <498189@nixpkgs.nixlore.dev>
References: <498189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498189#issuecomment-4023080801
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good! We'll have to remember adding the new `async` optional deps group for next release. Maybe we can add a comment somewhere for that?

We will see https://github.com/cogeotiff/rio-tiler/blob/main/tests/test_async.py fails otherwise, so no way to forget :)
