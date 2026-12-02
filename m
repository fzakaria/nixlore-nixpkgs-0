From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/problems: reuse existing higher scope lib lookups
Date: Wed, 02 Dec 2026 18:39:03 +0000
Message-ID: <596665.c7354937666@nixpkgs.nixlore.dev>
In-Reply-To: <596665@nixpkgs.nixlore.dev>
References: <596665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596665#issuecomment-7354937666
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stats barely change here, because I believe these are in the set of functions that are only called once. Still a readability improvement, though.
