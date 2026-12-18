Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591134;
	b=DepXcdR7EXnlfmt7CIRgweTQG+nPE6H0j9wLPvM5W6OTnt+mZhPDhsiRe0zSRoL9RXeX
	 xSU7fomp3UemlKeswogD6INc0eO1OJnEc31/4ArqUT4EUKqrpPqsiE6zZDm3vIZWCZKMO
	 oSk5IFJuF7R71XpBvDyF7YPNzBu8c0n276Hzba3XPACE56iWMYPviE4IcPL4XdCvw92/s
	 REIUPOPFkLVNguNLt6Hcugunp8/hK4XaLsplYg4xS6nLVk3bhKvH1eUo/PgTMJmYXKuLh
	 HGtsifSB9TSBhDEAAaCmetgdQRW7JKaE6RD10rC5PgIF5eeE4slnOPqsn8rPtSH+GRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jn4wwUT6IcbXOxtV+y5TLm1sHRPSt9r7rmdsGDGU+4U=;
	b=sDoVvNfnlMMFTbLm/IuzepJUH3Hw7iQXbwLFl06lsMdE/wAvZf564RCoeky4Xsj0jZ0H
	 0ZVthP5k0Yk63fHdiz3WYqH766mI6Xu0qJknJSJ/Y1Wv3LHbBtn0/V2gN3u53KoF0V6Yb
	 +s+5QoB9NSLrlQxAUk1kn/8v21xD1AoYDKC2wq7ltuAz95NKfP/8N+OwDjC2NS1gPy1v0
	 2IADKRzAirZHF1puSSXPnsSgXKFERY1AoBbtKkBrGgD3Lz3rfD/fwsGi0ULGyIwJJAuAk
	 NgEI6lzuKOvARMwcdjZwR2artA8mtnYET82nNEbG+dNsIjCg89AzjuCfDQOv/1Snxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDfDwYrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2457606A6B3;
	Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDfDwYrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354DE1F000DB;
	Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591134;
	bh=Jn4wwUT6IcbXOxtV+y5TLm1sHRPSt9r7rmdsGDGU+4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDfDwYrFrNDn8gcFCK49GrRP5hsnz9w68bE/nZflABCMVlpiOyS3oTKMJ9p9PyLYJ
	 bm/Scjdv/kDnOWkT4YTQdyiBUyHYBp21ARShDGJ+dkahGJWa3eOLrNvX55dXd8LbYD
	 /N2J0n9WGlb16fvKHEteTSq16tIx3/mPDnvSKV0BshTyHNI/PsrQn8Rovc8/3hdiiY
	 emkej5za2c21bkgViLDL5AJ9AKJyeE7fz4JcD2zipFBHUMJzgj978v6XMsyc5jPmka
	 t76zK+MQSUeuGkxhOI1QAhxvyys2PvDRGS+GBx345XNH18bbo7Vo+P0vq+HAzTcyj0
	 TpKsnrO7kX8UQ==
Message-ID: <sashiko-outbox-277365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-max17135-v3-2-812e15abee9d@gmail.com>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com>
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
Date: Fri, 18 Dec 2026 10:52:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: max17135: incomplete EN and CEN restoration in
  max17135_restore()
--

commit 86d73114d656dcecbb47a07f2cb9e144fa46d64c
Author: Michiel van Beers <michielvanbeers@gmail.com>

regulator: Add Maxim MAX17135 driver

This commit adds a regulator driver for the Maxim MAX17135 E-paper display
PMIC, exposing the vposneg display rails and vcom output along with an
auxiliary hwmon device for its temperature sensor.

> diff --git a/drivers/regulator/max17135.c b/drivers/regulator/max17135.c
> new file mode 100644
> index 0000000000000..050d6b9c21d07
> --- /dev/null
> +++ b/drivers/regulator/max17135.c

[ ... ]

> +/* The chip lost power: restore the registers, then what was switched on=
. */
> +static int max17135_restore(struct device *dev)
> +{
> +	struct max17135 *ddata =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	regcache_mark_dirty(ddata->regmap);
> +	ret =3D regcache_sync(ddata->regmap);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_clear_bits(ddata->regmap, MAX17135_REG_CONFIG,
> +				MAX17135_CONFIG_SHUTDOWN);
> +	if (ret)
> +		return ret;
> +
> +	if (ddata->suspend_en) {
> +		/* An EN pin that stayed high gives the chip no rising edge. */
> +		max17135_power_off(ddata);
> +
> +		ret =3D max17135_rails_on(ddata);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (ddata->suspend_cen)
> +		return max17135_set_cen(ddata, true);
> +
> +	return 0;
> +}

[Severity: Medium]
Can max17135_restore() leave EN or CEN enabled when suspend_en or
suspend_cen is false, and assert CEN while vposneg is off?

During hibernation restore, max17135_probe() leaves the enables as found
and max17135_suspend() (.freeze) does not turn them off.  If the boot
kernel enabled vposneg or vcom while the hibernated image had them off,
they remain energized while the regulator core tracks them as disabled.

On boards with enable-gpios and vcom-ctrl-gpios, a fault drops pok_gpio
while both GPIOs stay high, so max17135_suspend() records suspend_en =3D
false and suspend_cen =3D true.

After power-loss suspend clears the fault, max17135_restore() skips
max17135_power_off(), asserts CEN with vposneg off, and leaves en_gpio
high, causing the next max17135_rails_on() to miss the rising edge and
time out with -ETIMEDOUT.

Powering off EN and CEN when !ddata->suspend_en, disabling CEN when
!ddata->suspend_cen, and gating VCOM re-enable on ddata->suspend_en would
keep the hardware state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-max17135-v=
3-0-812e15abee9d@gmail.com?part=3D2
