From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 01:35:05 +0000
Message-ID: <429715.c3138294029@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#issuecomment-3138294029
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you wanting the UI portion to be a separate package? 

I was not quite sure since there are multiple ways to install this library and the UI could be used standalone in that case.
It will definitely have to be a separate derivation which I could add to the scope of this PR here since it both is the same repo. Guess I'll do that aswell then now
