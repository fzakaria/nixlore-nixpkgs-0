From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.causal-conv1d: 1.5.2 -> 1.5.4, add rocm support
Date: Tue, 13 Jan 2026 18:18:55 +0000
Message-ID: <473094.c3745736591@nixpkgs.nixlore.dev>
In-Reply-To: <473094@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094#issuecomment-3745736591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can’t `assert` (in a way that fails in the default configuration) but `broken` is fine.
