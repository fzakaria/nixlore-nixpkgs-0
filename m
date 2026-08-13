From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.20.4 -> 4.22.0
Date: Thu, 13 Aug 2026 15:28:20 +0000
Message-ID: <471250.c5282452747@nixpkgs.nixlore.dev>
In-Reply-To: <471250@nixpkgs.nixlore.dev>
References: <471250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471250#issuecomment-5282452747
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running the 4.22 RCs for a bit, but I have a horrible impure hack I use to test the xenstored which overrides what the module does here, so I do need someone to double-check if Xen uses the correct oxenstored on a clean-ish test environment.
