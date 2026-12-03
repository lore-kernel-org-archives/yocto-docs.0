Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14464.1796306028754898097
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 05:53:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=D45DMgF6;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F2E5C4E41862
	for <docs@lists.yoctoproject.org>; Thu,  3 Dec 2026 13:53:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B8D8360767;
	Thu,  3 Dec 2026 13:53:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF91111EA1875;
	Thu, 03 Dec 2026 14:53:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306022; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=lZWGt9LutXLUycbt6GQvNG3hy1HT6Rok6t4U6MiwtNs=;
	b=D45DMgF6poUZfaQo24Zl/J75YvukQ+TGd+W0sucHqV5e9DtvUOTyHEFECe/CPtIhA3vQBx
	TBrwfP0Ty6uWDnBDlUlVG7M297zH1CX7f5VOaN55oOJOKDRyOyirJrZY5KjndAfxxdihol
	+qNmHhkLW8iDJPSTKpBjBowM9+lpR7ZV7gHC52JjpjkYJ1RuaBvsk75xd/H/cQhACD3u/M
	wL6iL843WrqExT9yIQQL/vt9pM1SpjU8pACfspbmekpNZlq7vYfjD3Q+XjcMFD2ENyrEkT
	8ROiBEQ0S9GyG+tOoNp0qMGTHTs2gvzQrDD8SsVHF+IjJqCTqytpdJ4P4suLLg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 14:53:41 +0100
Message-Id: <DNB5CA54DSUW.16Z81MJ3SMQ3J@bootlin.com>
To: <twoerner@gmail.com>, <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH 05/16] kernel-dev: state the language of the
 blocks that are not BitBake
From: "Antonin Godard" <antonin.godard@bootlin.com>
References: <20261201152251.2742634-1-twoerner@gmail.com>
 <20261201152251.2742634-6-twoerner@gmail.com>
In-Reply-To: <20261201152251.2742634-6-twoerner@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 13:53:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10912

On Tue Dec 1, 2026 at 4:22 PM CET, Trevor Woerner via docs wrote:
[...]
> @@ -226,7 +228,7 @@ two files: ``smp.scc`` and ``smp.cfg``. You can find =
these files in the
> =20
>     kconf hardware smp.cfg
> =20
> -.. code-block::
> +.. code-block:: ini
>     :caption: cfg/smp.cfg
> =20
>     CONFIG_SMP=3Dy

For this one, and the rest of the ini code-block, I think you can use the
kconfig lexer instead.

[...]
> @@ -382,7 +384,9 @@ Here are explanations for the various files:
>     (i.e. ``hardware.kcf`` or ``non-hardware.kcf``).
> =20
>  Here is a specific example using the
> -``kernel-cache/bsp/mti-malta32/hardware.cfg``::
> +``kernel-cache/bsp/mti-malta32/hardware.cfg``:
> +
> +.. code-block:: text
> =20
>     CONFIG_SERIAL_8250
>     CONFIG_SERIAL_8250_CONSOLE

Likely missing "=3Dy" for both lines, and could be kconfig?

Antonin
