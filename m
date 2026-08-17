From: "RustyNova016" <RustyNova016@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: systematic crash on unlock session
Date: Mon, 17 Aug 2026 18:13:34 +0000
Message-ID: <550198.c5318511019@nixpkgs.nixlore.dev>
In-Reply-To: <550198@nixpkgs.nixlore.dev>
References: <550198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550198#issuecomment-5318511019
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not OP, but I have almost the same bug.

# Environment:
NixOs unstable channel (Updated every day)
KDE

# Step to reproduce:
1. Open librewolf 
2. Lock session
3. Open session
4. On librewolf, make it open a window (New window, new private window, picture in picture...)

This will make it crash
