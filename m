From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: fix build failure
Date: Sun, 24 May 2026 12:04:01 +0000
Message-ID: <523389.c4528545129@nixpkgs.nixlore.dev>
In-Reply-To: <523389@nixpkgs.nixlore.dev>
References: <523389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523389#issuecomment-4528545129
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quickwit.tests` still refers to deleted test. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/523603
