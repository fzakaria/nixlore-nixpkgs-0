From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djbdns: fix build with gcc15
Date: Sun, 11 Jan 2026 15:06:13 +0000
Message-ID: <478924.c3734741863@nixpkgs.nixlore.dev>
In-Reply-To: <478924@nixpkgs.nixlore.dev>
References: <478924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478924#issuecomment-3734741863
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks ok, but it seems the build is failing on CI due to failing to build dependencies. Running nixpkgs-review now...
