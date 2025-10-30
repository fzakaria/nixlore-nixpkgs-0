From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: add environmentFile option
Date: Thu, 30 Oct 2025 20:27:19 +0000
Message-ID: <452544.c3469973559@nixpkgs.nixlore.dev>
In-Reply-To: <452544@nixpkgs.nixlore.dev>
References: <452544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452544#issuecomment-3469973559
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since we haven't released this change, I believe reverting this before the release would not be breaking(if we removed options that existed in 25.05, that would be breaking, though), so I would be in favor of reverting this if that's what you as the maintainers want. I will bring this up in the release management room to get a double-check, feel free to open a revert PR in the meantime
