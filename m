From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 25 Jul 2026 10:44:27 +0000
Message-ID: <480768.c5078195096@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#issuecomment-5078195096
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the Python output related stuff from this PR, as that was fixed in a better way in #536903.

I also changed the tests to use containers instead of VMs.
