From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/amazon-image: build with systemd-repart
Date: Tue, 24 Nov 2026 11:29:52 +0000
Message-ID: <582325.c7130173258@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325#issuecomment-7130173258
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report pol. we’ll need to fix this today as this commit also made it into the 26.11 beta branch off.  I’ll have a look if we can fix forward or else I’ll revert both on stable and 26.11
