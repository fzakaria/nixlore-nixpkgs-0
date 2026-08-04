From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.18.0 -> 11.20.0
Date: Tue, 04 Aug 2026 23:01:49 +0000
Message-ID: <548223.c5185555241@nixpkgs.nixlore.dev>
In-Reply-To: <548223@nixpkgs.nixlore.dev>
References: <548223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548223#issuecomment-5185555241
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this is not related to this PR, I noticed there is one test that has a mismatching hash:

It was broken after an SQLite update, fixed in https://github.com/NixOS/nixpkgs/pull/548491.
