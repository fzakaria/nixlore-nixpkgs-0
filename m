From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Thu, 07 Aug 2025 20:09:36 +0000
Message-ID: <431820.c3165567566@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3165567566
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but doesn't windows just use $PATH to find DLL files? If so, then surely just updating the PATH variable before running the executable solve this? This has probably been discussed before, but it's also my first thought.
