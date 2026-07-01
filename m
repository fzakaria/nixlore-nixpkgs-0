From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix systemd-boot assertion issue introducted in #535309
Date: Wed, 01 Jul 2026 18:14:53 +0000
Message-ID: <537505.c4858823967@nixpkgs.nixlore.dev>
In-Reply-To: <537505@nixpkgs.nixlore.dev>
References: <537505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537505#issuecomment-4858823967
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can probably be backported with a warning that the argument does nothing now?
