Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859896;
	b=v7BPQNWWskBtOqPWno/tWk22YaV4Vcx/W9okIpbDl55eAqwEKzOkCD3kZIp5WymHRPOb
	 oua6uVdv7f/NNdf39jzcmhbZ4ZQkWxXjbDCZO7umPa8REcpEWieLeOBARNEEHSSBycTwZ
	 N9u/RisnEQ/WxKSB3BzFShx7JSpSzry6+lo5UB7yrXLMzUAyWi+m3HJL+645tAeyHgdgL
	 m/eHZvI7Yb28OUCfWmX4zW9Uo1+dBEb4zYU9m9B3gS1GBnhfolWFMQ7knu14D+NRv3W0N
	 f5JwOc767k5tPRFtqYP7zqQYjROtWbBxycm/leqLQYdN94MhZy6UneBKInPKNFGi4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oTkn+aJAZe+4KG13PkiXeH3VM1ujLW5BX99iZYbn7RY=;
	b=R5y9it6OLm/EjaaQkBAaTY+UiijRd6o/TO03ZzxB+mEReaSC2gCVS5EuC6t4AT2+wTC4
	 mHesadcr1gBAoMUMJzDoZJsEOa35T4pJBSfNeK7AYaNuUEKY9emwnQ6dQ9S+ZFLcYB1wA
	 3ORB/igvSKCMiMJD1GlkBIVDrEp2AFOXe9rk9A8dOqPnhUZ+966NR5wB8pGOAoq0GIzhi
	 HIW7IVLxTmy36MX5jlDNgne3Lx7mI86pNS0kb9gMCPDnocEJRy2EjQ82vS1Q+VUgQhNhd
	 2cyOHpJdrchDgGkgauRx/6XJKE3LAL/5jodu7UEWKPu19DFIgp/c929Rv+b/cY89heA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/UCXk2i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3AB606A323;
	Wed,  9 Dec 2026 23:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/UCXk2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2836B1F0092B;
	Wed,  9 Dec 2026 23:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859896;
	bh=oTkn+aJAZe+4KG13PkiXeH3VM1ujLW5BX99iZYbn7RY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/UCXk2irz2ZueWGmiGQbKYkeFXPfPrtLZIELyXog/6GqyHOnT/yM2pO0CC2FgsD5
	 RGEw0ONqLQ+fY5DG+dSe2w1GV+1znaH2c4lQKm4VTp69hP0ZtL20UdaO/P5iS9AU+2
	 DAEvDqHhzSi/+nkVk/xkQWeshwOsaX+9ayzBwnDHMfzaHF7n4XJR/5pbeXSK41Kpj0
	 I70uPsWH8J1T4Otwh5YrGRXYpzw/uZyh8tAhkshyCQMex3ztoqU7ubvJkvXGZzFaSF
	 NBuHhLoh3K3JkEVExQ81fxfFiY0K42BeJgkKXrprgnvgev8wSg29wfElZ+Swg+mklF
	 C8ACXqqYcg/oQ==
Message-ID: <sashiko-outbox-259868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209233013.3461244-2-dghosh@juniper.net>
References: <20261209233013.3461244-1-dghosh@juniper.net>
 <20261209233013.3461244-2-dghosh@juniper.net>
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
Date: Wed, 09 Dec 2026 23:44:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: mpq8785 driver patch precedes its dt-bindings patch in
  series
--

commit d5a0feda5efafe1153f1cf6df01c3e024703a858
Author: Debjit Ghosh <debjit.ghosh@hpe.com>

hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device

This commit adds support for the MPS MPQ8645P synchronous buck converter to
the mpq8785 PMBus driver, including its I2C and OF match entries, Kconfig
help text, and hwmon documentation.

> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290a..6fdeb1d1be608 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c

[ ... ]

> @@ -122,6 +124,7 @@ static const struct of_device_id __maybe_unused mpq87=
85_of_match[] =3D {
>  	{ .compatible =3D "mps,mpm3695", .data =3D (void *)mpm3695 },
>  	{ .compatible =3D "mps,mpm3695-25", .data =3D (void *)mpm3695_25 },
>  	{ .compatible =3D "mps,mpm82504", .data =3D (void *)mpm82504 },
> +	{ .compatible =3D "mps,mpq8645p", .data =3D (void *)mpq8645p },
>  	{ .compatible =3D "mps,mpq8785", .data =3D (void *)mpq8785 },
>  	{}
>  };

[Severity: Low]
Should commit "dt-bindings: hwmon: Add mps,mpq8645p compatible" come before
this driver patch in the series?

Documentation/devicetree/bindings/submitting-patches.rst requires the bindi=
ng
documentation patch to precede the code implementing the binding.  With this
patch ordered first, running checkpatch --strict against it warns about the
undocumented compatible string "mps,mpq8645p".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209233013.3461=
244-1-dghosh@juniper.net?part=3D1
