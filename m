From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fmd-server: init module
Date: Mon, 28 Sep 2026 17:48:17 +0000
Message-ID: <553969.r5342513299@nixpkgs.nixlore.dev>
In-Reply-To: <553969@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969#pullrequestreview-5342513299
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I've been quite busy and didn't have time to come back to this

I tested this with my phone and it seems to work fine, including the web UI.

I don't love using an environment file to pass secrets, since that forces all secrets to be in the same file, but this is my opinion. I left an alternative suggestion that I have seen in the while, what are your thoughts?
