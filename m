From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sat, 17 Jan 2026 07:30:20 +0000
Message-ID: <478650.c3762848198@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3762848198
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I added an auto update script and used it on the package using `nix-shell maintainers/scripts/update.nix --argstr package musescore-evolution` to test. Seems to have worked. I haven't tried building it yet but the updates seem to look good. Let me know if there are any more changes to make! Thank you for your help so far.
