From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/music-assistant: add ports for spotify_connect, improve documentation
Date: Tue, 13 Oct 2026 14:22:48 +0000
Message-ID: <540462.c6147747256@nixpkgs.nixlore.dev>
In-Reply-To: <540462@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462#issuecomment-6147747256
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't use `openFirewall` because my MA machine is also my router that has a world-accessible interface :upside_down_face: 

I don't have any ports open for spotify connect and it works :thinking: Not sure how, I'll investigate and test these changes on my network too, and report back

I agree that opening all ports is not amazing, but not sure we have an option without extensive patching
