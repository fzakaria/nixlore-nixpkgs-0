From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Thu, 06 Nov 2025 09:03:08 +0000
Message-ID: <456842.c3495996731@nixpkgs.nixlore.dev>
In-Reply-To: <456842@nixpkgs.nixlore.dev>
References: <456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456842#issuecomment-3495996731
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 06kellyjac I tried the workaround above, but it's failing with the same error for me, which indicates that the toolchain version is not the problem here.

@britter I've tested this with cosign and it builds successfully. Maybe you aren't applying the overlay correctly?
