From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: split out essential utilities as mesa-utils
Date: Mon, 18 May 2026 20:51:41 +0000
Message-ID: <519946.c4482074748@nixpkgs.nixlore.dev>
In-Reply-To: <519946@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946#issuecomment-4482074748
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we make sure the utils are still provided in mesa-demos.out (perhaps via symlinks)? Backwards compatibility is a more important consideration than “Arch does it this way”.
