From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.local-audio-yomichan: fix darwin db init
Date: Thu, 10 Dec 2026 17:49:46 +0000
Message-ID: <600400.r6285207033@nixpkgs.nixlore.dev>
In-Reply-To: <600400@nixpkgs.nixlore.dev>
References: <600400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600400#pullrequestreview-6285207033
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use Nix if expressions, so that only the behavior needed for the current platform is used?
