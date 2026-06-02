From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] Firefox: 151.0.2 -> 151.0.3
Date: Tue, 02 Jun 2026 22:26:32 +0000
Message-ID: <527202.c4607491032@nixpkgs.nixlore.dev>
In-Reply-To: <527202@nixpkgs.nixlore.dev>
References: <527202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527202#issuecomment-4607491032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested x86_64-linux and aarch64-darwin, the aarch64-linux builds was aborted by a builder reboot way after profiling during the second build, which gives me high confidence it works.
