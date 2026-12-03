Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14465.1796306029525809176
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 05:53:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=t20qMMA+;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 22DE04E4185F
	for <docs@lists.yoctoproject.org>; Thu,  3 Dec 2026 13:53:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E4C13604ED;
	Thu,  3 Dec 2026 13:53:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57DAD11EA1878;
	Thu, 03 Dec 2026 14:53:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306023; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qatNnMxAc3vud7LZn/2nlaLvClBsA6Z62CXtO3vMA1g=;
	b=t20qMMA+rQ7cIOvHBGC8UInEdcWkYeQgDxqHsOYFJf1/UvmvWffBnj+gxypuIDBXTg5Uxi
	qp+5OQa2I0iQZs5E+QOwpe79ufLq8yokaGGXcXPchZf6olIOlHdJDJusBn8HNaIVh1gtlN
	cMnQtHnUpUKaW8H4pwLyPwZRkXw277LPQ2y6isKQ2ViDHJfwP8lfHf46xFKfxB/tdsB3m2
	6/YjO/fGw/I7KFcwCb0oaUytxKT+gDUWn7SH6uFmPL6wt6s2hi583GdHu/Lz1PS5WVcnVz
	nzJhRa4EVmKF1tvUuW49vOAldmtYHB7pgKB7vllvnzu42PZiRVspnHHw1KyklQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 14:53:42 +0100
Message-Id: <DNB5CARRX9J3.BEIGOWRFATEP@bootlin.com>
Subject: Re: [docs] [PATCH 09/16] ref-manual: state the language of the
 blocks that are not BitBake
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <twoerner@gmail.com>, <docs@lists.yoctoproject.org>
References: <20261201152251.2742634-1-twoerner@gmail.com>
 <20261201152251.2742634-10-twoerner@gmail.com>
In-Reply-To: <20261201152251.2742634-10-twoerner@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 13:53:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10913

On Tue Dec 1, 2026 at 4:22 PM CET, Trevor Woerner via docs wrote:
[...]
> @@ -454,7 +456,9 @@ involves a certain risk, which is also the reason why=
 this feature is not part o
>  the main :ref:`ref-classes-cmake` class by default.
> =20
>  One use case is the execution of cross-compiled unit tests with CTest on=
 the build
> -machine. If ``CMAKE_CROSSCOMPILING_EMULATOR`` is configured::
> +machine. If ``CMAKE_CROSSCOMPILING_EMULATOR`` is configured:
> +
> +.. code-block:: text
> =20
>     cmake --build --target test
> =20

I guess this is a console block, if you add the leading "$ ".

[...]
> @@ -795,7 +801,9 @@ Here is an example that uses this class in an image r=
ecipe::
>         "
> =20
>  Here is an example that adds two users named "tester-jim" and "tester-su=
e" and assigns
> -passwords. First on host, create the (escaped) password hash::
> +passwords. First on host, create the (escaped) password hash:
> +
> +.. code-block:: text
> =20
>     printf "%q" $(mkpasswd -m sha256crypt tester01)
> =20

Same as above.

[...]
> @@ -1913,7 +1929,9 @@ To achieve that :ref:`ref-classes-overlayfs` provid=
es a ``systemd``
>  helper service for mounting overlays. This helper service is named
>  ``${PN}-overlays.service`` and can be depended on in your application re=
cipe
>  (named ``application`` in the following example) ``systemd`` unit by add=
ing
> -to the unit the following::
> +to the unit the following:
> +
> +.. code-block:: ini
> =20
>    [Unit]
>    After=3Dapplication-overlays.service

systemd?

[...]
> @@ -5878,7 +5902,9 @@ system and gives an overview of their function and =
contents.
> =20
>        -  ``prefer-modules``: prefer a kernel configuration to be set as =
``m``
>           instead of the default value ``y`` if the kernel configuration =
was
> -         defined as follows::
> +         defined as follows:
> +
> +         .. code-block:: ini
> =20
>              CONFIG_FOO=3Dy # OVERRIDE:$MODULE_OR_Y
> =20

kconfig?


Antonin
