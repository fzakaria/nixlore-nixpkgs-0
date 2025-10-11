From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:18:46 +0000
Message-ID: <451168.r3327672261@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#pullrequestreview-3327672261
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this! Very much in support of glue like this living inside the monorepo where it’s accessible to contribute to and can reuse our common CI machinery, and I’m excited to see it extended for [trusted maintainers](https://discourse.nixos.org/t/nixpkgs-core-team-update-2025-10-10/70730) once the details of that proposal are fleshed out and go through community review :)

I don’t know the implementation details of the current merge bot, so feel free to dismiss any of these comments that are unchanged from that.
