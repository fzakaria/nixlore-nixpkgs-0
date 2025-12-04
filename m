From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] simple-revision-control: rename from src to avoid confusion with common src attribute
Date: Thu, 04 Dec 2025 05:55:35 +0000
Message-ID: <467686.c3610410014@nixpkgs.nixlore.dev>
In-Reply-To: <467686@nixpkgs.nixlore.dev>
References: <467686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467686#issuecomment-3610410014
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite certain this is suitable for backporting as this is a breaking change. Maybe if it was changed to a warn just for the backport?
