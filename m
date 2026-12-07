Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13643.1796639898154234785
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 02:38:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=poqmpP5T;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3C6C7C000AC
	for <docs@lists.yoctoproject.org>; Mon,  7 Dec 2026 10:38:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1F1EC602E2;
	Mon,  7 Dec 2026 10:38:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA6AD11EA0A6D;
	Mon, 07 Dec 2026 11:38:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796639894; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JWAz5q8jYMHNLYrgkIiw3j8+jd3Nyn7kDvtp/WJZVys=;
	b=poqmpP5TmlmLmw7BLTkSJQSqtGNYrvOTdIQ8yUaseAuPfL4sCua5Oz5nWdPRccesNyE3JY
	NCCB+3I0zOU5ohJqZkGpjsPIAR8SNr0DWI/v/ZHkjvZoFtQypxJxdP2k1fdUw8lgShdArr
	CpqBp7HEvHB0hHWVSnKAyIaWJFPXmXPZKPkzsxFNFAoHPMtmUqEQroM8mXvH5ySotcBMV8
	Fo+wkpQdZ5Xy0rU9kPdAe0HkIgmto28QZo7Khlo3HcEqPAbJR5fFh/vzqIGXPPqLh1ZlOd
	LZClM5WGVRdp8sQ2f57eBSLzVyiMLwXgykhYU4GTMwoMr7ojKsVguhaa536Dbw==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Petazzonni <thomas.petazzoni@bootlin.com>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v2] ref-manual/layers.rst: add document
Date: Mon,  7 Dec 2026 11:32:54 +0100
Message-ID: <20261207103427.85557-1-antonin.godard@bootlin.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202-layer-conf-changes-v1-1-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-1-da34d4c770c6@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 10:38:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10927

This document aims to hold basic, but concept information about what a
layer is and how it is supposed to be organized.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v2:
- note that variables allowed to be set from layer.conf should most likel=
y be
  appended
- note that layervars.conf does not affect bbappend files
- add more links to docs on layers at the end of the document
---
 documentation/ref-manual/index.rst  |   1 +
 documentation/ref-manual/layers.rst | 168 ++++++++++++++++++++++++++++
 2 files changed, 169 insertions(+)
 create mode 100644 documentation/ref-manual/layers.rst

diff --git a/documentation/ref-manual/index.rst b/documentation/ref-manua=
l/index.rst
index 6f02b0fc9..c0dbbe457 100644
--- a/documentation/ref-manual/index.rst
+++ b/documentation/ref-manual/index.rst
@@ -15,6 +15,7 @@ Yocto Project Reference Manual
    terms
    release-process
    structure
+   layers
    classes
    tasks
    library-functions
diff --git a/documentation/ref-manual/layers.rst b/documentation/ref-manu=
al/layers.rst
new file mode 100644
index 000000000..58cb7b872
--- /dev/null
+++ b/documentation/ref-manual/layers.rst
@@ -0,0 +1,168 @@
+.. SPDX-License-Identifier: CC-BY-SA-2.0-UK
+
+******
+Layers
+******
+
+This section of the Yocto Project Reference Manual contains reference
+documentation about :term:`Layers <layer>`, a core component of the
+:term:`OpenEmbedded Build System`.
+
+Layer Configuration Files
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+
+A :term:`layer` is a collection of :term:`metadata`, which can be
+:term:`configuration files <Configuration File>`, :doc:`classes
+</ref-manual/classes>`, recipes, bbappends, or :term:`configuration frag=
ments
+<Configuration Fragment>`.
+
+This collection is represented as a directory, and its structure should =
at a
+minimum contain a ``conf/`` directory and a ``layer.conf`` configuration
+file:
+
+.. code-block:: text
+
+   meta-foo/
+   =E2=94=94=E2=94=80=E2=94=80 conf/
+       =E2=94=94=E2=94=80=E2=94=80 layer.conf
+
+A :term:`layer` directory name is prefixed with ``meta-`` by convention,=
 such as
