From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Various peakrdl cleanups
Date: Mon, 06 Jul 2026 00:49:28 +0000
Message-ID: <538786.c4888235549@nixpkgs.nixlore.dev>
In-Reply-To: <538786@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786#issuecomment-4888235549
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to package peakrdl which depends on peakrdl-cli: https://github.com/SystemRDL/PeakRDL/blob/9b6e39a7a8f9b98cd5aad2684ca22df257db0cf3/peakrdl/pyproject.toml#L10

I have not seen anything depend on it, and there doesn't appear to be any functionality other than printing out the version of the tool.
