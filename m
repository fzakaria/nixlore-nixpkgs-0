From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmrconfig: {fix build by pinning gcc15stdenv, cleanup}
Date: Sat, 03 Oct 2026 15:34:16 +0000
Message-ID: <569548.c5970624781@nixpkgs.nixlore.dev>
In-Reply-To: <569548@nixpkgs.nixlore.dev>
References: <569548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569548#issuecomment-5970624781
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a compile flag like `-std=c++17` or `-std=gnu++17 perhaps work instead?
