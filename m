Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17951.1796314874318909498
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 08:21:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=dSxdl0k3;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A5063C003C2;
	Thu,  3 Dec 2026 16:21:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D86D604C0;
	Thu,  3 Dec 2026 16:21:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A59E711EA17F6;
	Thu, 03 Dec 2026 17:21:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796314866; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=A6XQNEzlMLVuWyoouFWqV+AZwC89PUawCyYgkRFTTNE=;
	b=dSxdl0k34p9eCH4YVW5eMDSS0nU2RmVc7LSHnwhflcvjV3mV2sHqSgM95mceJJhO+zqBfz
	ojtonUPQ4Y0jGAz5pk6DHbb+GDt2JsNAYnjJAPhzIskaibRyLVNJfd2q9gLvWuD3pWNs/C
	dGRdBpU0kdXftwlF7IPizk/lIuqqFZwbgg9jXpixsqDTXCti6Efsow/REGbeja82duZxj1
	6a8z3jEqi1cBIb1wIc+CkBaOCwIOSUiAPc1xi3p1x9hveBCchVnbtknWToESgNXi3JysmX
	usHWskLK8OGdC0q0FZ8VRYLDkAMwfPKhvdN80qMqn6mYPiePJyBmy3Q7G0iYfw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:21:04 +0100
Message-Id: <DNB8H4KNHUHY.2CKK3COCUWQXK@bootlin.com>
Subject: Re: [docs] [PATCH 01/18] ref-manual/layers.rst: add document
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <richard.purdie@linuxfoundation.org>, <docs@lists.yoctoproject.org>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
 <20261202-layer-conf-changes-v1-1-da34d4c770c6@bootlin.com>
 <9727e5083660211b7fa5b17ae02ae26acc93db81.camel@linuxfoundation.org>
In-Reply-To: <9727e5083660211b7fa5b17ae02ae26acc93db81.camel@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 16:21:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10918

