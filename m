From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Thu, 19 Mar 2026 06:26:06 +0000
Message-ID: <499333.c4088096097@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4088096097
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > 26.05: should we also keep the 6.3?
> > > > I vote against it. Let's keep nixpkgs clean
> > 
> > 
> > so we need another voice(s) ((-; I kept using the 6.3 until the 7.0.2 (or so). after one or two "fix" releases and testing in lab I moved all my production to 7.0.x.
> 
> Question, is 6.3 EOL or deprecated?

see the [supported versions](https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm).

`End of Release Support marks the date when Graylog ceases providing standard code release support, such as bug fixes and security patches, for that version. `

6.3 will be supported up to June 30, 2026.
