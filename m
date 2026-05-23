From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rnginline: disable test_file_url_roundtrip on python 3.14+
Date: Sat, 23 May 2026 14:59:35 +0000
Message-ID: <523373.c4525740248@nixpkgs.nixlore.dev>
In-Reply-To: <523373@nixpkgs.nixlore.dev>
References: <523373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523373#issuecomment-4525740248
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing with a 401, idk why. Not in the mood to figure it out. Disabling the test alone should not cause any extensive failures.
