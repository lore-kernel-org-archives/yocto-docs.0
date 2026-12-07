Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13025.1796636415736042802
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:40:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=zRS6ltTc;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 867E01A19B6;
	Mon,  7 Dec 2026 09:40:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5986A602E2;
	Mon,  7 Dec 2026 09:40:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A86F211EA0778;
	Mon, 07 Dec 2026 10:40:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796636412; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0ZErhEBeplEmVLWbpai6oeVkoLoxK9ie13S+zKYSOeI=;
	b=zRS6ltTchSjX90F942EqR5r6K3oNfne5oTFV6GaJkE8+wMVz3hhQnFVEmviI77V4qomBR4
	I9TWKnhmWAQ+XYDFtb5Pm46upU5xtQ2AeY4YWXVKJNqY5qWM059lYs79xC5dAZ2ALKSMB4
	IecnVoS5ZE02u4mZMNvyPyfJzfHt2L+BnILlZqXbXvVMrJJGiudo9ydiUc24gQGAS2XZOm
	p/0sageto1ntBcvDuaDtIuCjKUysQkjvI5lYUUNk0k0AEkYdTVmXqnZEwFSLNCab5BLaw4
	7Rdre6zUY39lp2hgzR72H0i3jNdY2iGrV0gpE4JuVPSuN0SmVCGQRUTcZ768Aw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:40:10 +0100
Message-Id: <DNEEGCRKJB1L.3SRN9ZBKR3D9O@bootlin.com>
Subject: Re: [docs] [PATCH] contributor-guide/submit-changes.rst: document
 sending patches via B4 Relay
Cc: <paul@pbarker.dev>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <daniel.turull@ericsson.com>, <docs@lists.yoctoproject.org>
References: <20261207-b4-send-v1-1-4b718c6d2129@ericsson.com>
In-Reply-To: <20261207-b4-send-v1-1-4b718c6d2129@ericsson.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:40:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10923

Hi,

On Mon Dec 7, 2026 at 10:24 AM CET, Daniel Turull via docs wrote:
> From: Daniel Turull <daniel.turull@ericsson.com>
>
> Contributors who cannot use git send-email, for example because their
> corporate SMTP server is unavailable or alters messages, have no document=
ed
> alternative. Add a section on sending patches with b4, using the B4 Relay=
 web
> endpoint, based on Paul Barker's Yocto Project Summit presentation. It co=
vers
> the main workflow, the web relay setup and the Yocto Project specifics (t=
he
> .b4-config files, and --set-presubject for meta-openembedded).
>
> AI-Generated: Uses Kiro CLI
> Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
> ---
>  documentation/contributor-guide/submit-changes.rst | 116 +++++++++++++++=
++++++
>  1 file changed, 116 insertions(+)
>
> diff --git a/documentation/contributor-guide/submit-changes.rst b/documen=
tation/contributor-guide/submit-changes.rst
> index 56e425043..0e43a02c3 100644
> --- a/documentation/contributor-guide/submit-changes.rst
> +++ b/documentation/contributor-guide/submit-changes.rst
> @@ -538,6 +538,122 @@ with ``git send-email``, you can use Git configurat=
ion settings.
> =20
>        $ git config --local format.subjectprefix "meta-something][PATCH"
> =20
> +Sending the Patches via B4 Relay
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +If you cannot use ``git send-email`` because no SMTP server is available=
 to
