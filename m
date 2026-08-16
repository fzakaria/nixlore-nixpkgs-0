From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add baseline (x86-64-v2) variant for pre-Haswell CPUs
Date: Sun, 16 Aug 2026 18:26:59 +0000
Message-ID: <553390.c5308995717@nixpkgs.nixlore.dev>
In-Reply-To: <553390@nixpkgs.nixlore.dev>
References: <553390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553390#issuecomment-5308995717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all those packages must be kept in sync somehow, so we probably would need to add a opencode-bin package which is also not great. I am very inclined to just close this one and merge #547108 as that fixes the general problem.
