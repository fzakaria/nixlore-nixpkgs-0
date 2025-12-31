From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 07:36:28 +0000
Message-ID: <470517.c3701634976@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3701634976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the diff for qwen-code:

```
  File counts:
  - Darwin: 4853 files
  - Linux: 4855 files (2 extra)

  Extra files on Linux:
  1. _cacache/content-v2/sha512/1a/b3/... - packument JSON for string-width-cjs
  2. _cacache/index-v5/9b/53 - cache index entry for string-width-cjs

```
