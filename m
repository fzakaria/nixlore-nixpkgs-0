From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {alt-tab-macos,ethernet-connection-status,rectangle,stats,swipeaerospace,vzvm}: ensure the builds respect deployment target
Date: Sun, 29 Nov 2026 16:20:07 +0000
Message-ID: <594445.c7258812153@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445#issuecomment-7258812153
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, wording was confusing, building those packages from the PR on both versions of macOS resulted in byte-identical binaries, not comparing before and after the PR. The PR fixes launching for all the packages listed
