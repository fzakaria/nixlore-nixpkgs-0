From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: doesn't allow capturing enp3s0 packets
Date: Fri, 12 Jun 2026 07:48:43 +0000
Message-ID: <530923.c4688833524@nixpkgs.nixlore.dev>
In-Reply-To: <530923@nixpkgs.nixlore.dev>
References: <530923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4688833524
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am not near a nixos machine, just as a verifying question, does it also happen when removing wireshark from environment.systemPackages? The module adds a security wrapper, which possibly is hidden when adding wireshark as systemPackages.
