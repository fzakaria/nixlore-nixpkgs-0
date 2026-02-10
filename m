From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Tue, 10 Feb 2026 08:23:23 +0000
Message-ID: <488386.r3777358735@nixpkgs.nixlore.dev>
In-Reply-To: <488386@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#pullrequestreview-3777358735
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise lgtm. And about the commits you should squash all commits in:
```
maintainers: add prophetofxenu
# or
pyedbglib: init at 2.24.2.18
# or
pymcuprog: init at 3.19.4.61
```
Depending on the commit of course.
You can forcce push the branch all you want
