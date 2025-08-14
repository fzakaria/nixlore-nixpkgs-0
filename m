From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-code-highlighter: init at 25.07.0
Date: Thu, 14 Aug 2025 19:41:30 +0000
Message-ID: <430278.r3121897787@nixpkgs.nixlore.dev>
In-Reply-To: <430278@nixpkgs.nixlore.dev>
References: <430278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430278#pullrequestreview-3121897787
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You don't have a correct `sourceRoot`, so the add-on isn't loaded by Anki.
