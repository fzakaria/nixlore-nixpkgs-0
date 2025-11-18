From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Tue, 18 Nov 2025 20:20:41 +0000
Message-ID: <461651.c3549442419@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3549442419
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well is that plan even realistic? This patch looks quite involved. Downgrading GHC to 9.10.2 is an option (though undesireable) or reverting the patch also, I guess.
