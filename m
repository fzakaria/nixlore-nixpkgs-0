From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: move static libraries to the static output
Date: Sat, 21 Nov 2026 00:45:56 +0000
Message-ID: <591069.c7054443792@nixpkgs.nixlore.dev>
In-Reply-To: <591069@nixpkgs.nixlore.dev>
References: <591069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591069#issuecomment-7054443792
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is usually solved with a `static` output rather than putting them in the dev output.
