From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] pango, tk: fix build on darwin
Date: Tue, 30 Jun 2026 23:42:06 +0000
Message-ID: <537038.r4604769157@nixpkgs.nixlore.dev>
In-Reply-To: <537038@nixpkgs.nixlore.dev>
References: <537038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537038#pullrequestreview-4604769157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you split the `pango` fix out from the workaround commit so that I can revert the workarounds cleanly in the `staging` PR?
