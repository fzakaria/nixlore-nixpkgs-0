From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS AMF gmm-handler.c gmm_handle_service_request denial of service
Date: Wed, 09 Sep 2026 20:20:32 +0000
Message-ID: <516458.c5608172700@nixpkgs.nixlore.dev>
In-Reply-To: <516458@nixpkgs.nixlore.dev>
References: <516458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516458#issuecomment-5608172700
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4409 was fixed by fcebc6d4b9 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
