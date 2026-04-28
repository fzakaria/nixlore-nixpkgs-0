From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghdl: 5.1.1 -> 6.0.0, fix gcc build, various fixes
Date: Tue, 28 Apr 2026 15:23:53 +0000
Message-ID: <509436.c4336688501@nixpkgs.nixlore.dev>
In-Reply-To: <509436@nixpkgs.nixlore.dev>
References: <509436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509436#issuecomment-4336688501
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this is suitable to be merged now. the version bump is a major version bump, and I can't easily find the release notes to check whether there's any breaking changes.

Edit: https://ghdl.github.io/ghdl/index.html#id1 seems to indicate that the release only adds extra features, no breaking changes... could be suitable? It also fixes a build, for ZHF when it starts
