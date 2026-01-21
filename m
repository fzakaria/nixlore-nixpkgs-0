From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bimmer-connected: mark as broken; disable failing test
Date: Wed, 21 Jan 2026 15:07:10 +0000
Message-ID: <482294.c3778637239@nixpkgs.nixlore.dev>
In-Reply-To: <482294@nixpkgs.nixlore.dev>
References: <482294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482294#issuecomment-3778637239
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also deprecate a `home-manager` component, do we also `throw` an error somewhere ?
(couldn't find it if that's the case)

The home-manager component was to be deprecated anyway: https://www.home-assistant.io/integrations/bmw_connected_drive/
