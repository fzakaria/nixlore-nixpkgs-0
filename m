From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Fri, 26 Jun 2026 07:27:46 +0000
Message-ID: <516038.c4807301169@nixpkgs.nixlore.dev>
In-Reply-To: <516038@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#issuecomment-4807301169
X-GitHub-Login: ConcurAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI seems stuck for the same reason as <https://discourse.nixos.org/t/prs-stuck-in-passthru-tests-for-darwin/59257>

It has been waiting on darwin tests for over a month now, even though darwin isn't supported by the package. I'm not sure what to do to move this forward and get it merged
