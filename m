From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 14 Oct 2026 11:30:46 +0000
Message-ID: <537215.c6167332978@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6167332978
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, 2.37337.1 is out now. On top of 69ed4db it builds and runs fine on x86_64 with only the version and hash bumped. Could you bump the init commit to 2.37337.1? `update.sh` should be all it needs.
