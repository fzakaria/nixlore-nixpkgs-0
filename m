From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: 1.11.5 -> 1.12.4
Date: Sun, 01 Mar 2026 16:06:35 +0000
Message-ID: <487401.c3980361805@nixpkgs.nixlore.dev>
In-Reply-To: <487401@nixpkgs.nixlore.dev>
References: <487401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487401#issuecomment-3980361805
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both approaches are reasonable and fine. We could introduce the CLI, even if it doesn't work in some cases. But since it seems we already identified the problem, we might as well fix it before introducing the feature.
