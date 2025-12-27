From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Sat, 27 Dec 2025 13:53:58 +0000
Message-ID: <460626.r3614327469@nixpkgs.nixlore.dev>
In-Reply-To: <460626@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#pullrequestreview-3614327469
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good.

Just to be sure it works as expected, did you do a manual test where you set some secrets and observed that n8n correctly used them?

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
