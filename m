From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadb: init at 0.3.4
Date: Thu, 01 Jan 2026 04:10:47 +0000
Message-ID: <459568.c3703240122@nixpkgs.nixlore.dev>
In-Reply-To: <459568@nixpkgs.nixlore.dev>
References: <459568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459568#issuecomment-3703240122
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a fine PR. But the new package seems to be relatively new and it isn't clear if this needs to be in Nixpkgs. While I tend to want to include new things and encourage maintainership, this does seem to be too niche at the moment. (Closing for now. Please correct me if I'm wrong or if there is something I am not aware of and reopen.)

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Could this be packaged as a flake in the upstream repo for now instead?
