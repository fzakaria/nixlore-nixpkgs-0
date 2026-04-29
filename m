From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Wed, 29 Apr 2026 09:33:45 +0000
Message-ID: <482922.c4342453760@nixpkgs.nixlore.dev>
In-Reply-To: <482922@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#issuecomment-4342453760
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the thorough review, and sorry for the large diff. I’ve addressed most of the issues. 
For the test part, covering outbound properly would require Komodo Core and make this PR more complex, so I simplified it for now and kept only some basic coverage.
