From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mattermostLatest: 10.11.2 -> 10.12.0
Date: Sun, 21 Sep 2025 09:02:02 +0000
Message-ID: <441656.c3315829264@nixpkgs.nixlore.dev>
In-Reply-To: <441656@nixpkgs.nixlore.dev>
References: <441656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441656#issuecomment-3315829264
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that in a previous version too; it's what happens if you try to run the webapp. The service overrides the config location so it doesn't complain, and mmctl works fine.
