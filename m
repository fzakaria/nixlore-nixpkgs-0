From: "jsternberg" <jsternberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add extraCliPlugins to package definition
Date: Tue, 11 Aug 2026 04:36:17 +0000
Message-ID: <547843.c5249031712@nixpkgs.nixlore.dev>
In-Reply-To: <547843@nixpkgs.nixlore.dev>
References: <547843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547843#issuecomment-5249031712
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdemeester @teutat3s can one of you two take a look at this for me? The main reason I'd like this is to be able to use nix to install some of the extra docker cli plugins and I think this would make a more friendly method of adding additional plugins than the current method of listing them out.

If there's anything I can change that you'd prefer, feel free to ask.

I'm pinging you two because you seem to be listed as the maintainers for this package. If I've made a mistake, please tell me. Thanks.
