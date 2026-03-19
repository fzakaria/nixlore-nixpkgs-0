From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qutip: 5.2.2 -> 5.2.3
Date: Thu, 19 Mar 2026 15:21:46 +0000
Message-ID: <495590.c4090902433@nixpkgs.nixlore.dev>
In-Reply-To: <495590@nixpkgs.nixlore.dev>
References: <495590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495590#issuecomment-4090902433
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient can confirm all tests pass on 5.2.3 (now included in this pr), however, this now depends on scipy 1.17.1, which is currently in staging (#493287)
