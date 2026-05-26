From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Tue, 26 May 2026 10:38:28 +0000
Message-ID: <492142.c4543509641@nixpkgs.nixlore.dev>
In-Reply-To: <492142@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#issuecomment-4543509641
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to move forward on this so it's off my PR list (and because we're getting really close to eliminating these free-ranging env variables overall), but I don't have much bandwidth at the moment to deal with any potential fallout if there are any unexpected issues, so I'd prefer if someone who actually uses Coq/Rocq could weigh in before I push a merge button.
