From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp.services.default: init
Date: Thu, 10 Dec 2026 08:35:55 +0000
Message-ID: <598624.c7580165161@nixpkgs.nixlore.dev>
In-Reply-To: <598624@nixpkgs.nixlore.dev>
References: <598624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598624#issuecomment-7580165161
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with making it modular itself, but if it is to be adopted, I think you should discuss with @azahi and @newam, and replace services.llama-cpp on top of this modular service to unify them.

@azahi @newam What do you think?
