From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 08:25:22 +0000
Message-ID: <496462.r3887868417@nixpkgs.nixlore.dev>
In-Reply-To: <496462@nixpkgs.nixlore.dev>
References: <496462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496462#pullrequestreview-3887868417
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build is failing in `postInstall`
Unbalanced quote and imagemagick requires the destination to be a file
