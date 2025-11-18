From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jocalsend
Date: Tue, 18 Nov 2025 20:01:05 +0000
Message-ID: <462862.c3549359927@nixpkgs.nixlore.dev>
In-Reply-To: <462862@nixpkgs.nixlore.dev>
References: <462862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462862#issuecomment-3549359927
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#447321 does not fix this as the problem is not present in unstable.
let expressions in this positions, the pattern used in the code are not working with the Rust version in 25.05
