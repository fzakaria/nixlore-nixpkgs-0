From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tikv: init at 8.5.5
Date: Thu, 02 Apr 2026 16:59:52 +0000
Message-ID: <506052.c4179194690@nixpkgs.nixlore.dev>
In-Reply-To: <506052@nixpkgs.nixlore.dev>
References: <506052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506052#issuecomment-4179194690
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The huge let-chain patch can be removed safely as long as https://github.com/tikv/tikv/pull/19464 is merged.
