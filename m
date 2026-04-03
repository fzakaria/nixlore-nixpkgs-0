From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: `vscodium.vscodeVersion` should be set to 1.112.0, not 1.112.01907
Date: Fri, 03 Apr 2026 05:32:48 +0000
Message-ID: <505096.c4181970851@nixpkgs.nixlore.dev>
In-Reply-To: <505096@nixpkgs.nixlore.dev>
References: <505096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505096#issuecomment-4181970851
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it easy to make `update-vscodium.sh` read the appropriate version from [`vscodium/upstream/stable.json`](https://raw.githubusercontent.com/VSCodium/vscodium/refs/tags/1.112.01907/upstream/stable.json)?
