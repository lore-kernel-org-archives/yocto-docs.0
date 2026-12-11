Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8219.1796981042436219646
 for <docs@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 01:24:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=oxnvR/gb;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6462E1A1A51
	for <docs@lists.yoctoproject.org>; Fri, 11 Dec 2026 09:24:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3259B60223;
	Fri, 11 Dec 2026 09:24:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 83D8411ED1119;
	Fri, 11 Dec 2026 10:23:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981039; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uWmv1RlPXrk+scdSHvUP10YRAEK8FhSdXSJQxZs8ThM=;
	b=oxnvR/gb4+fQVb/mbndQBL+jC/PmDpMMOM2fHoINMt0db3SLKZZWGqClGErNJkp8pBvyrS
	Vq0dR4+308lbUXoRRxXLCMHser8RyyUebLQMADvBME8pYqiZuMVyOyF9DhSxu2/dWGzyN8
	uMfjVb7HeqojoNYUQhc2ToCaXdYI2+Pu9wovUC40G+TFRBigZvpDqlt1l325sjB58yYwCY
	WqAW8Upnyl54sgBGdBWs3LVkzuJm7hAJQAN3lXseL/n7iO6GUWiul07R+JWCgK9kURPEQA
	HTsKfTvM24pZPfb2MFM5RZ5uEmify1eKXy8OT3iNfW5SQEhvnU08ijVbFxGtFw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:23:57 +0100
Message-Id: <DNHSM46QE2IU.MOWZ4WE1ITG9@bootlin.com>
Subject: Re: [docs] [PATCH v2] contributor-guide/submit-changes.rst:
 document sending patches via B4 Relay
Cc: <paul@pbarker.dev>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <daniel.turull@ericsson.com>, <docs@lists.yoctoproject.org>
References: <20261207-b4-send-v2-1-07d6324d6616@ericsson.com>
In-Reply-To: <20261207-b4-send-v2-1-07d6324d6616@ericsson.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 11 Dec 2026 09:24:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10953

On Mon Dec 7, 2026 at 11:39 AM CET, Daniel Turull via docs wrote:
[...]
> +Yocto Project Specifics
> +-----------------------
> +
> +Repositories such as ``bitbake``, ``openembedded-core``, ``meta-yocto`` =
and
> +``yocto-docs`` have a ``.b4-config`` file at their top level, which sets=
 the
> +mailing list for your patches, and possibly the subject prefixes. You do=
 not
> +need to pass the ``--to`` option or set the prefixes again for these
> +repositories.
> +
> +For :oe_git:`meta-openembedded </meta-openembedded/>`, set the layer nam=
e as
> +the subject prefix, to get subjects such as ``[meta-oe][PATCH]``::
> +
> +   $ b4 prep --set-presubject "[meta-oe]"

Reading the paragraph, I feel like users might understand that any layer fr=
om
meta-openembedded should have the meta-oe prefix, but I think that's true o=
nly
for meta-openembedded/meta-oe?

Could we be a bit more precise here?

Thanks!
Antonin
