From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Mon, 24 Aug 2026 15:24:35 +0000
Message-ID: <555078.c5397421331@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078#issuecomment-5397421331
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panchoh Apparently the reason for the change is:

"because 15 is in the official range for documentation, while 42 is supposed to be private: [github.com/scionproto/scion/wiki/ISD-and-AS-numbering](https://github.com/scionproto/scion/wiki/ISD-and-AS-numbering)"
