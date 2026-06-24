From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix internal PDF viewer on Electron 40
Date: Wed, 24 Jun 2026 10:15:43 +0000
Message-ID: <525772.c4788191350@nixpkgs.nixlore.dev>
In-Reply-To: <525772@nixpkgs.nixlore.dev>
References: <525772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525772#issuecomment-4788191350
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Backporting this small fix release to the almost-EOL 25.11 creates more work than it helps, imho. Removing [8.has: failed backport](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A%228.has%3A%20failed%20backport%22)
