From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Mon, 30 Mar 2026 22:09:16 +0000
Message-ID: <504949.r4033553605@nixpkgs.nixlore.dev>
In-Reply-To: <504949@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#pullrequestreview-4033553605
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't ask me where it is documented (spent 15 minutes trying to find a source or something but couldn't...), but it now is convention to use `finalAttrs` instead of `rec` and `tag` instead of `rev`
