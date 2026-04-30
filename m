From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Thu, 30 Apr 2026 00:19:53 +0000
Message-ID: <511900.c4348520813@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4348520813
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it is helpful for anyone: On my `x86_64-linux` machine (Intel Core Ultra 5 125H, 32 GB memory, `--cores 10`), with Nixpkgs `1c3fe55ad329`, I am building `4sj3ibfxnfzj3m4g1ljwiyg76h9dpd4b-rusty-v8-147.2.1` perfectly fine in 41m47s, but am facing memory issues building `qxg1wcwgg8s8hj4xizwp4bklnvx10wdn-deno-2.7.13`.
