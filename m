From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Wed, 07 Jan 2026 11:30:39 +0000
Message-ID: <477422.c3718454659@nixpkgs.nixlore.dev>
In-Reply-To: <477422@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#issuecomment-3718454659
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like the tool was made to be run in 1.x before upgrading, they don't check if you're already in 2.x.
https://docs.n8n.io/migration-tool-v2/#instance-issues-tab
