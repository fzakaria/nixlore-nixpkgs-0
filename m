From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: handlr-regex
Date: Thu, 01 Oct 2026 09:03:27 +0000
Message-ID: <568932.c5928232556@nixpkgs.nixlore.dev>
In-Reply-To: <568932@nixpkgs.nixlore.dev>
References: <568932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568932#issuecomment-5928232556
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with the original `handlr`, seems like the mime db changed. Should we just skip the test that is failing?
