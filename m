From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: draupnir
Date: Sat, 11 Jul 2026 12:53:21 +0000
Message-ID: <540414.c4946043615@nixpkgs.nixlore.dev>
In-Reply-To: <540414@nixpkgs.nixlore.dev>
References: <540414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540414#issuecomment-4946043615
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this is the culprit: https://github.com/the-draupnir-project/Draupnir/commit/4e63164046153c656050c6d0a325c79f1492153a (which is not included in 3.1.0)
