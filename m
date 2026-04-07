From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: dont inherit NIXPKGS_QT6_QML_IMPORT_PATH
Date: Tue, 07 Apr 2026 21:21:53 +0000
Message-ID: <507734.c4202279698@nixpkgs.nixlore.dev>
In-Reply-To: <507734@nixpkgs.nixlore.dev>
References: <507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507734#issuecomment-4202279698
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked issue sounds like it's caused by an unfortunate situation where easyeffects has been updated (or is from a different nixpkgs channel) yet DMS is not. I'm pretty sure this PR is not the right fix. cc @K900
