From: "D7TUN6" <D7TUN6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: add versions
Date: Mon, 13 Oct 2025 17:45:20 +0000
Message-ID: <450373.c3398499639@nixpkgs.nixlore.dev>
In-Reply-To: <450373@nixpkgs.nixlore.dev>
References: <450373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450373#issuecomment-3398499639
X-GitHub-Login: D7TUN6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking a look!
Yes, i forgot about the script, i can update it.
Overlay is also good way, it will not make any extra load to Nixpkgs, but i think my commit can make people to achieve this goal easier. I also think to become papermc package maintainer to update it on the same day when a new version is released (i run Minecraft servers on NixOS and read it's news everyday) and to maintain this bunch of old versions, it's not hard for me, it's my work.
How about the compromise way? Keep only popular old versions, as 1.7.10, 1.12.2, 1.16.5 and so on. I know that 1.7.10 is ten years old, but in Minecraft community there are many retro servers, i also mentioned that i run one for friends, so it will be nice for people like me (maybe)
