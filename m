From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Thu, 19 Mar 2026 06:38:48 +0000
Message-ID: <470416.c4088138010@nixpkgs.nixlore.dev>
In-Reply-To: <470416@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#issuecomment-4088138010
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 they must support kvm see my above comment on how to enable it, the tests worked on aarch64 Linux https://github.com/NixOS/nixpkgs/pull/470416#issuecomment-4081836015

I'm not sure why it's working if it's not supported. And why it's not discovered by nix if it is supported.
