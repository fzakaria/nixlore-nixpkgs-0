From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atuin (aarch64-linux)
Date: Sun, 25 Oct 2026 11:46:12 +0000
Message-ID: <578686.c6397226774@nixpkgs.nixlore.dev>
In-Reply-To: <578686@nixpkgs.nixlore.dev>
References: <578686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578686#issuecomment-6397226774
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just disable all the timing-based tests, as their failures seem to be non-deterministic. thoughts? @SuperSandro2000
