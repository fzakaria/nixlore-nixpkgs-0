From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] incus-lts: mark knownVulnerabilities
Date: Tue, 02 Jun 2026 17:37:31 +0000
Message-ID: <527134.c4605279181@nixpkgs.nixlore.dev>
In-Reply-To: <527134@nixpkgs.nixlore.dev>
References: <527134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527134#issuecomment-4605279181
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it appears to just be the tests (and only the VM tests at that). Fixed in https://github.com/NixOS/nixpkgs/pull/527223 but won't backport to 25.11
