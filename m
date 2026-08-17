From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 17 Aug 2026 11:30:40 +0000
Message-ID: <553430.c5315455765@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5315455765
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s0me1newithhand7s if that's the use-case, then K900's answer looks completely right. One thing is trying to use Nixpkgs' packages in another Linux distro. That's part of Nixpkgs' own portfolio of features. But any project adding a layer over NixOS is historically not supported. Another distro user wouldn't have the issues this attempts to fix.
