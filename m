From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-03-07
Date: Fri, 13 Mar 2026 11:30:29 +0000
Message-ID: <497493.c4054444259@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493#issuecomment-4054444259
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be OK to cherry pick https://github.com/NixOS/nixpkgs/pull/481511 into current `staging-next`? The amount of rebuilds there is large but most of the rebuilds are Lua packages that build very quickly.
