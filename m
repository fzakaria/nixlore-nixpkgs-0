From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_top: 4.1.1 -> 4.1.3
Date: Sun, 21 Sep 2025 20:59:21 +0000
Message-ID: <444501.c3316258832@nixpkgs.nixlore.dev>
In-Reply-To: <444501@nixpkgs.nixlore.dev>
References: <444501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444501#issuecomment-3316258832
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao It still does: see https://gitlab.com/pg_top/pg_top/-/blob/main/CMakeLists.txt#L255 and the below output:

Interesting, they dropped it from the containerfile: https://gitlab.com/pg_top/pg_top/-/compare/v4.1.1...v4.1.3
