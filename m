Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8358.1797592215104018943
 for <docs@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 03:10:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=haQVPkAK;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so1062870f8f.3
        for <docs@lists.yoctoproject.org>; Fri, 18 Dec 2026 03:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797592213; x=1798197013; darn=lists.yoctoproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hmQLmybyifmYLTPNRuuIBhBmOeZKbrJikxGL0qragF4=;
        b=haQVPkAK61+rcD09gEo23PdV/O6ISCBVveHoe1UwjLFp850VtnZ9f7dhv4HTIRH79Q
         U4dmsWL7nT3WM5F/DOav2jW4MokoO9jH4j6EYvQo99SjQGK+AFGeWatfa77uZPguNKSp
         bUo+EkvT0viOL/hBfs+KSMsNcs9D8/+c7YG58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592213; x=1798197013;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmQLmybyifmYLTPNRuuIBhBmOeZKbrJikxGL0qragF4=;
        b=OgC1yFeG9sruXcLrjjCyqEcf7k59TGnohxkuHG8nN+AmxLpLkOCuuKdwF1PtWZD+QT
         9Efz8RpyCpdE61G8RNRfCq1avQDzl5JBPdksOeXmwUIl+BFWEi1y62zWMHZ56fkFDAyn
         zgRlzpo1ySaElS07td6w4dwVbZ/6d8T0n6xgNlU6YxvvMA0J06oStLylSTPmH0J5AnVp
         IMK3bSYq5XqBKcHfzxB40481Ham8qxGMVPnyJ7iBckEpi5sMKp4UxDySzfQu4hGAIM1q
         EiUAN7mjobxmFDEybXUb0F2L9by1KHV2dADyM2xbfcBBfgifQFdMj0vwmF4nIH6i12Si
         78sA==
X-Forwarded-Encrypted: i=1; AL+hErFb/yXnB0bw9raZXDGFiAwtPJPMAFa77egeNx4ZT7M14fmI2mYNI3g4/nb1ISvWC95r/CV9@lists.yoctoproject.org
X-Gm-Message-State: AB4q+uHGWNogH30+CR5mG9GKsmKIcQ2TKNEq6dJrkGhL0XiwiZm2jS+S
	HLfMP4iXVRpAkTho/5PAXX3L1GBZ8Fkb9BXmraRzdVUFd9B9T9Og2bISnny/agO1ijU=
X-Gm-Gg: AZFdTZcxhyLTIErTPOOEq9alev3sZSgZcqJcwMPN6vKwx70mJz/PR1tMbEclafV4uzY
	6Yk+U1wGRG/+0CgOEbdjn5TStWE8pLXtrRr+SO8l2GQLJFDVEj5dyefhWhQemYA+jXSiVRtYrXY
	2bN79IQgGABZHBtqB6F1hHFs/v+VjWI+VUvDZvJVx/pIheL41ElELxO4AyPNvWOYnTWZ/YtNJQP
	yg1Y7kSPImVa59QciFsirbuVKv4htNNdCJyt6rHiuOAG0rSZ9i9E5/czRrf1LfYXSFjb65TC6dO
	js6g833gCjJs072FeIdQ10e8RSGZG+QB407V7IDpgGzK7lXcfQhRA5fLI6r0/m7mJf5hN9zNlU3
	xRV+yUQpFVgyL3Fbfl3OnIqWJ1EYXErmSAkgIzbikHekO9IXLTyj8pHxFwg4LnOP8dPloIODSmz
	Zt2qllqA+zk7yKMZVtAAWCcN9VEpYcMJag+kKbsIgnrYE265alqdZUMUXiCMVBXbbo9vSimuptw
	LD9SPuMWCxqwDhwhViam5b1+C2Ven0yNyEfpAfU9UEy7dM/debacbxBPCNfWpIQpPOohcyGAZJm
	LCl2Hdhm285AoQKvPS5XDIiev3oljVQTLKXW+8C531rcxspxCmnTvofAqLHb7Pr00K3I1M1z+0D
	CCksg5t50X6F8nBOqhCJOydkwZQzjTPAZOwPaUCt2ngOpNZ07S2DOxZjg+ug=
