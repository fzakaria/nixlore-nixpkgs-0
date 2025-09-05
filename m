From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Fri, 05 Sep 2025 04:52:43 +0000
Message-ID: <439299.c3257060171@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3257060171
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's coming from this? https://github.com/ymatsiuk/awsvpnclient/blob/main/openvpn.nix#L5

i thought it was that too, but it builds just fine even when overriding the nixpkgs input. it could still be that though.
