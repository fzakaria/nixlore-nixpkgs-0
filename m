From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnissa-horizon-client: 2506 -> 2512
Date: Tue, 23 Dec 2025 09:52:18 +0000
Message-ID: <473511.c3685991351@nixpkgs.nixlore.dev>
In-Reply-To: <473511@nixpkgs.nixlore.dev>
References: <473511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473511#issuecomment-3685991351
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remembered that there was an xml issue in the previous PR, creating the need to use `libxml2_13`. Maybe with this update it's possible to use `libxml2` again? Also fine to try this in another PR, if it works.
