Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402582;
	b=E926ATRQf7Cg9n0UW71FzRlSSsTMY13vVG68Df2e1wQIoxnGgB0h0wH09CKJxl8BY2JW
	 bN0CZRoc7VXaeyRkNXgferTS7Qz/8KPaY4t5anKGOIPcyKtPkcckoVqYZP+s2t0Xz9RU+
	 KuWnl8yRRSBekDYTi9MC8OA4MH/cJzOvxYd6NPKIkQNaGJ7yprkpsvgbiHOHppa2BCD25
	 lLB8T2mfITxUUgNX2ZQI+OiQqgZhJZTem/HbF3344oEDe6DDJLW0MzqOtuuipjKxXZLCh
	 jQbWpoFrj+FSxJ4tlU6Uqwajo5v7x5yYGZWb90Z47vTn4sjobnmMzbrnBKn3/z3SHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=sB+9sn6fwN9kkcQA/B0g0VHrwiNVXrc96YtyFo/GAK4=;
	b=GS2GT+MJzz7YYN3Sv+ZEQ3UrU91Tjc/laGNiYOFHwVpkbwrz7b8hNOauMMi8QFIwdDbf
	 zSh1cMVwJk8Jlp6bRAtolY9RXdcpxlGPK4mPAcOrSKRm8a+C5RrLVaaL/rV7p/kMIVMpK
	 Xy4kfZdpS8C+vU8t1YYIJbJoCuZOruDT/gxkfzLhxE8+MqJtoOMFaY6g7Y/s8LsGgnfRk
	 FNQcZ7bxcJkyW0Fbar7MLDHLD/Ew7pPcQmzZE2WuG6arP3Z9blXt4HaRmIlj47R20lsYW
	 lOFlphJ0KahSW4ngvZdW/McRTyL0/vN6hZqa/RD74vTaigSbeRj4T8rPFu+Lk/IEK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=X4YyUPiJ;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1280606A32C
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 16:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1280606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=X4YyUPiJ
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id CE5B1240106
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 17:42:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796402578;
	bh=sB+9sn6fwN9kkcQA/B0g0VHrwiNVXrc96YtyFo/GAK4=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=X4YyUPiJdllnM2uzA9l347+aO4MMm7KNUh9rgYZmVYq8gcIql8XtUTu3I4Oda8Bs/
	 nG4LLZvmWN73AbODBa2VNB7mUipqBRkx7+p9f5IlC+Zer+Yh7sFOTwbL7yQL1bkVoG
	 8uW6UogAWG3YZ9B/BGFuCxGBG7YWhhtAL3RpY/KjtgPSs4uZaiv0EOPtm1u/iDqO4g
	 g8nplbSH3LJXEHjJF43ICCW0IecKDdjc7C8yhhRzIpXqFtcou+//x36J6NJsXVAJcj
	 rVn7dL7Dhpoilj//OJ39PWIlxsSRxVuge08dYx6cSrYuRB6r/Q+R6/f7d6Z5fp2+1j
	 5ebG+jLZxzOuA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgy3P6Grhz9rxK;
	Fri,  4 Dec 2026 17:42:57 +0100 (CET)
