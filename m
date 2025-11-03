From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: patch `tail` printing too few lines
Date: Mon, 03 Nov 2025 12:23:32 +0000
Message-ID: <457547.c3480260494@nixpkgs.nixlore.dev>
In-Reply-To: <457547@nixpkgs.nixlore.dev>
References: <457547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457547#issuecomment-3480260494
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if v9.8 is needed for anything, but I suggest either patching v9.8 or reverting back to v9.7. I would rather go with the former.
