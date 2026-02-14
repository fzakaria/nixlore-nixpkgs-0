From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Sat, 14 Feb 2026 08:03:58 +0000
Message-ID: <486209.c3901364850@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209#issuecomment-3901364850
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GID 2000 is copied from the original Ubuntu configuration. I don't know if there is anything depending on the hard-coded GID.
