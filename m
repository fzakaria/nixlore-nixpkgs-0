From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Fri, 09 Oct 2026 18:50:47 +0000
Message-ID: <572207.c6087210636@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207#issuecomment-6087210636
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @doronbehar

In https://github.com/NixOS/nixpkgs/pull/570265 you updated the pnpmDeps hash of bash-language-server to one that is not reproducible across platforms. I regenerated it here.
