From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] jol: init at 0.17
Date: Sat, 16 Aug 2025 20:02:41 +0000
Message-ID: <434304.c3193879813@nixpkgs.nixlore.dev>
In-Reply-To: <434304@nixpkgs.nixlore.dev>
References: <434304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434304#issuecomment-3193879813
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly, `jre_minimal` seems to be missing `platforms`

I guess the best option here is to wait for the backport of changes to `jre_minimal`
