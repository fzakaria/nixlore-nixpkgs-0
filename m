From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-26.05] filebrowser: 2.63.3 -> 2.63.14 [CVE]
Date: Thu, 18 Jun 2026 18:51:08 +0000
Message-ID: <531322.c4745153747@nixpkgs.nixlore.dev>
In-Reply-To: <531322@nixpkgs.nixlore.dev>
References: <531322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531322#issuecomment-4745153747
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you cherry-pick the individual commit https://github.com/NixOS/nixpkgs/commit/98eb541c26953fcfec2a18bcaba2fd0d549b3e5a into the PR?

That will lower the amount of differences spotted by the bot and ensure the traceability. Thanks!
