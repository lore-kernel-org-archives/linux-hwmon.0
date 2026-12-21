Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846625;
	b=mWsLsiJhopE0uCdFu4s5N+5hh6A2KIFcoR279JswdABpNNyZtz5D51EzOGCR8Uekms/N
	 0mgzi/kICbxDpuKlPo6y3PIHqibr4ghJQgh0kVpqVsk2zkrRHItFGNyQoAMO2GBR2iM+b
	 4XhRQvL9iaty5GsOlKL3Yr87F9/6ooqlmQS3hcCvATEyx1gu4QLaeRrsN93S8Xz2CxUSd
	 VAf6b3ZGeA2NLCOvahOB4ff/XQCSla1Z7P6OGOCAOLQfev3GtUuGWlNlOU7qCsttp4pcl
	 uFqep+EzoYFXUYnwzOoV9TEylz0PwHwAr2bw9/w+qKxMCbdpCvqhSPrP+GD8wK+cN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6XGfqBxjmO352RYsgZYyoxYOBeGGGN21NQfAopF2LzM=;
	b=y5QBgD8pQhrG62Sc0o9Iz19IlnlD1DIE1FkYJ/vgStZP/EqBjNGPrASU0UGGY9c9jeJm
	 lStND8Ebo03jAFzDidiu3+apdVKSw0PIrksl5pQvxMRKgINB3GE2boYZn4b3jPMz+ytUN
	 y4caHvJz6ML9jfX9CVk/H2Gcw7mWXeHdyS6DUPKldjrcu+7RvV4/vQMOlAaoPU1q9/L3A
	 WV3KglkMVTQYf7RqMU6kF313VBG80AUKRM19tFSY+22h2NpXynLUgGV50g73PEgk5jTzo
	 J37I+lVPMnUBPBbsPH3eoNvF1suNi/QT08cR87MzkoeaMxudIUmr9iea+KDMV2qTh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYYGETVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DE8606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYYGETVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C83A1F000D9;
	Mon, 21 Dec 2026 09:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846625;
	bh=6XGfqBxjmO352RYsgZYyoxYOBeGGGN21NQfAopF2LzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYYGETVnKVB6pYLeC/drKv52A5f3g5R25uIlvr1Jwex4nUkwkq4RLauaO16bjAiNg
	 q7qfzCOnrwaOCKmPsqdLX89XH6sxzHFr3wbqSofBOa4scnrAxUyr/oLtiSAi8o2A8l
	 o7SaN8y8GkHK9V2E8wDMKIsQX+HWrL6Ez5T9csFFB82l/e9nUE6v9BxyNFrsRHHBrX
	 pveiyYaKbEvR4z2akwlsW3mJS7/4lTHMfHoRkdklehHJ5bPfUYc0x2bGBX5cWZqwo5
	 B90ob66n51vPOrLnETlhMcsCPslTX3sdMFsluqIDRBTGsSU3zCWKR5fTGCspptypi7
	 ntYjgPdQrGpfA==
Message-ID: <sashiko-outbox-281371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] hwmon: (it87) Enable low limits of temp1 to temp4
 on IT8696E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221092829.1053733-9-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
 <20261221092829.1053733-9-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 09:50:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: it87: missing has_temp check in
  it87_enable_temp_low_limits()
- [Low] hwmon: it87: it87_enable_temp_low_limits() clobbers enabled 127
  C limit
--

commit 76fde363894b23c0bd63d779ba546642f1e0cf42
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Enable low limits of temp1 to temp4 on IT8696E

This commit adds FEAT_TEMP_LOW_ENABLE for the IT8696E and introduces
it87_enable_temp_low_limits() to sanitize default 127 C low limits to
-128 C before enabling the temp1 to temp4 low-limit alarm bits in
IT87_REG_FAN_16BIT during probe and resume.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 5323bfda0bc2d..ecb22f9b0f52e 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -3815,6 +3825,30 @@ static void it87_check_limit_regs(struct it87_data=
 *data)
>  	}
>  }
> =20
> +/*
> + * On some chips, low temperature limits only trigger alarms if this is =
enabled.
> + * The limits default to 127 C, which would then always trigger an alarm=
. Change
> + * such limits to -128 C, which no reading can be below, before enabling=
 them.
> + */
> +static void it87_enable_temp_low_limits(struct it87_data *data)
> +{
> +	int i, reg;
> +	u8 enable =3D 0;
> +
> +	if (!has_temp_low_enable(data))
> +		return;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(IT87_TEMP_LOW_ENABLE); i++) {
> +		reg =3D it87_read_value(data, IT87_REG_TEMP_LOW[i]);
> +		if (reg =3D=3D 0x7f)
> +			it87_write_value(data, IT87_REG_TEMP_LOW[i], 0x80);
> +		enable |=3D IT87_TEMP_LOW_ENABLE[i];
> +	}

[Severity: Medium]
Should this loop check data->has_temp & BIT(i) before touching
IT87_REG_TEMP_LOW[i] and setting the enable bit?

On IT8696E, temp4 is optional and shares its pin with in10 based on
IT87_REG_TEMP456_ENABLE in it87_probe().  Unlike it87_check_limit_regs(),
this rewrites IT87_REG_TEMP_LOW[3] (0xb5) and sets BIT(0) in
IT87_REG_FAN_16BIT even when temp4 is disabled or muxed as in10.

Skipping channels without data->has_temp & BIT(i) set, and only writing
IT87_REG_FAN_16BIT when enable is non-zero, would avoid modifying disabled
or voltage-muxed channels.

> +
> +	reg =3D it87_read_value(data, IT87_REG_FAN_16BIT);
> +	it87_write_value(data, IT87_REG_FAN_16BIT, reg | enable);
> +}

[Severity: Low]
Can this overwrite an already-enabled 127 C low limit with -128 C?

Userspace can legitimately write 127000 mC (0x7f) to temp1_min through
temp4_min via set_temp().  Because IT87_REG_FAN_16BIT is read only after
the loop, a channel whose enable bit is already set still has 0x7f
replaced with 0x80 on driver reload or on resume, disabling the alarm.

Commit "hwmon: (it87) Restore limits and settings after resume" later in
this series restores cached limits on normal resume, but driver reload,
firmware-enabled 127 C limits at boot, and resume with data->valid false
remain affected.

Reading IT87_REG_FAN_16BIT before the loop and skipping channels whose
IT87_TEMP_LOW_ENABLE[i] bit is already set would preserve active 127 C
limits while still sanitizing reset defaults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092829.1053=
733-1-brian@bmak.me?part=3D8