Message-ID: <b4dd895f6c5495a2e932f81017a616a879373e85.camel@posteo.de>
Subject: Re: [PATCH 1/2] rust: hwmon: add hwmon abstractions
From: Markus Probst <markus.probst@posteo.de>
To: skxby <2374604267@qq.com>, Guenter Roeck <linux@roeck-us.net>
Cc: Donjuanplatinum <donplat@barrensea.org>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 16:42:58 +0000
In-Reply-To: <tencent_95E7F9B5CE294CA4027A0CD4C550B454050A@qq.com>
References: <179213545522.40444.8748988877722946371@qq.com>
	 <tencent_95E7F9B5CE294CA4027A0CD4C550B454050A@qq.com>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-LYWlKl6A/LvMLMn7wCPR"
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-LYWlKl6A/LvMLMn7wCPR
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-10-16 at 15:24 +0800, skxby wrote:
> > > From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 200=
1
> From: skxby <2374604267@qq.com>
> Date: Fri, 16 Oct 2026 15:12:27 +0800
> Subject: [PATCH 1/2] rust: hwmon: add hwmon abstractions
>=20
> Add Rust abstractions for the hwmon subsystem.
>=20
> The main type is Registration<T>, which owns and pins its inner state,
> registers the hwmon device, and unregisters it on drop. A Driver trait
> provides callbacks for the temperature and chip attribute families; the
> chip callbacks are optional, following the existing #[vtable] idiom used
> by other subsystems. Channel configuration masks are derived from the
> modeled attribute enums.
>=20
> This is a rework of the abstraction proposed in the RFC "rust: hwmon:
> add basic hwmon abstractions" [1], brought up to the current rust tree:
> registration does not use devm, the sensor type enumeration covers the
> chip family in addition to the temperature family, and the resource is
> released explicitly on the registration error path.
>=20
> [1] https://lore.kernel.org/all/20260512155747.10136-1-donplat@barrensea.=
org/
>=20
> Signed-off-by: skxby <2374604267@qq.com>
> ---
> =C2=A0rust/bindings/bindings_helper.h |   1 +
> =C2=A0rust/kernel/hwmon.rs            | 491 +++++++++++++++++++++++++++++=
+++
> =C2=A0rust/kernel/lib.rs              |   2 +
> =C2=A03 files changed, 494 insertions(+)
> =C2=A0create mode 100644 rust/kernel/hwmon.rs
>=20
please add me to CC.

Also, you mentioned "v2 is being finalized" almost 2 months ago [1]. I
haven't found it on the LKML. If it has been sent, please link me to
it.

You should also add an entry to the MAINTAINERS file in this patch.

Thanks
- Markus Probst

[1]
https://lore.kernel.org/all/tencent_3A4DA800AA0FC8C76CB748048FFA0DCC210A@qq=
.com/

--=-LYWlKl6A/LvMLMn7wCPR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsS7YMbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPS2tAP/1ynJHiYCWViaxcO2fdR
k6WGv5oUcM7SO2QNsdUMokVTBXmNOlVZpB1PRxy1GGy20Ymw5GRMjpc5oY4fFw+5
L6mchoooXIwW70lHPZnMcV3e10o4HeytSnyk13IhkCmnKDyqizBFkbEdCgcmechZ
mngVS/+ApGO09XBJCoIE3yv63mCgRYgxlPR4oHfbDl1Sx/vbg2mkSByXwsvenIJG
mmzN4+b2I1AZcg6VpJyJ9NuwRxxU2zJptbEXPGgz8Id4ZwkYWHOmJV+hut7uCJXq
dxvuOozDnodgszFIGMnyf/9KQvHM82djWQVJoDokuXagzIWQJVr2WUsNx8KrJ9iP
JRz+9j4ADtMyp0CAlA5AHo+Poxzez4ynsTUGgQd4jVorw9KKEGQk6njMB2RF6dL/
PDU+T4MXcS9T4U9PsVco4LTklQPYW0T8d3JAoV3fg+tQniGMhs+iZETEkmgtzpLL
cAN61Pq/2IUoq5Rk8giXGQRmE6sO7YL3bVGkl3FBCp+HBL4FMB73rgTZh0Ya26A+
/z2G1EjoSbUlTJGDSoXQJEYio5UJEnrw0pKzTEMuZ5dtwlOkKtIusQ2hrejhy8Uk
lgdkN0+YkYJguexA3QnguN49lewR2QEY37pxgvjax6U4vCafoUNoPWEaEZM5dzwr
RvI3T28g8sOoPlu0TqdhVpIA
=E2vF
-----END PGP SIGNATURE-----

--=-LYWlKl6A/LvMLMn7wCPR--