+``meta-example`` in the snippet above.
+
+.. _structure-conf-layer.conf:
+
+``conf/layer.conf``
+-------------------
+
+The :ref:`structure-conf-layer.conf` file is what :term:`BitBake` looks =
for when
+a :term:`layer` is included in the :ref:`structure-build-conf-bblayers.c=
onf`
+file (located in the :term:`Build Directory`). It declares basic informa=
tion
+about the layer and its dependencies.
+
+At a minimum, this file should contain the following variable assignment=
s::
+
+   LAYERNAME =3D "meta-example"
+   LAYERVERSION =3D "1"
+   LAYERDEPENDS =3D "oe-core ..."
+   LAYERSERIES_COMPAT =3D "garburn"
+
+See each variable's definition in the :doc:`variable glossary
+</ref-manual/variables>` for more information.
+
+In addition to these variables:
+
+-  Only the variables prefixed with the prefixes listed in
+   :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` are allowed to be set from th=
e
+   :ref:`structure-conf-layer.conf` file. The :term:`OpenEmbedded-Core
+   (OE-Core)` layer sets this variable.
+
+   Except for the four variables listed above, it is recommended to appe=
nd (with
+   ``+=3D``) to these variables, as more than one layer may need to modi=
fy their
+   values.
+
+   .. note::
+
+      While not recommended, a layer can override the
+      :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` variable to allow other va=
riables
+      to be set from the :ref:`structure-conf-layer.conf` file.
+
+      This layer must set *the entire list* of prefixes with a regular `=
`=3D``
+      assignment. It also must be the first one setting the
+      :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` variable in the :term:`BBL=
AYERS`
+      list. As a consequence, any other statement made by another layer =
setting
+      or appending the :term:`LAYER_PASSTHROUGH_VARS_PREFIXES` variable =
is
+      ignored.
+
+      If setting a global variable is required, it is recommended to do =
so from
+      a distro :term:`configuration file` or from a :term:`configuration
+      fragment`.
+
+   .. warning::
+
+      Any other variables set in this file will have no effect! To set a
+      variable from a layer configuration file, which only affects the s=
cope of
+      the :term:`metadata` part of the layer, see the
+      :ref:`structure-conf-layervars.conf` file definition.
+
+-  The :ref:`addpylib <bitbake-user-manual/bitbake-user-manual-metadata:=
Extending
+   Python Library Code>` directive can be used to make an internal Pytho=
n
+   library available to the :term:`metadata`.
+
+.. _structure-conf-layervars.conf:
+
+``conf/layervars.conf``
+-----------------------
+
+The :ref:`structure-conf-layervars.conf` is, like
+:ref:`structure-conf-layer.conf`, part of the layer's ``conf/`` director=
y, and
+can contain variable assignments. Those assignments only affect the
+:term:`recipes <Recipe>` part of the layer itself *without affecting the=
 global
+scope*.
+
+.. warning::
+
+   These assignments only affect the recipes part of the layer, not the =
append
+   files (``bbappend``) that are also part of the layer.
+
+For example, if a layer provides a global :doc:`class </ref-manual/class=
es>`,
+but this class only makes sense for the recipes part of the layer, then =
one
+could write the following in :ref:`structure-conf-layervars.conf`::
+
+   INHERIT +=3D "myclass"
+
+This class would be inherited only by the recipes part of the layer cont=
aining
+the file, but other recipes *not* part of the layer would not inherit th=
at
+class.
+
+Layer Metadata
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+A layer can contain various forms of :term:`metadata`. The aim of this s=
ection
+is not to explain what each of these types of :term:`metadata` do, but r=
ather
+enumerate and link to each part of the documentation associated with the=
m:
+
+-  Recipes: see the :ref:`bitbake-user-manual/bitbake-user-manual-intro:=
Recipes`
+   section for more information.
+
+-  Append files (bbappends): see the :ref:`bitbake:append-bbappend-files=
`
+   section for information.
+
+-  Configuration files:
+
+   -  Machine configuration files, see the :ref:`bsp-manual/bsp:Hardware
+      Configuration Options` section for more information.
+
+   -  Distro configuration files, see the :doc:`/dev-manual/custom-distr=
ibution`
+      section for more information.
+
+   -  Configuration Fragments: see the :doc:`/dev-manual/creating-fragme=
nts`
+      section for more information.
+
+-  :doc:`classes </ref-manual/classes>`: expected to be found by
+   :term:`BitBake` in any of the ``classes/``, ``classes-global/``, and
+   ``classes-recipe/`` directories at the root of the layer.
+
+   See the :doc:`/ref-manual/classes` section for more information on cl=
asses.
+
+-  Internal Python libraries: see the
+   :ref:`bitbake-user-manual/bitbake-user-manual-metadata:Extending
+   Python Library Code` section for more information.
+
+Additional Information on Layers
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+
+The BitBake User Manual contains additional information on layers which =
can be
+found here:
+
+-  :ref:`bitbake-user-manual/bitbake-user-manual-execution:Locating and =
Parsing Recipes`
+-  :ref:`bitbake-user-manual/bitbake-user-manual-execution:Dynamic Recip=
es and Append Files`
+-  :ref:`bitbake-user-manual/bitbake-user-manual-execution:Parsing Order=
 And Priorities`
+
+The Yocto Project Development Tasks Manual also contains additional info=
rmation
+on layers:
+
+-  :ref:`dev-manual/layers:Understanding and Creating Layers`
+-  :ref:`dev-manual/layers:Making Sure Your Layer is Compatible With Yoc=
to Project`
+
+Layers can also be cloned and automatically setup with ``bitbake-setup``=
: see the
+:doc:`bitbake:bitbake-user-manual/bitbake-user-manual-environment-setup`=
.
