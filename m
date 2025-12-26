From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: 0.2.0 -> 0.2.3
Date: Fri, 26 Dec 2025 15:59:48 +0000
Message-ID: <474323.c3693049272@nixpkgs.nixlore.dev>
In-Reply-To: <474323@nixpkgs.nixlore.dev>
References: <474323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474323#issuecomment-3693049272
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't merge. I forgot to bump crate version in `Cargo.toml`, so the test `angrr.tests.version` fails.
