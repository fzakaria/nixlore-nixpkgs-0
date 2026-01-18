From: "encarbassotnopot" <encarbassotnopot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: create native-messaging-hosts file for use with a nixpkgs tor browser
Date: Sun, 18 Jan 2026 10:21:02 +0000
Message-ID: <479758.c3765140278@nixpkgs.nixlore.dev>
In-Reply-To: <479758@nixpkgs.nixlore.dev>
References: <479758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479758#issuecomment-3765140278
X-GitHub-Login: encarbassotnopot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, ok now I see. I didn't know that the "Firefox" integration had to be used for Tor, instead of the Tor one (which creates the file in the user's home directory and doesn't work for nix).
Merging or closing the PR is fine by me. If it is closed I'll document this on the nixos wiki just in case someone else encounters this situation.
https://github.com/user-attachments/assets/a8cfe6ca-8568-42b2-8356-a9af3b8d05ad
