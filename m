From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 16:02:36 +0000
Message-ID: <475225.c3699798481@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699798481
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could also be reproduced with `nix-build -A certificate-ripper.src.fetchedMavenDeps --check`
