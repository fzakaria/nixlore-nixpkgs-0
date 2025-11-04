From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] librewolf-unwrapped: 144.0 -> 144.0.2
Date: Tue, 04 Nov 2025 23:07:51 +0000
Message-ID: <458588.c3488323321@nixpkgs.nixlore.dev>
In-Reply-To: <458588@nixpkgs.nixlore.dev>
References: <458588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458588#issuecomment-3488323321
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LW backports had always played weird with hardware encoding for me, that'd be broken due to mismatched drivers with my host system. Other than that, the backport should also *run* just fine.
