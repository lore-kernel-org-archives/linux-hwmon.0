Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193763;
	b=Lj3PiNVPxFgAld1uKEXO48rMSZUwuTfUMgfx+UNjKDHBdq2P6f6GfmbdfZ2bLRmHZit3
	 iRRsWDQnt+wlNMd5q0pVJZw4Mf5vg439DL7GPUctzbEO865O5Ngombm+SSaBiE4ZRZaRG
	 4mSVCuEQDRKnLaC8y/IazoYMoeZ/4RS/Nh9N9woEr7pzeczxutqG1UTmQeAK/OgIztkwx
	 6vt8nK9btvVTUxAJtBsd5XP25uzZCbfw7jWTkSzhnTP7a7NffUZFytSwC+Un4orUrceUg
	 2CwO2QJFe7olDwggSPuPrGYRDIw10QG7X9zlgpS9QGL7g6IIehWjfScLPmoHi3K2wuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=acnKnz4Ba8B5KDbLtRLTN+m866d4uvb7jtn3wp5Pp2c=;
	b=5VelHyWcDbYFxR5bOmoZP/+3Vh4+sbr8k7kUPH6nPD88BxDuJdI5EA2GhKB0LeX+7cfU
	 uNo++cZtqqza9vXGlCzW9bZhf5KZrd9gc4Q72RSoSO/ISA082A/4JiLEp25jLXbW/PLfs
	 cpn/ceCpsVKLpYZyB6ABD6qXtvgC7MMSL5RmLNLlGEoA4Ur2t4lnwfJETYxOeiNowyNZG
	 ehn+cyewvPUw1aEHomzUOOg05TPvs9NYcky7/CJDFKMQ5+ACYhBC2eGrLalLWYKNfi6p0
	 XAfL8A24ZYprG2S2TM+bCDCeeIGKTcb3cvjcnNU0BR7EcYXTJ54Y/X/o+sKBwhAXPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkOZE7Gc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC487606A31D;
	Sun, 13 Dec 2026 20:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkOZE7Gc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAC01F00936;
	Sun, 13 Dec 2026 20:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193763;
	bh=acnKnz4Ba8B5KDbLtRLTN+m866d4uvb7jtn3wp5Pp2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nkOZE7Gczm1s4kLBcGE7l+/fMSng/q9V7BxLf+gB24GJBQ8pVBVFrsOoT4baYs05N
	 /sLg6jbah018qcuXHyMRj0iI3mtVyVZp7LGqLdLTxEM/bDLvdR1Jq6wo9FslxWXjlz
	 DKEG9kR9M6SgaJGOrFgWhxPto8BrVzIc8oJswkfnVGHr34yksPVMHYpCiOvELgmcnS
	 W9tWVQVQuoZ371bpywS5KmaMACn4dKdcfmKyvv+AFPDgQZ4r9rz5qFqjKe1bYSNXcu
	 iT96Gdao5iEkOBBaPsWKv+pA+1Ur7gHze9YEnN04ZOSrtBx2QokQmHNfpqhXv/htvu
	 rL5tSR+AfvhPw==
Message-ID: <sashiko-outbox-267216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] hwmon: pmbus/mpq8785: Add support for MPS
 mpq8645 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213201746.4057929-3-dghosh@juniper.net>
References: <20261213201746.4057929-1-dghosh@juniper.net>
 <20261213201746.4057929-3-dghosh@juniper.net>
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
Date: Sun, 13 Dec 2026 20:29:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: mpq8785: unverified MPQ8645P limit scaling in
  mpq8785_probe()
--

commit 749cbfa71049b23ba318036fbe85a7b1ba3a7ba1
Author: Debjit Ghosh <debjit.ghosh@hpe.com>

hwmon: pmbus/mpq8785: Add support for MPS mpq8645 device

This commit adds support for the MPS MPQ8645P PMBus buck converter to
the mpq8785 driver, along with Kconfig and documentation updates.

> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290a..6fdeb1d1be608 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c

[ ... ]

> @@ -148,6 +151,7 @@ static int mpq8785_probe(struct i2c_client *client)
>  	case mpm3695:
>  	case mpm3695_25:
>  	case mpm82504:
> +	case mpq8645p:
>  		info->format[PSC_VOLTAGE_OUT] =3D direct;
>  		info->m[PSC_VOLTAGE_OUT] =3D 8;
>  		info->b[PSC_VOLTAGE_OUT] =3D 0;

[Severity: Medium]
As reported by Guenter Roeck on v2 [1], do the MPQ8645P VIN and IOUT
limit registers use the same direct-mode scaling as telemetry?

mpq8785_probe() copies mpq8785_info for mpq8645p, inheriting its
PSC_VOLTAGE_IN and PSC_CURRENT_OUT coefficients, with
mpm82504_read_word_data() passing non-temperature registers through
unchanged and write_word_data left NULL.

Because pmbus_core applies the same per-class coefficients to telemetry
and limit registers, a different limit resolution (as on mpq8785) would
make sysfs reads report wrong thresholds and writes program mis-scaled
over-voltage or over-current protection limits.

Could this be verified against the MPQ8645P datasheet to confirm
whether limit and telemetry registers share the same scaling or require
custom read_word_data/write_word_data conversion?

[1] https://lore.kernel.org/r/ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us=
.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213201746.4057=
929-1-dghosh@juniper.net?part=3D2
