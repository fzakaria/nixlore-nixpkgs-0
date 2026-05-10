From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 17:30:01 +0000
Message-ID: <518616.c4415900285@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4415900285
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@undefined-landmark thanks for the thoughtful review (and the kind words on the test).

Apologies on the messy history. Lesson learned about force-pushing changes mid-review. I replied to your comments in-line, even though GitHub is marking them as outdated now.

In summary:
- **Wording**: incorporated
- **Submodule approach**: tested and implemented
- **`rl-2611`**: replied on that thread asking about the right path forward, since the file doesn't exist on master yet
