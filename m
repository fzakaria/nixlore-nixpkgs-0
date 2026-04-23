From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] llvmPackages_22: init at 22.1.2
Date: Thu, 23 Apr 2026 19:49:05 +0000
Message-ID: <510867.c4307423341@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867#issuecomment-4307423341
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can enable that on 25.11, nor that we should. I was wondering the same thing with #509235 which is reverting a change that ended up breaking a lot of the Flutter ecosystem. Is it actually safe to ignore nixpkgs-vet in certain cases?
