From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdb on darwin
Date: Tue, 31 Mar 2026 18:05:51 +0000
Message-ID: <483562.c4164452755@nixpkgs.nixlore.dev>
In-Reply-To: <483562@nixpkgs.nixlore.dev>
References: <483562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483562#issuecomment-4164452755
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think there might be a missing c-include somewhere for x86_64-darwin. But my question is how does it work on aarch64-darwin and where is it called from?
