From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] pnpm_12: init at 12.3.4
Date: Sun, 13 Sep 2026 16:34:56 +0000
Message-ID: <562923.c5654567096@nixpkgs.nixlore.dev>
In-Reply-To: <562923@nixpkgs.nixlore.dev>
References: <562923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562923#issuecomment-5654567096
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out rust 1.97 is already packaged for stable, so we just had to point at `rustPlatform` from that version