X-Received: by 2002:adf:e18b:0:b0:48a:f0cd:8712 with SMTP id ffacd0b85a97d-4ec1da7f3ccmr8750294f8f.50.1797592213042;
        Fri, 18 Dec 2026 03:10:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:860a:5c40:8c36:cb4? ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18266285f8f.31.2026.12.18.03.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:10:12 -0800 (PST)
Message-ID: <f0a07bdd0ab3c2e1d75b982d5b7a53bf5611dee3.camel@linuxfoundation.org>
Subject: Re: [docs] [PATCH 2/3] doc/bitbake-user-manual-metadata: introduce
 booleans next to string variables
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: antonin.godard@bootlin.com, bitbake-devel@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	docs@lists.yoctoproject.org
Date: Fri, 18 Dec 2026 11:10:11 +0000
In-Reply-To: <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
References: <20261218-booleans-changes-v1-0-31fd83290bf8@bootlin.com>
	 <20261218-booleans-changes-v1-2-31fd83290bf8@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 18 Dec 2026 11:10:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10979

On Fri, 2026-12-18 at 09:45 +0100, Antonin Godard via docs wrote:
> Rework the section presenting variables to introduce booleans, document
> their usage and limitations.
>=20
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---
> =C2=A0.../bitbake-user-manual-metadata.rst=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 69 +++++++++++++++=
++++++-
> =C2=A01 file changed, 66 insertions(+), 3 deletions(-)
>=20
> diff --git a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst b/d=
oc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> index 8dee14793..f31cf2455 100644
> --- a/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> +++ b/doc/bitbake-user-manual/bitbake-user-manual-metadata.rst
> @@ -49,6 +49,14 @@ double quote character::
> =C2=A0=C2=A0=C2=A0 Unlike in Bourne shells, single quotes work identicall=
y to double
> =C2=A0=C2=A0=C2=A0 quotes in all other ways. They do not suppress variabl=
e expansions.
> =C2=A0
> +Booleans are also supported::
> +
> +=C2=A0=C2=A0 VARIABLE =3D True
> +=C2=A0=C2=A0 VARIABLE =3D False
> +
> +Note the lack of quotes to declare these types of variables. ``True`` an=
d
> +``False`` are the only supported values for setting booleans.
> +
> =C2=A0Modifying Existing Variables
> =C2=A0----------------------------
> =C2=A0
> @@ -68,7 +76,7 @@ cases where you might find you want to modify an existi=
ng variable:
> =C2=A0Changing a variable value can sometimes depend on how the value was
> =C2=A0originally assigned and also on the desired intent of the change. I=
n
> =C2=A0particular, when you append a value to a variable that has a defaul=
t
> -value, the resulting value might not be what you expect. In this case,
> +string value, the resulting value might not be what you expect. In this =
case,
> =C2=A0the value you provide might replace the value rather than append to=
 the
> =C2=A0default value.
> =C2=A0
> @@ -121,7 +129,7 @@ Outside of :ref:`functions <bitbake-user-manual/bitba=
ke-user-manual-metadata:fun
> =C2=A0BitBake joins any line ending in
> =C2=A0a backslash character ("\\") with the following line before parsing
> =C2=A0statements. The most common use for the "\\" character is to split
> -variable assignments over multiple lines, as in the following example::
> +string variable assignments over multiple lines, as in the following exa=
mple::
> =C2=A0
> =C2=A0=C2=A0=C2=A0 FOO =3D "bar \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 baz \
> @@ -187,6 +195,18 @@ assignment, ``BAR`` expands to the literal string "$=
{FOO}" as long as
> =C2=A0
> =C2=A0=C2=A0=C2=A0 BAR =3D "${FOO}"
> =C2=A0
> +For booleans, expansion is **not** supported. For example, the following=
 does
> +not parse::
> +
> +=C2=A0=C2=A0 A =3D True
> +=C2=A0=C2=A0 B =3D ${A}
> +
> +The following parses, but the resulting value of ``B`` will be the strin=
g
> +``"True"``::
> +
> +=C2=A0=C2=A0 A =3D True
> +=C2=A0=C2=A0 B =3D "${A}"

This may need a bit more explanation. If you do d.getVar("B"), you will
get a boolean as "True" gets converted to True by getVar.

Cheers,

Richard
