From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Fri, 03 Jul 2026 23:41:57 +0000
Message-ID: <514892.c4879878083@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892#issuecomment-4879878083
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do build almost everything non-static as PIE by default already.
