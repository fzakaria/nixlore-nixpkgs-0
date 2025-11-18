From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Tue, 18 Nov 2025 15:26:47 +0000
Message-ID: <461348.c3548176400@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3548176400
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we simply include terminfo of terminal emulators in `out`

nah, Leiser brought a good point why terminfo deserves to be separate
