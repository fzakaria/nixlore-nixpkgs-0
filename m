From: "zacpod" <zacpod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: coredump on amdgpu
Date: Thu, 04 Jun 2026 05:48:16 +0000
Message-ID: <523714.c4619367029@nixpkgs.nixlore.dev>
In-Reply-To: <523714@nixpkgs.nixlore.dev>
References: <523714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523714#issuecomment-4619367029
X-GitHub-Login: zacpod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens to me, too.  
amdgpu: The CS has cancelled because the context is lost. This context is guilty of a hard recovery.

Disabling game recording in Steam lets games launch, though.
I'm in Hyprland, if that helps, but I don't think that has anything to do with the problem.
