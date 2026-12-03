Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14233.1796306030083006841
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 05:53:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=WZkx8G1S;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8BF7C4E41863;
	Thu,  3 Dec 2026 13:53:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 62EAF604ED;
	Thu,  3 Dec 2026 13:53:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2DE911EA0CD5;
	Thu, 03 Dec 2026 14:53:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306024; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dXK7+WlnUA+7Sx9Vk2UO9+8oY2gfZ8MDOesIXJ7B+ZM=;
	b=WZkx8G1Szg4Oljs+NVflJbx5gaW8nDmdi0TMsfUMuKsfKh6Dxf+p7fuMlzfMomNorOQhmV
	AK7fOb+B/90/dS8bDDrtmmn80pFYnG+h/BadhDqVSI/Y+MSZWTFJ9SiYR+mc3ue7Vzkixu
	3/dHaNxDT5kZCJuXzUpCEpstncA10oX8wraegF2RRB0Ab8KOoqF5D2rpZvmr7kUJwT9qo5
	zkZQUntH8Qa7YtYe+hC07HFo/xNw6qUgoIEysXARZb145+6qfCQ2bih+tE6YsDiCcKCH+9
	M0xMWZej8ONcIvZZCAbYzJPAJB6hn/HdX5gkjY9l1wxCd9LHt8LdyJ6ttJDtsQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 14:53:43 +0100
Message-Id: <DNB5CAZYJKQP.1YIARUPMRKGHO@bootlin.com>
Subject: Re: [docs] [PATCH 11/16] test-manual: state the language of the
 blocks that are not BitBake
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <twoerner@gmail.com>, <docs@lists.yoctoproject.org>
References: <20261201152251.2742634-1-twoerner@gmail.com>
 <20261201152251.2742634-12-twoerner@gmail.com>
In-Reply-To: <20261201152251.2742634-12-twoerner@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 13:53:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10915

On Tue Dec 1, 2026 at 4:22 PM CET, Trevor Woerner via docs wrote:
[...]
> @@ -20,7 +20,9 @@ each of those targets on a separate buildbot worker. To=
 understand the
>  configuration, you need to look at the entry on ``config.json`` file
>  within the :yocto_git:`yocto-autobuilder-helper </yocto-autobuilder-help=
er>`
>  repository. The targets are defined in the ``overrides`` section, a quic=
k
> -example could be ``qemux86-64`` which looks like::
> +example could be ``qemux86-64`` which looks like:
> +
> +.. code-block:: text
> =20
>     "qemux86-64" : {
>           "MACHINE" : "qemux86-64",

I guess this could be JSON if you remove the last trailing comma in the sni=
ppet?
But maybe it has other parsing errors, I did not try.

> @@ -33,7 +35,9 @@ example could be ``qemux86-64`` which looks like::
>     },
> =20
>  And to expand that, you need the ``arch-qemu`` entry from
> -the ``templates`` section, which looks like::
> +the ``templates`` section, which looks like:
> +
> +.. code-block:: text
> =20
>     "arch-qemu" : {
>           "BUILDINFO" : true,

Same as above


Antonin
