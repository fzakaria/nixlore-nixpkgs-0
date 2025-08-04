From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nukeReferences,removeReferencesTo}: simplify and fix quoting
Date: Mon, 04 Aug 2025 17:26:40 +0000
Message-ID: <430768.c3151746348@nixpkgs.nixlore.dev>
In-Reply-To: <430768@nixpkgs.nixlore.dev>
References: <430768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430768#issuecomment-3151746348
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! I think Boost would have already been fixed by https://github.com/NixOS/nixpkgs/pull/429880, but I see no reason this shouldn’t work for filenames with spaces now :)
