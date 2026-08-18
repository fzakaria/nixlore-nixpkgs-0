From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fix broken audio/video properties
Date: Tue, 18 Aug 2026 17:09:08 +0000
Message-ID: <553883.c5331543486@nixpkgs.nixlore.dev>
In-Reply-To: <553883@nixpkgs.nixlore.dev>
References: <553883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553883#issuecomment-5331543486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is intentional. We do not want nautilus itself to depend on bad and ugly.

I really need to resurrect https://github.com/NixOS/nixpkgs/pull/319535.
