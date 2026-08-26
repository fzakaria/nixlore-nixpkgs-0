From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_wmbus: 1.1.0 -> d2be82c
Date: Wed, 26 Aug 2026 21:46:49 +0000
Message-ID: <556731.c5431501180@nixpkgs.nixlore.dev>
In-Reply-To: <556731@nixpkgs.nixlore.dev>
References: <556731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556731#issuecomment-5431501180
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq I read that the only way would be to disable Updates for `rtl_wmbus` at all (by adding `# nixpkgs-update: no auto update`). Only ignoring a certain version is probably not supported. For now I'll keep this PR open to avoid merge
