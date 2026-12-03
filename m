Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14463.1796306028342134213
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 05:53:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Mf/kwu6H;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 13D5A1A190F
	for <docs@lists.yoctoproject.org>; Thu,  3 Dec 2026 13:53:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D685A604ED;
	Thu,  3 Dec 2026 13:53:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D37411EA181F;
	Thu, 03 Dec 2026 14:53:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306021; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=E8oVA3+GZ7cpzPepJ9I/Ap9c5jUpK0xYB+1txHKtF6c=;
	b=Mf/kwu6H5lgpMT6E/tGaAzXfUnA5tCuQ9Eh9jzle4o6vcSN+HZTRwY3Kz+xBy89LgRhicz
	IU40Qa5Sb4aCkvBY5nd8ZlAX4/p0riqcLV1Y3wp/1QBHZIlCwTCD58qAFloxfTsV1Cg697
	+z+TU3+FzXOUhT9CQa/49QLcmKpGeNESulbeeOywvpgX8Vd3v+q9JD6R8ylejbOojCdW95
	Vd/algODY8PWDRq4uDcude2Y0RolubElsvcTs/F0L3p4XaF7WorbX4ezmwLc+WVKUZ2vv1
	ev47QRJ1DQzPv4vMgD4fBexPOK0Xrs+5wlbJ2O+MWm9BDTX7wM1KB4XB1YZkEw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 14:53:39 +0100
Message-Id: <DNB5C98R98PY.3HNM8QC4AH7TB@bootlin.com>
Subject: Re: [docs] [PATCH 04/16] dev-manual: state the language of the
 blocks that are not BitBake
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <twoerner@gmail.com>, <docs@lists.yoctoproject.org>
References: <20261201152251.2742634-1-twoerner@gmail.com>
 <20261201152251.2742634-5-twoerner@gmail.com>
In-Reply-To: <20261201152251.2742634-5-twoerner@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 13:53:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10911

Hi,

Some lexer suggestion below:

On Tue Dec 1, 2026 at 4:22 PM CET, Trevor Woerner via docs wrote:
[...]
> @@ -142,11 +146,15 @@ includes variable flags (varflags) set on the varia=
ble. The output can be very
>  helpful during debugging.
> =20
>  Variables that are exported to the environment are preceded by
> -``export`` in the output of ``bitbake-getvar``. See the following exampl=
e::
> +``export`` in the output of ``bitbake-getvar``. See the following exampl=
e:
> +
> +.. code-block:: text
> =20
>     export CC=3D"i586-poky-linux-gcc -m32 -march=3Di586 --sysroot=3D/home=
/user/poky/build/tmp/sysroots/qemux86"

shell?

> @@ -259,7 +273,9 @@ format and can be converted to images (e.g. using the=
 ``dot`` tool from
>        provide useful information.
> =20
>        As an example, the ``task-depends.dot`` file contains lines such
> -      as the following::
> +      as the following:
> +
> +      .. code-block:: text
> =20
>           "libxslt.do_configure" -> "libxml2.do_populate_sysroot"

dot? or graphviz

https://pygments.org/docs/lexers/#lexer-for-the-dot-language-graphviz

but maybe this doesn't parse correctly as it is an excerpt only.

[...]
> @@ -123,7 +123,9 @@ working in an image:
> =20
>  #. Launch a Terminal and then start Python in the terminal.
> =20
> -#. Enter the following in the terminal::
> +#. Enter the following in the terminal:
> +
> +   .. code-block:: text
> =20
>        >>> from gi.repository import GLib
>        >>> GLib.get_host_name()

pycon?

[...]
> @@ -719,7 +731,9 @@ for all architectures. You cannot do both:
>     architectures.
> =20
>  -  *Create a Single (Full) Package Index:* Define a single base URL that
> -   identifies where a full package database is located::
> +   identifies where a full package database is located:
> +
> +   .. code-block:: text
> =20
>        [oe-packages]
>        baseurl=3Dhttp://my.server/rpm

toml?

Antonin
