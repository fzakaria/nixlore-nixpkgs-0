From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Tue, 16 Dec 2025 14:42:32 +0000
Message-ID: <471327.c3660903816@nixpkgs.nixlore.dev>
In-Reply-To: <471327@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#issuecomment-3660903816
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @corngood , could you please take a look if what I'm doing here makes sense? 
Mainly about `versions.targets` removal.
I've also tried adding aspnetcore_10 packages to remove additional entries from deps.json but nothing seems to work.
