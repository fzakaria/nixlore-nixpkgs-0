From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.12.4 -> 1.13.0
Date: Wed, 20 Aug 2025 15:37:00 +0000
Message-ID: <434398.c3206917220@nixpkgs.nixlore.dev>
In-Reply-To: <434398@nixpkgs.nixlore.dev>
References: <434398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434398#issuecomment-3206917220
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That gradio package looks like it requires a _bunch_ of RAM to complete its checkPhase...

@josh could you also include the logs for the aarch64-darwin build failures? Don't have access to a darwin machine myself right now.
