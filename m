From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf 144.0.2-1: building locally
Date: Tue, 25 Nov 2025 22:43:57 +0000
Message-ID: <465052.c3577901197@nixpkgs.nixlore.dev>
In-Reply-To: <465052@nixpkgs.nixlore.dev>
References: <465052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465052#issuecomment-3577901197
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest using `librewolf-bin` instead, as it [actually has the librewolf patches applied correctly.](https://github.com/NixOS/nixpkgs/issues/344417#issuecomment-2707974947) (And rebuilds wouldn't be a concern, naturally.)
