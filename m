Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305166;
	b=5UKJy4AblcJTyuwhJIWXK1Owtj4inea6MrsXT4jqZq1bNoKbLTohqqUof9erbv2lU103
	 H16XmBDxqokQuarIKoD4XxUxHwABRimyouvB+rd/ECwJHBVYbiXbDlDviP2o4DyFfkELY
	 R+nHtOFxMxFdz6jjzdSap6lJRrkhMC+YX/0ZBVwP2C8b8pQgCLtsM7FA0a4ebjdMyQ2Ov
	 IA0esnxN04qQeXhs9ope4yskYEs2V+kSA19nRgW+HktDrwEb45SoENJX/fYOqLpQw45aG
	 V5+vevNVTGoubbxWYC/jhdrk0k06ANO2rX8O2OTiaS/lai0WCUgGAIAqCyV3/bCvPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wz/JDleXlyQozHfBwDi+2tWZrndZFGnVdBgkdwsXdFU=;
	b=SywQ14sHnhT5NK7zBZx8JFdB+spZeJ6SbYyXpJmoEh4KzwImi8ilwOGrzwYmxY33AXg2
	 5U4gazXnXT/8V7UgOoR8y9YHknA2UhO8Mo2H38ebH0BkkkvRfVr2ZTgKHyhDCAE+KIaFe
	 BCbZ+uFl82NP9dk73SO7xp5uqEtZyRFHY6fuN/lAxygVeU2unZplHi6O3iTHY5ggNKMXF
	 h4x8isfTvW2uadJp/u7dBZmXJYgkZpjkAUol90qZV60GKpvTdMKyRe8xhSPihmiuMuwyF
	 5cK41peZb1MojCzuVpZ/Hb47ycVOB1t+eKdcd1XoAagSeddrpBt2sCP4vZoxkOg6NGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txxzyf+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5482606A31D;
	Tue, 15 Dec 2026 03:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txxzyf+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B671F00936;
	Tue, 15 Dec 2026 03:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305166;
	bh=wz/JDleXlyQozHfBwDi+2tWZrndZFGnVdBgkdwsXdFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Txxzyf+w1Oc2A+frkej3oQT56N+8Gf2Og2sNAncKeTIRXhzoTFz/G+wBZkpv2IkNa
	 M7DVXn0V1kfZ9ufxYWMrMBouhu32Y3H6f6K/QSwA9Df+CUz9qVOX+Sb8IazF6gI34N
	 xgr/cwPTgkoOS7jnZwDrxD9QUuiPMwJfb8n3Q0mKXZPKeFLNN8j+Usgu5tfFIDDBgS
	 RUMIBV5tskiGw9iEhUnm00sxd1PQ9i7qyi7HWVFEo6G4Cpqjc5J90Y/g+GYjukbTrU
	 oJJ2U4U43GT06La9ooKcwH81PltBOev3FLdEz5L4at4seh/KwMG4P68Agi6/uj9q5x
	 nwjc1QPwlnHwA==
Message-ID: <sashiko-outbox-269918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and
 fault limit issue
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215031254.1532369-2-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
 <20261215031254.1532369-1-wenswang@yeah.net>
 <20261215031254.1532369-2-wenswang@yeah.net>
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
Date: Tue, 15 Dec 2026 03:26:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwmon: (pmbus/mpq8785) negative limit wraparound in
  mpq8785_write_word_data()
- [Medium] hwmon: (pmbus/mpq8785) -EINVAL default drops documented
  in1_min attributes
- [Low] hwmon: (pmbus/mpq8785) mpq8785_write_word_data() blocks
  PMBUS_SMBALERT_MASK
- [Low] hwmon: (pmbus/mpq8785) missing Fixes trailer for commit
  f20b4a931130
--

commit 1c2d4846a156bec0c18c37920de2e2711be2d16c
Author: Wensheng Wang <wenswang@yeah.net>

> hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
>
> The mpq8785 vin_ov/iout_oc resolution is different from vin/iout
> telemetry, vin_ov/iout_oc need to be handled separately. And for
> registers not supported by the MPQ8785, the driver should return
>  -EINVAL directly.
>
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>

[Severity: Low]
This fixes VIN OV and IOUT OC limit scaling and unsupported word register
handling for MPQ8785.  Should this include:

  Fixes: f20b4a931130 ("hwmon: Add driver for MPS MPQ8785 Synchronous Step-=
Down Converter")

> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290a..fd7fe89d058ed 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c

[ ... ]

> @@ -88,6 +91,101 @@ static int mpm82504_read_word_data(struct i2c_client =
*client, int page,
>  	return sign_extend32(ret, MPM82504_READ_TEMPERATURE_1_SIGN_POS) & 0xfff=
f;
>  }
> =20
> +static int mpq8785_read_word_data(struct i2c_client *client, int page,
> +				  int phase, int reg)
> +{
> +	int ret;
> +
> +	switch (reg) {

[ ... ]

> +	default:
> +		/*
> +		 * The MPQ8785 do not support other telemetry and limit
> +		 * value reading, so, return -EINVAL directly.
> +		 */
> +		ret =3D -EINVAL;
> +		break;
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Should PMBUS_VIN_UV_WARN_LIMIT be allowed here, or are in1_min and
in1_min_alarm intentionally being removed?

Documentation/hwmon/mpq8785.rst lists in1_min and in1_min_alarm, which
pmbus_core maps to PMBUS_VIN_UV_WARN_LIMIT.  Returning -EINVAL in the
default branch of mpq8785_read_word_data() (and mpq8785_write_word_data())
causes pmbus_check_word_register() to fail unconditionally, dropping both
sysfs attributes without mentioning the ABI change or updating the
documentation.

> +
> +static int mpq8785_write_word_data(struct i2c_client *client, int page, =
int reg,
> +				   u16 word)
> +{
> +	int ret;
> +
> +	switch (reg) {
> +	case PMBUS_VIN_OV_FAULT_LIMIT:
> +	case PMBUS_VIN_OV_WARN_LIMIT:
> +		ret =3D pmbus_write_word_data(client, page, reg,
> +					    clamp_val(DIV_ROUND_CLOSEST(word,
> +									MPQ8785_VIN_OV_UNIT),
> +									0, 0x7F));
> +		break;
> +	case PMBUS_IOUT_OC_FAULT_LIMIT:
> +	case PMBUS_IOUT_OC_WARN_LIMIT:
> +		ret =3D pmbus_write_word_data(client, page, reg,
> +					    clamp_val(DIV_ROUND_CLOSEST(word,
> +									MPQ8785_IOUT_OC_UNIT),
> +									0, 0x3FF));
> +		break;

[Severity: Medium]
Can negative sysfs limit writes wrap around and program the maximum
hardware threshold here?

For direct-mode sensors, pmbus_data2reg_direct() returns a two's-complement
s16 cast to u16.  Passing unsigned word to DIV_ROUND_CLOSEST() treats
negative inputs as large positive values, so clamp_val() clamps them to
0x7F (25.4 V) or 0x3FF (1023 A) instead of 0.

Casting word to s16 and clamping negative values to 0 before scaling would
avoid silently raising the protection limits.

[ ... ]

> +	default:
> +		/*
> +		 * The MPQ8785 do not support other limit value configuration,
> +		 * so, return -EINVAL directly.
> +		 */
> +		ret =3D -EINVAL;
> +		break;
> +	}

[Severity: Low]
Does returning -EINVAL here block pmbus_irq_setup() from programming
PMBUS_SMBALERT_MASK?

When client->irq is set, pmbus_irq_setup() -> pmbus_write_smbalert_mask()
writes PMBUS_SMBALERT_MASK via _pmbus_write_word_data().  Because that
only falls back to pmbus_write_word_data() on -ENODATA, returning -EINVAL
leaves the hardware SMBALERT masks unconfigured.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215031056.1532=
069-1-wenswang@yeah.net?part=3D2
