From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: disable broken component tests
Date: Sun, 17 Aug 2025 13:39:03 +0000
Message-ID: <434365.c3194393332@nixpkgs.nixlore.dev>
In-Reply-To: <434365@nixpkgs.nixlore.dev>
References: <434365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434365#issuecomment-3194393332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remaining broken component tests after this are

    home-assistant-component-tests.bosch_alarm
    home-assistant-component-tests.minecraft_server
    home-assistant-component-tests.nzbget
    home-assistant-component-tests.openai_conversation

Can you drop the other commits and rebase?
