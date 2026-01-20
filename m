From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Tue, 20 Jan 2026 23:31:44 +0000
Message-ID: <446211.c3775435396@nixpkgs.nixlore.dev>
In-Reply-To: <446211@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#issuecomment-3775435396
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the Turing+ bootstrap to no longer require `buildFHSEnv`, so it works on both Linux and Darwin (I've tested on both)