On Wed Dec 2, 2026 at 6:30 PM CET, Richard Purdie via docs wrote:
> On Wed, 2026-12-02 at 15:55 +0100, Antonin Godard via docs wrote:
>> +
>> +At a minimum, this file should contain the following variable assignmen=
ts::
>> +
>> +=C2=A0=C2=A0 LAYERNAME =3D "meta-example"
>> +=C2=A0=C2=A0 LAYERVERSION =3D "1"
>> +=C2=A0=C2=A0 LAYERDEPENDS =3D "oe-core ..."
>> +=C2=A0=C2=A0 LAYERSERIES_COMPAT =3D "garburn"
>
>
> Technically, you don't need LAYERVERSION since it defaults to 1. It
> depends whether this is what is the actual minimal or recommended...
>
>
>> +See each variable's definition in the :doc:`variable glossary
>> +</ref-manual/variables>` for more information.
>> +
>> +In addition to these variables:
>> +
>> +-=C2=A0 Only the variable prefixes listed in :term:`LAYER_PASSTHROUGH_V=
ARS_PREFIXES`
>> +=C2=A0=C2=A0 are allowed to be set from the :ref:`structure-conf-layer.=
conf` file. The
>> +=C2=A0=C2=A0 :term:`OpenEmbedded-Core (OE-Core)` layer sets this variab=
le.
>> +
>> +=C2=A0=C2=A0 .. note::
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 While not recommended, a layer can overr=
ide the
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` =
variable to allow other variables
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to be set from the :ref:`structure-conf-=
layer.conf` file.
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 This layer must set *the entire list* of=
 prefixes with a regular ``=3D``
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 assignment. It also must be the first on=
e setting the
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` =
variable in the :term:`BBLAYERS`
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 list. As a consequence, any other statem=
ent made by another layer setting
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 or appending the :term:`LAYER_PASSTHROUG=
H_VARS_PREFIXES` variable is
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ignored.
>
> I'd like to suggest people use +=3D on the values. This makes it clearer
> to people it will get appended.

You mean +=3D on the values of the variables listed in here? For example:

 IMAGE_CLASSES +=3D "..."

Or doing LAYER_PASSTHROUGH_VARS_PREFIXES +=3D "..."? (I thought this wasn't
possible though).

>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 If setting a global variable is required=
, it is recommended to do so from
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 a distro :term:`configuration file` or f=
rom a :term:`configuration
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fragment`.
>> +
>> +=C2=A0=C2=A0 .. warning::
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Any other variables set in this file wil=
l have no effect! To set a
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 variable from a layer configuration file=
, which only affects the scope of
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the :term:`metadata` part of the layer, =
see the
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 :ref:`structure-conf-layervars.conf` fil=
e definition.
>> +
>> +-=C2=A0 The :ref:`addpylib <bitbake-user-manual/bitbake-user-manual-met=
adata:Extending
>> +=C2=A0=C2=A0 Python Library Code>` directive can be used to make an int=
ernal Python
>> +=C2=A0=C2=A0 library available to the :term:`metadata`.
>> +
>> +.. _structure-conf-layervars.conf:
>> +
>> +``conf/layervars.conf``
>> +-----------------------
>> +
>> +The :ref:`structure-conf-layervars.conf` is, like
>> +:ref:`structure-conf-layer.conf`, part of the layer's ``conf/`` directo=
ry, and
>> +can contain variable assignments. Those assignments only affect the
>> +:term:`metadata` part of the layer itself *without affecting the global=
 scope*.
>> +
>> +For example, if a layer provides a global :doc:`class </ref-manual/clas=
ses>`,
>> +but this class only makes sense for the recipes part of the layer, then=
 one
>> +could write the following in :ref:`structure-conf-layervars.conf`::
>> +
>> +=C2=A0=C2=A0 INHERIT +=3D "myclass"
>> +
>> +This class would be inherited only by the recipes part of the layer con=
taining
>> +the file, but other recipes *not* part of the layer would not inherit t=
hat
>> +class.
>
> Should we note it does not apply to bbappend files?

I can add that,yes

>> +Layer Metadata
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +A layer can contain various forms of :term:`metadata`. The aim of this =
section
>> +is not to explain what each of these types of :term:`metadata` do, but =
rather
>> +enumerate and link to each part of the documentation associated with th=
em:
>> +
>> +-=C2=A0 Recipes: see the :ref:`bitbake-user-manual/bitbake-user-manual-=
intro:Recipes`
>> +=C2=A0=C2=A0 section for more information.
>> +
>> +-=C2=A0 Append files (bbappends): see the :ref:`bitbake:append-bbappend=
-files`
>> +=C2=A0=C2=A0 section for information.
>> +
>> +-=C2=A0 Configuration files:
>> +
>> +=C2=A0=C2=A0 -=C2=A0 Machine configuration files, see the :ref:`bsp-man=
ual/bsp:Hardware
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Configuration Options` section for more =
information.
>> +
>> +=C2=A0=C2=A0 -=C2=A0 Distro configuration files, see the :doc:`/dev-man=
ual/custom-distribution`
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 section for more information.
>> +
>> +=C2=A0=C2=A0 -=C2=A0 Configuration Fragments: see the :doc:`/dev-manual=
/creating-fragments`
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 section for more information.
>> +
>> +-=C2=A0 :doc:`classes </ref-manual/classes>`: expected to be found by
>> +=C2=A0=C2=A0 :term:`BitBake` in any of the ``classes/``, ``classes-glob=
al/``, and
>> +=C2=A0=C2=A0 ``classes-recipe/`` directories at the root of the layer.
>> +
>> +=C2=A0=C2=A0 See the :doc:`/ref-manual/classes` section for more inform=
ation on classes.
>> +
>> +-=C2=A0 Internal Python libraries: see the
>> +=C2=A0=C2=A0 :ref:`bitbake-user-manual/bitbake-user-manual-metadata:Ext=
ending
>> +=C2=A0=C2=A0 Python Library Code` section for more information.
>> +
>> +Additional Information on Layers
>> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> +
>> +The BitBake User Manual contains additional information on layers which=
 can be
>> +found here:
>> +
>> +-=C2=A0 :ref:`bitbake-user-manual/bitbake-user-manual-execution:Locatin=
g and Parsing Recipes`.
>> +-=C2=A0 :ref:`bitbake-user-manual/bitbake-user-manual-execution:Dynamic=
 Recipes and Append Files`.
>> +-=C2=A0 :ref:`bitbake-user-manual/bitbake-user-manual-execution:Parsing=
 Order And Priorities`.
>
> Should we recommend yocto-check-layer here somewhere?

Sure, I can cross-link to the dev-manual from there actually.

Thanks,
Antonin
