From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: cleanup package
Date: Wed, 06 Aug 2025 05:26:22 +0000
Message-ID: <431223.c3157451732@nixpkgs.nixlore.dev>
In-Reply-To: <431223@nixpkgs.nixlore.dev>
References: <431223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431223#issuecomment-3157451732
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 'm conflicted about asking for this to be moved to by-name

nah, should be fine, as it's a singular mkDerivation call now