> +you, or because your mail server alters outgoing messages (re-wrapping l=
ines
> +or adding disclaimer footers), you can use
> +`b4 <https://b4.docs.kernel.org/>`__ instead. Besides managing cover let=
ters,
> +recipients, subject prefixes and series versions, ``b4`` can send patche=
s over
> +HTTPS through the `B4 Relay` web endpoint run by kernel.org.
> +
> +See the `b4 documentation about sending patches
> +<https://b4.docs.kernel.org/en/latest/contributor/send.html>`__ for deta=
ils.
> +Paul Barker's `Contributing with b4
> +<https://pretalx.com/media/yocto-project-summit-2026-12/question_uploads=
/q8157-ABF_BDRQ83L.pdf>`__
> +presentation at the Yocto Project Summit summarizes the workflow below.

Thanks for the contribution. I'm all for shining more light on b4, as it ma=
kes
contributing via email much easier IMO.

However I'm not sure we should have this much documentation, most of it is
already covered by the documentation of b4.

So, I think the docs from here...

> +Main Workflow
> +-------------
> +
> +#. *Start a Branch:* Create a new ``b4/<name>`` branch from a reference
> +   branch::
> +
> +      $ b4 prep -n <name> -f <ref-branch>
> +
> +   If you already work on a branch, enroll it instead::
> +
> +      $ b4 prep -e <ref-branch>
> +
> +#. *Commit Your Changes:* Make your changes and commit them on this bran=
ch as
> +   described in
> +   ":ref:`contributor-guide/submit-changes:preparing changes for submiss=
ion`".
> +   ``b4`` sends every commit between the reference branch and the tip of=
 the
> +   branch.
> +
> +#. *Write the Cover Letter:* ``b4`` stores it in an empty commit at the =
base
> +   of your branch::
> +
> +      $ b4 prep --edit-cover
> +
> +   If you have a single patch, give the cover letter a title, which ``b4=
``
> +   ignores when sending.
> +
> +#. *Preview the Patches:* Write the patches to a directory instead of
> +   sending them::
> +
> +      $ b4 send -o <directory>
> +
> +   To send them to yourself, ignoring the ``To`` and ``Cc`` addresses, u=
se::
> +
> +      $ b4 send --reflect
> +
> +#. *Send the Patches:* When you are happy with them, run::
> +
> +      $ b4 send
> +
> +   This also tags the sent series under ``sent/``, records its ``Message=
-ID``
> +   and bumps the series version.
> +
> +#. *Revise the Patches:* Edit your branch, describe the changes since th=
e
> +   previous version in the cover letter with ``b4 prep --edit-cover``, a=
nd
> +   review them with ``b4 prep --compare-to v1``. Then run ``b4 send`` ag=
ain:
> +   ``b4`` automatically updates the subject to ``[PATCH v2]``,
> +   ``[PATCH v3]`` and so on.
> +
> +#. *Clean Up:* After the maintainers merge the series or you abandon it,
> +   delete the branch and
> +   its ``sent/`` tags::
> +
> +      $ b4 prep --cleanup b4/<name>

...to here could be replaced by a link to
https://b4.docs.kernel.org/en/latest/contributor/prep.html.

Then, from here...

> +Setting up the Web Relay
> +------------------------
> +
> +The web relay requires you to address the patches to at least one mailin=
g
> +list archived on https://lore.kernel.org. ``b4`` uses the web relay when=
 you
> +set ``b4.send-endpoint-web`` and no ``sendemail.*`` Git settings::
> +
> +   $ git config --global b4.send-endpoint-web https://lkml.kernel.org/_b=
4_submit
> +
> +You also need to register a signing key and your email address once:
> +
> +#. Generate a signing key, and add the configuration fragment it prints =
to
> +   your ``~/.gitconfig`` file::
> +
> +      $ patatt genkey
> +
> +#. Request a verification token, which ``b4`` sends to your email addres=
s, and
> +   then confirm it::
> +
> +      $ b4 send --web-auth-new
> +      $ b4 send --web-auth-verify <token>
> +
> +If you configured ``sendemail.*`` for ``git send-email``, ``b4 send`` us=
es it
> +by default. Use ``b4 send --use-web-endpoint`` to force the web relay.

...to here, could be replace by a link to
https://b4.docs.kernel.org/en/latest/contributor/send.html#authenticating-w=
ith-the-web-submission-endpoint.

Unless I've missed something above that is YP specific!

However, the following makes sense, thanks. Just see comments.

> +Yocto Project Specifics
> +-----------------------
> +
> +Repositories such as ``bitbake``, ``openembedded-core``, ``meta-yocto`` =
and
> +``yocto-docs`` have a ``.b4-config`` file at their top level, which sets=
 the
> +mailing list for your patches. You do not need to pass the ``--to`` opti=
on for
> +these repositories.
> +
> +For :oe_git:`meta-openembedded </meta-openembedded/>`, set the layer nam=
e as
> +the subject prefix, to get subjects such as
> +``[meta-oe][PATCH]``::
> +
> +   $ b4 prep --set-presubject "[meta-oe]"
> +
> +.. note::
> +
> +   The ``--set-presubject`` option requires ``b4`` 0.15 or later.

Here, you can recommend the alternative approach which is to use --set-pref=
ixes,
which predates --set-presubject.

Note that setting presubject/prefixes may very well be already set by the
.b4-config file. You can say that, so that users can avoid it if not needed=
.

> +
> +Before sending to the mailing list for the first time, run ``b4 send --r=
eflect``
> +to check the result in your mailbox.

Thanks,
Antonin
