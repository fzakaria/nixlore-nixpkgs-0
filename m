From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Fri, 04 Dec 2026 02:48:42 +0000
Message-ID: <482888.c7399362743@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-7399362743
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind briefly explaining how this PR was tested

[Previously](https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-6590729517) I successfully built eye of gnome which has both glib and gobject-introspection as dependencies so it is surprising that the glib of gir would break
