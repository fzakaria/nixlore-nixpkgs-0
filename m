From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wayfire_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 02 Sep 2025 08:35:40 +0000
Message-ID: <439031.c3244357943@nixpkgs.nixlore.dev>
In-Reply-To: <439031@nixpkgs.nixlore.dev>
References: <439031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439031#issuecomment-3244357943
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right now my issue is it absolutely refuses to pick up on `drm_fourcc.h`, No such file or directory.
> 
> yeah it's supposed to be libdrm/drm_fourcc.h that can be substituted easily (it's in some plugin common cairo header)

Ive been providing it to every input possible, and even tried `NIX_CFLAGS_COMPILE`, could you tell me more specifically how to do this?
