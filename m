From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Tue, 03 Nov 2026 05:52:17 +0000
Message-ID: <578819.c6596533936@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6596533936
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-c is an unknown option for eglinfo, but I ran the other ones:

[26.2.3 eglinfo.log](https://github.com/user-attachments/files/34304771/26.2.3.eglinfo.log)
[26.2.3 glxinfo.log](https://github.com/user-attachments/files/34304769/26.2.3.glxinfo.log)
[26.2.4 eglinfo.log](https://github.com/user-attachments/files/34304772/26.2.4.eglinfo.log)
[26.2.4 glxinfo.log](https://github.com/user-attachments/files/34304770/26.2.4.glxinfo.log)
