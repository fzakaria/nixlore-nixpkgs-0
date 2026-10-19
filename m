From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.swipe-card: init at 5.0.0
Date: Mon, 19 Oct 2026 20:17:30 +0000
Message-ID: <575969.c6276403982@nixpkgs.nixlore.dev>
In-Reply-To: <575969@nixpkgs.nixlore.dev>
References: <575969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575969#issuecomment-6276403982
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have https://github.com/zanna-37/hass-swipe-navigation packaged, which looks much better maintained.

hass-swipe-navigation covers a different and more narrow usecase. swipe-card isn't specifically built for navigation, rather for things like:

https://github.com/user-attachments/assets/2624ec0c-0a3e-4901-aec8-11448b289bda

However, https://github.com/nutteloost/simple-swipe-card is a better maintained alternative that works out just as well, so I'll close this PR in favor of #576100. See you there! 😄
