From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Thu, 06 Nov 2025 00:33:04 +0000
Message-ID: <458083.c3494261626@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3494261626
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's squash all the fixup commits and let CI work on this a little. I wish to also test the `mavenDepsHashes` in a few more days - to make sure they are stable.

I tested it with build --rebuild multiple times and it is stable on my x86_64-linux aarch64-darwin aarch64-linux machines
