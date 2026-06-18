From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stable-diffusion-cpp: master-652-92dc726 -> master-707-5a34bc7
Date: Thu, 18 Jun 2026 13:27:14 +0000
Message-ID: <532387.c4742404784@nixpkgs.nixlore.dev>
In-Reply-To: <532387@nixpkgs.nixlore.dev>
References: <532387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532387#issuecomment-4742404784
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to bump the package you need to also bump the rev and hash in fetch from GitHub.  

edit: ideally actually make the rev reference the version, so we dont duplicate.
