From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgvector buffer overflow via integer wraparound in IVFFlat index build on 32-bit systems
Date: Wed, 05 Aug 2026 01:04:57 +0000
Message-ID: <547547.c5186337834@nixpkgs.nixlore.dev>
In-Reply-To: <547547@nixpkgs.nixlore.dev>
References: <547547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547547#issuecomment-5186337834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed by https://github.com/NixOS/nixpkgs/pull/548044
