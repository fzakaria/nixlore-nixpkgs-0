From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: Sync config with upstream
Date: Sun, 19 Oct 2025 11:05:10 +0000
Message-ID: <453485.c3419577164@nixpkgs.nixlore.dev>
In-Reply-To: <453485@nixpkgs.nixlore.dev>
References: <453485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453485#issuecomment-3419577164
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that change I also removed `PREEMPTIRQ_DELAY_TEST = unset` which I accidentally left in the first commit.
