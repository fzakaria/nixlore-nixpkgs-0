From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser aarch64 linux
Date: Wed, 29 Apr 2026 17:58:25 +0000
Message-ID: <491286.c4346226507@nixpkgs.nixlore.dev>
In-Reply-To: <491286@nixpkgs.nixlore.dev>
References: <491286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491286#issuecomment-4346226507
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 The code is not working anymore for 
"https://nightlies.tbb.torproject.org/nightly-builds/tor-browser-builds/tbb-nightly.2026.04.23/nightly-linux-aarch64/tor-browser-linux-aarch64-tbb-nightly.2026.04.23.tar.xz" 
and
 "https://dist.torproject.org/torbrowser/16.0a5/tor-browser-linux-aarch64-16.0a5.tar.xz" 
with error:
```
substitute(): ERROR: file 'TorBrowser/Data/Tor/torrc-defaults' does not exist
```
