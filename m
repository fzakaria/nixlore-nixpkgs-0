From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Mon, 01 Dec 2025 08:15:26 +0000
Message-ID: <451500.c3595197305@nixpkgs.nixlore.dev>
In-Reply-To: <451500@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#issuecomment-3595197305
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfiz I added a new test to check that this works, and I believe its now functioning as intended

also refactored the script as it was borderline impossible to read, its a bit better now
