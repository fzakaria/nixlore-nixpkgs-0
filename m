From: "ptrca" <ptrca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ida-free on OpenSUSE 15.5
Date: Mon, 28 Jul 2025 12:03:26 +0000
Message-ID: <428958.c3126912640@nixpkgs.nixlore.dev>
In-Reply-To: <428958@nixpkgs.nixlore.dev>
References: <428958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428958#issuecomment-3126912640
X-GitHub-Login: ptrca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are too many stdenv packages (for example the gcc15Stdenv), however all of them don't have any maintainers. Could you give me some hints?
