From: "qrzbing" <qrzbing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aionui-web: init at 2.1.5
Date: Fri, 29 May 2026 02:18:16 +0000
Message-ID: <525116.c4569908119@nixpkgs.nixlore.dev>
In-Reply-To: <525116@nixpkgs.nixlore.dev>
References: <525116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525116#issuecomment-4569908119
X-GitHub-Login: qrzbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, [aionui-web](https://github.com/iOfficeAI/AionUi/wiki/WebUI-Configuration-Guide#standalone-webui-no-electron) is a seperate part of [Aionui](https://github.com/iOfficeAI/AionUi) which can work independently. I'm not very good at nix so I use some AI.

As [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) above, should I add "Assisted-by: OpenAI GPT 5.5" in commits? How can I improve this commit by some docs or guidelines? In general, this package(aionui-web) is installed by steps with bun, I think it is not easy to pack with nix, so I use pre-build binary.
