From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Wed, 09 Sep 2026 17:34:42 +0000
Message-ID: <535029.c5606106177@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5606106177
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sithlord48 FYI, this PR adds support for Darwin to Deskflow in Nixpkgs. Except `x86_64-darwin`, but seeing as Nixpkgs is/has dropping `x86_64-darwin`, it might be better to allow `x86_64-darwin` in the Deskflow repo?
