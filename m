From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meta.problems: detect stringy licenses
Date: Wed, 24 Jun 2026 18:00:06 +0000
Message-ID: <535025.c4792222092@nixpkgs.nixlore.dev>
In-Reply-To: <535025@nixpkgs.nixlore.dev>
References: <535025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535025#issuecomment-4792222092
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Very large regression, as seen in https://github.com/NixOS/nixpkgs/actions/runs/28117593321?pr=535025.~~ I think introducing new automatic problems should be very much a last resort, and we should try to enforce these things in CI instead.
