From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Thu, 11 Dec 2025 16:36:57 +0000
Message-ID: <464651.c3642776910@nixpkgs.nixlore.dev>
In-Reply-To: <464651@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#issuecomment-3642776910
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval failures are all from `haskellPackages`, which this doesn't touch, and I don't have any failures on my local computer. I wonder if someone accidentally merged something bad?
