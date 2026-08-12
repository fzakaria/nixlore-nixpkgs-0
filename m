From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: recordbox
Date: Wed, 12 Aug 2026 16:49:58 +0000
Message-ID: <540999.c5269771629@nixpkgs.nixlore.dev>
In-Reply-To: <540999@nixpkgs.nixlore.dev>
References: <540999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540999#issuecomment-5269771629
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this should work on nixpkgs 26.05 since it has the right older rustc version.
Can't be fixed until the maintainer updates their project to support the newer compiler.
