From: "Pulsar33550336" <Pulsar33550336@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo
Date: Mon, 10 Aug 2026 02:02:42 +0000
Message-ID: <536508.c5235098894@nixpkgs.nixlore.dev>
In-Reply-To: <536508@nixpkgs.nixlore.dev>
References: <536508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536508#issuecomment-5235098894
X-GitHub-Login: Pulsar33550336
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to run `pkexec`.

On my NixOS machine, it says `pkexec must be setuid root` then exit with code 127.
