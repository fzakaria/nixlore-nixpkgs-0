From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 161.0.1-1 -> 162.0-1
Date: Wed, 09 Dec 2026 12:21:09 +0000
Message-ID: <599743.c7550809079@nixpkgs.nixlore.dev>
In-Reply-To: <599743@nixpkgs.nixlore.dev>
References: <599743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599743#issuecomment-7550809079
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the NixOS test has been broken by c6461980dcd31100ae45ea627cb81843c7a6170b. Cherry-picked 4d1fb9c14199525b847e5febdd4ab5f6246e9c7e locally to make it work.
