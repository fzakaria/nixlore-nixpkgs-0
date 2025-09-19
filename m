From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev rules for tuxedo drivers
Date: Fri, 19 Sep 2025 02:59:03 +0000
Message-ID: <444087.c3310342871@nixpkgs.nixlore.dev>
In-Reply-To: <444087@nixpkgs.nixlore.dev>
References: <444087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444087#issuecomment-3310342871
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uses `substituteInPlace` now instead of `sed`, otherwise unchanged.
I think this is ready
