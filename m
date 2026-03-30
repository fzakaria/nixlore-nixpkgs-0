From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 30 Mar 2026 04:42:39 +0000
Message-ID: <502320.c4152122861@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#issuecomment-4152122861
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Thank you for the patience. Can you give me a hint about the failure for x86_64-linux. It does look good when i look at the ofborg logs and also when i do `nixpkgs-review rev HEAD --eval local`

EDIT: i see your github action log - that has a hash mismatch. i'll try to reproduce.
