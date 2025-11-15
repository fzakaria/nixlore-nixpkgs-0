From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_net: 0.19.7 -> 0.20.2
Date: Sat, 15 Nov 2025 00:29:25 +0000
Message-ID: <461244.c3535162017@nixpkgs.nixlore.dev>
In-Reply-To: <461244@nixpkgs.nixlore.dev>
References: <461244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461244#issuecomment-3535162017
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Which version of `clang` are you using? I'm unable to get that warning with `clang version 19.1.7`

**Edit**: Nevermind, I managed to reproduce with clang 21.1.2.

**Edit**: Fixed on https://github.com/supabase/pg_net/releases/tag/v0.20.2
