From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidequest: 0.10.42 -> 1.4.1
Date: Sun, 18 Oct 2026 07:25:01 +0000
Message-ID: <572550.c6247112271@nixpkgs.nixlore.dev>
In-Reply-To: <572550@nixpkgs.nixlore.dev>
References: <572550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572550#issuecomment-6247112271
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does the knownVulnerabilities still apply?

unfortunately, yes: https://github.com/SideQuestVR/SideQuest/blob/v1.4.1/package.json#L148

`"electron": "29.3.1"`
