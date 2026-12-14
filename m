Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259716;
	b=KwLEWk/EYQ26kkXkZqqKArW85ET7beBpNJ06/imVxXET/GUrB7pCyZnLeq91shxAgeXG
	 AXJIHLQMHmuLTmVi5YMa+bJ/xjpYZtJQt/UWgGZ7Teu5sVuhkYZ6+Th2dkXjZM+v0Vnkq
	 +uvrD+kIzKSYj2AZXUDuDFYZi8xPzWsuqKdObad4NgCnLytx9DQYBGEg30xmUOhAudyZ0
	 69ig+17AwjMfvyrem4PSizCDEe5pS6mt2GKShO8Ebpk4nyxwt/MH0ALNH2uQzKtth5sYA
	 R8AoYOOYhr1O1yI0AuqXyBseeg8ZP7+VA/BnvDajsYuP/MrOehpymShSGKwfEJcMxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZBGiPF1DSbudrFbcRd1yGLxTR3Q4KshdfSfJLonIATw=;
	b=puUlNapl56dmQqbOU6PBNoUV1mZbmOJwdG2QfkxYz5GRcQt/RU439Ax8abwF+K2B80A1
	 HuqLYlAHs2iCt8c8PK4ZT1ku2uWX6xSB6NhjuZE3pSWIiTfN3heUr6qUoTtWnVCwbW4Ax
	 yjtj76pMspob3mPUGMto4wCCLJvs859a8Jl3wn6w6hbjRJDGb5OHVw8S6j/trHcmdL4+0
	 g6SJl0DXhIteauTtOvulBR7lUJeHmkr3/v1LcsxG7zyd3oJZR7j2DdDnJKmA0OWAoiztP
	 wWXFWWO9AkShwNK3G84DDJNVBYp0pPUNi4kEA27LMk5m8n3ZnscPiSIBHsNA7BoYExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te2wMvK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDB5606A33A;
	Mon, 14 Dec 2026 14:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te2wMvK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B0A1F00936;
	Mon, 14 Dec 2026 14:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259715;
	bh=ZBGiPF1DSbudrFbcRd1yGLxTR3Q4KshdfSfJLonIATw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Te2wMvK9iGibm4mP5KHXwMQZF8ZTM9MhT9NmVwDcIfbl1yt6jhhoVNZMeZaVgtBA4
	 cB0+WXTH0vAeMkDYt7AgEc+r4sT3mTXWz2Yehb6KO92KJsAZUw/Y/P/FGwWOrl9SU7
	 4sBIuPmWc7k6U2Ushziulsj26yDGmV0iXX9lBv3dGztrNwaqdiOjBAEPis8Cm9ftKu
	 8ytixpKJ799PzH8zlzw9C75FEXe3/bfbScs4BaDS4BpehX8336B6R5Xe4//wxBpdER
	 xK9S5+31S3Sfx41bH/KU0fEIIKT1ks/qarQftzQdmjh/ViS5Zr88ryRyWodWjY6mYy
	 ZE1fCSX6fnYhw==
Message-ID: <sashiko-outbox-268765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/10] hwmon: (pmbus/lm25066) Do not scale telemetry
 with a don't care bit
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-2-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-2-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:48:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: Fixes trailer in lm25066 patch cites wrong commit
- [Low] hwmon: lm25066_alt_coeff() comment cites inapplicable LM5066Hx
--

commit a155f7b994975c2cdcc03cb231338985665fe53c
Author: Julien Panis (TI) <jpanis@baylibre.com>

> hwmon: (pmbus/lm25066) Do not scale telemetry with a don't care bit
>
> The current and power conversion coefficients are picked from bit 4 of
> DEVICE_SETUP (the current limit setting). That bit is only in effect
> when bit 2 (the current limit configuration) puts the register in charge
> of the current limit. When bit 2 is clear the CL pin selects the current
> limit instead, and bit 4 simply reads back whatever it was last
> programmed with - on the LM5064/LM5066/LM5066i that value even survives
> a reset because DEVICE_SETUP is backed by EEPROM.
>
> A board that leaves the current limit to the CL pin therefore ends up
> with the coefficients of the other setting as soon as bit 4 happens to
> be set, which scales the reported current and power by roughly a factor
> of two.
>
> Only trust bit 4 when bit 2 selects register control, and otherwise
> assume the default state of the CL pin, which matches a cleared bit 4 on
> all affected chips. The 'ti,current-range' property enables register
> control, so boards that describe their current limit setting keep
> working as before.
>
> The LM25056 is not affected: it has no current limit configuration bit
> and its bit 4 is a plain current sense gain select which is always in
> effect.
>
> Move the decision into a helper and document there that bit 4 does not
> stand for the same thing on every chip: it selects the wider sense voltage
> range on the LM25056 and the LM25066, and the narrower one on the LM5064,
> LM5066 and LM5066i. Only its mapping onto the PSC_CURRENT_IN_L and
> PSC_POWER_L slots is common to all of them, which is all the _L suffix
> really means.
>
> Fixes: a86e9ca4eda2 ("hwmon: (pmbus/lm25066) add current limit configurat=
ion support")
> Assisted-by: LLM
> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>

[Severity: Low]
Should the Fixes tag cite 03e9bd8dbcee ("hwmon: (pmbus) Add client driver f=
or
LM25066, LM5064, and LM5066") instead?

a86e9ca4eda2 ("hwmon: (pmbus/lm25066) add current limit configuration
support") only added optional ti,current-range parsing and always sets
LM25066_DEV_SETUP_CL_CFG when changing bit 4.  The unconditional check of
LM25066_DEV_SETUP_CL in lm25066_probe() has been there since the initial
driver, and citing the later commit prevents older stable kernels from
picking up this fix.

> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
> index 742244b86570d..89c4b6e39e80f 100644
> --- a/drivers/hwmon/pmbus/lm25066.c
> +++ b/drivers/hwmon/pmbus/lm25066.c

[ ... ]

> @@ -463,6 +468,34 @@ static const struct of_device_id __maybe_unused lm25=
066_of_match[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, lm25066_of_match);
> =20
> +/*
> + * Returns true if the alternate current and power coefficients, the one=
s in
> + * the PSC_CURRENT_IN_L and PSC_POWER_L slots, are in effect. That is th=
e case
> + * whenever bit 4 of DEVICE_SETUP applies.
> + *
> + * Beware that bit 4 does not describe the same thing on every chip: it =
selects
> + * the wider sense voltage range on the LM25056 and the LM25066, and the
> + * narrower one on the LM5064, LM5066, LM5066i and LM5066Hx. Only the ma=
pping
> + * onto the coefficient slots is common to all of them, so key off the b=
it and
> + * not off the range it stands for.

[Severity: Low]
Should LM5066Hx be dropped from this comment?  It is not supported in enum
chips (nor listed in the commit message), and even when LM5066H1/LM5066H2
support is added later in the series, it does not use lm25066_alt_coeff() or
the PSC_CURRENT_IN_L and PSC_POWER_L slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D2
