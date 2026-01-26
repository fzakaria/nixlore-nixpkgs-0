From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 147.0-1 -> 147.0.1-3
Date: Mon, 26 Jan 2026 23:13:54 +0000
Message-ID: <480923.c3802204507@nixpkgs.nixlore.dev>
In-Reply-To: <480923@nixpkgs.nixlore.dev>
References: <480923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480923#issuecomment-3802204507
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyo. This one seems to have failed on hydra and has been for a while.
https://hydra.nixos.org/build/320178054
Hasn't passed locally yet either. What could we do here? Possibly roll back to not hold up other updates and make sure it builds first?
