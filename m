From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdbus-cpp: 2.0.0 -> 2.1.0, fix cmake flags
Date: Tue, 30 Sep 2025 18:27:12 +0000
Message-ID: <447542.r3286221549@nixpkgs.nixlore.dev>
In-Reply-To: <447542@nixpkgs.nixlore.dev>
References: <447542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447542#pullrequestreview-3286221549
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo the commits should be more atomic:
- `maintainers: add etwas`
- `sdbus-cpp{,_2}: add etwas to maintainers`
- `sdbus-cpp{,_2}: fix cmake flags`
- `sdbus-cpp_2: 2.0.0 -> 2.1.0`

Diff itself looks reasonable now.
