Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097976;
	b=gsEWqKubit6AAXmQHGHf9VXiRyD7hMYarMqVuF91DbJgcvFTH5z7lJJZpcSxEqXHT/DF
	 u9Z2ZWUentQ8FW4HWrDvJrWzWGaTl+uM17ewWxpJugVOOWIz11Hwi42SU48OjnwBk1wX4
	 W/M9LmoDi8yPtOSZH3eP9mp0O9j1OdRg+nWwUNdeJqAwSBuvX0Yy2Jo/I4kSb5FPNfoGK
	 OkgjD7p6YHduy2gmer7eV3PHLMW0LIKW402gx6CQ+1770RsijUKwV/dy92gFijR0bmLYW
	 TLuSvY2PFkSEWSIiN+TUBybodlITTfGeXUDhdgF5YacmX5oiFQ32IEYUjnPkmsndfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n+nwUx68b/8IdHxv1fL5lbj8dbgtyv4WD+9Iqb/1C7E=;
	b=KiABuYjXahhRCPS9w4zPPu83r56yVpv7hJk0rsOtUxOA1p662mqxR89Onlvz0DeL06Ku
	 v1SwcSsyYLHx6iuH0jg1oWQNad8dFKyI2+6MkE/ofY4afDfK/ypdaAqxLe5+KpOvwi9ek
	 k5Q5Z0KoIH+6nOA7jfC43RqpW3f++pxwaJPOnYV66lt1CaOZX5iJ4aQghMWjYP5MyDvdh
	 5o10om6vcEN+bkU6cw8SP4P2nDM6siWQFySof+7aJHADo1EE/apdGN1CMkIv8Oe8Vp9aQ
	 wkSTjcKiZaZsepFYqDTcGM1EZM6FDZnwKomklmKE3SSsViEUOErsM9c2OAq9k2ravyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKM1YqY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EE1606A31A;
	Thu, 24 Dec 2026 07:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKM1YqY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B195C1F000D9;
	Thu, 24 Dec 2026 07:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097976;
	bh=n+nwUx68b/8IdHxv1fL5lbj8dbgtyv4WD+9Iqb/1C7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CKM1YqY6KiaSQunH3zvku4XkETZf6C3QGOGNFj6lnDthNaOAusDVt/tY2yxttqaTJ
	 Muz0D7mO/ZfE7/eapyiip20XBzPHq1s/wOjrVSBW9FW5csaO8TBsbz7cbvk+Wz76w1
	 8akwBMmPSkDw4QeWGqBaG4lgL6aEFMiU/kL1bWZNruP5h9xGIkJK/H0D0w04O5rgAi
	 jpBRQqKmKKRFTRpimHuU6cw8PMv5d76/HryHFYBOxOAGQjMu2e3PsCkTcyH+XYRY/f
	 ChNbWWfCk8ls5NXpATD1LGit3CundF60+gXhTSVuIEcCeOzW6TTpzHsDaH3RWZC+JQ
	 /ZnQcNUevmo7Q==
Message-ID: <sashiko-outbox-287014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 07:39:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: bcmbca-pmb: avoid passing mfd_cell arrays via
  of_device_id.data
--

commit 064547781111ba042cc6499182546cc731971126
Author: Ho Jie Feng <hjf3108@gmail.com>

mfd: bcmbca-pmb: Add BCM47622 support

This commit adds BCM47622 support to the BCMBCA PMC3 PMB MFD driver by
moving the MFD cell arrays into match data structures and adding a
brcm,bcm47622-pmb match entry.

> diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
> index c49bf3de8d481..f25b6b8bfc2d8 100644
> --- a/drivers/mfd/bcmbca_pmc3_pmb.c
> +++ b/drivers/mfd/bcmbca_pmc3_pmb.c

[ ... ]

> +struct bcmbca_pmb_data {
> +	const struct mfd_cell *cells;
> +	unsigned int num_cells;
> +};
> +
> +static const struct bcmbca_pmb_data bcm6846_pmb_data =3D {
> +	.cells =3D bcm6846_pmb_cells,
> +	.num_cells =3D ARRAY_SIZE(bcm6846_pmb_cells),
> +};
> +
> +static const struct bcmbca_pmb_data bcm47622_pmb_data =3D {
> +	.cells =3D bcm47622_pmb_cells,
> +	.num_cells =3D ARRAY_SIZE(bcm47622_pmb_cells),
> +};

[ ... ]

>  static const struct of_device_id bcmbca_pmb_match[] =3D {
> -	{ .compatible =3D "brcm,bcm6846-pmb" },
> +	{ .compatible =3D "brcm,bcm47622-pmb", .data =3D &bcm47622_pmb_data },
> +	{ .compatible =3D "brcm,bcm6846-pmb", .data =3D &bcm6846_pmb_data },
>  	{ }
>  };

[Severity: Low]
In new MFD code, child platform data such as mfd_cell arrays is preferred
not to be passed through of_device_id.data.  Should bcmbca_pmb_match[]
instead store a chip ID enum or integer in .data and select
bcm6846_pmb_cells or bcm47622_pmb_cells via a switch statement in
bcmbca_pmb_probe()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073316.2856=
01-1-hjf3108@gmail.com?part=3D2
