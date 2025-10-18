From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sat, 18 Oct 2025 13:13:11 +0000
Message-ID: <449760.c3418422269@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3418422269
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not making `thunderbird-latest-bin = thunderbird-latest-bin-unwrapped` and `thunderbird-esr-bin = thunderbird-esr-bin-unwrapped` in `all-packages.nix` for Darwin?
