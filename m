From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drawio: The SUID sandbox helper binary was found ...
Date: Thu, 21 May 2026 08:56:25 +0000
Message-ID: <519693.c4506453820@nixpkgs.nixlore.dev>
In-Reply-To: <519693@nixpkgs.nixlore.dev>
References: <519693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519693#issuecomment-4506453820
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank both for the elaborated feedback!

It worked fine when on my former NixOS configuration, now on a Kubuntu with `nix profile` I had this error.

**However** I just tried it again with the exact same command (without --no-sandbox or any of the other suggestions) and had no issues this time, strange.. but therefore its solved.

Thanks anyway and thanks for maintaining nixpkgs
