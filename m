From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Thu, 15 Jan 2026 17:03:42 +0000
Message-ID: <473545.c3755941564@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3755941564
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inschrift-spruch-raum Thanks a lot for taking the time to follow up on this and find the root cause. I'm opening a PR to make this configurable so that you can configure what hooks to disable (or none). I'll be opening the PR later today, tomorrow max.
