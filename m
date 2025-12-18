From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] karakeep: 0.27.0 -> 0.29.1 and add (gnu)tar for CLI command
Date: Thu, 18 Dec 2025 10:07:47 +0000
Message-ID: <470153.c3669486259@nixpkgs.nixlore.dev>
In-Reply-To: <470153@nixpkgs.nixlore.dev>
References: <470153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470153#issuecomment-3669486259
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this now. I also want to change tag from cli/v0.27.1 to v0.29.3. cli/v0.27.1 is after v0.29.3, but I would like to use the official release. This would also make it clearer which vulnerabilities have been patched. I'll open a new PR against master.

See https://github.com/karakeep-app/karakeep/compare/v0.29.3...cli/v0.29.1 .
