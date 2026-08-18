From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 18 Aug 2026 17:04:24 +0000
Message-ID: <547607.c5331492422@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5331492422
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think re-using the project's creds is pretty reasonable since they're baked into release containers but just out of abundance of caution we shouldn't explain how to grab them, maybe just mention they exist in the container.
Anyone who knows how to store them properly will be able to work out how to grab them :slightly_smiling_face:

Speaking of which the romm dev password is shorter than I expected :sweat_smile: are they generated or user defined?...
