From: "caveman210" <caveman210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.ifcopenshell
Date: Sun, 13 Sep 2026 10:09:09 +0000
Message-ID: <562782.c5652624384@nixpkgs.nixlore.dev>
In-Reply-To: <562782@nixpkgs.nixlore.dev>
References: <562782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562782#issuecomment-5652624384
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's some sort of error with the `boostlibs` patching?
https://github.com/NixOS/nixpkgs/pull/560714

Seems like https://github.com/NixOS/nixpkgs/pull/560469 could also be of some slight reference, though I could be very very wrong 
(I'm just starting out, sorry if I'm wrong)
