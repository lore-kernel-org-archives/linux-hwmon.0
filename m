Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834940;
	b=CkKzMCKGpN1UKDDoSg0SzVTRCzggpS821csm2z4Mvdo5jnWFhZlMRJ4VI8u3eujXfhfQ
	 7nZCqg4u5ZKmspwFYIacENnsuWzgWRQPFGFYmXVUHRxJX2wavuV306Ag1bnPjub5/H/9M
	 9xCii+jzmwhf9dPI8l2pM7o1LzF4rMT8KzipCC5ZFUQf4VN1PHwoKQWJsOLKayC46zYwE
	 ZRuOdUKlnWhx4bd8D4Uim7iVODpMdXpGfT50Yjv8OTVvrVRpv7e4UG0HoJQYNHCrR0e6c
	 ltePqNXMgCqZylobMLv1iCVFbMhVGmDu0B22guvBicY9YZwFU5hhtDzwjsT8zy2m88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oqzdWHo0ymyIwhL1e3gDTDZmGSARuFS5rxXvpbaHEKs=;
	b=geuJ2N0IHGH9TTHGV/o7CXqFrd6jzo9P6QuIgKVzrxzDWuf+PEpzFR7xV5zZ4AzmepfV
	 r3rE7+TsedPxNIoiC76ObzCKsKNjtk68mTsuOArdf1qtotbijmwU6yTHAeRIohjYHZXNy
	 OhdZPRXclSmavsMn5KMYW0lGxPk07lJOUcQOAzJV/TZicikUU1N9YyAYQ7qPOb25Jabl5
	 ir8raloTd/8Xh3K39SfpZ5+rg1vHMU2iRjTIOnB/YLP3o9R2FxrmnEqSyGFE3k7NrLczY
	 ofpdrYWqHFWyEID6FStKIa5gYStTNAb8lg/unf29hbal2a+IJa5gPsbz1v5IILcPcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/BJbRJB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA93606A31D;
	Wed,  9 Dec 2026 16:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/BJbRJB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666FB1F00936;
	Wed,  9 Dec 2026 16:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834940;
	bh=oqzdWHo0ymyIwhL1e3gDTDZmGSARuFS5rxXvpbaHEKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/BJbRJBpFl0YhcPNTlHDiS6YfC0rsPK31nYa6v+7btCfAgI3GT8C5y0OOpjjKqKT
	 Co1ymRc7x2zENNuWr8dLte/HNXuBzA8T4eecac79uFKVT/4q1DmJqcijeQxuKRpSX5
	 MuZh+vhGjSXONb5wFmmLibMN+l4J5oU48Q/yXdcmvSDmgIPraV2HJBDjaZ573RQ5m3
	 z3/jDUxJTZt7OhNTOmUoZ+lmeAATmd+135UC/SCU9MBDmdIF3aSUQgEVBU8poX8e+R
	 M0XwMhEy+/agHitYDkCmrDtlVxM0RjKA7+/hXJReP7N/Ph83kvl5Eej/q9niMyEQKc
	 jsCWtzik0LcAQ==
Message-ID: <sashiko-outbox-259186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] hwmon: Add Maxim MAX17135 temperature sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-max17135-v2-3-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-3-83c7d4e04dba@gmail.com>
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
Date: Wed, 09 Dec 2026 16:49:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: max17135_hwmon_probe() never clears
  MAX17135_CONFIG_SHUTDOWN
--

commit a1e74ac290c2b57f8c16771cad329da3adcf645e
Author: Michiel van Beers <michielvanbeers@gmail.com>

hwmon: Add Maxim MAX17135 temperature sensor driver

This commit adds the max17135-hwmon auxiliary driver to expose the die and
external diode temperature channels of the Maxim MAX17135 PMIC through hwmo=
n.

> diff --git a/drivers/hwmon/max17135-hwmon.c b/drivers/hwmon/max17135-hwmo=
n.c
> new file mode 100644
> index 0000000000000..c49f98e8c8e35
> --- /dev/null
> +++ b/drivers/hwmon/max17135-hwmon.c

[ ... ]

> +static int max17135_hwmon_probe(struct auxiliary_device *adev,
> +				const struct auxiliary_device_id *id)
> +{
> +	struct device *dev =3D &adev->dev;
> +	struct max17135_hwmon *hwmon;
> +	struct device *hwmon_dev;
> +
> +	hwmon =3D devm_kzalloc_obj(dev, *hwmon);
> +	if (!hwmon)
> +		return -ENOMEM;
> +
> +	hwmon->chip =3D dev->parent;
> +	hwmon->regmap =3D dev_get_regmap(dev->parent, NULL);
> +	if (!hwmon->regmap)
> +		return -ENODEV;
> +
> +	hwmon_dev =3D devm_hwmon_device_register_with_info(dev, "max17135",
> +							 hwmon,
> +							 &max17135_hwmon_chip_info,
> +							 NULL);
> +
> +	return PTR_ERR_OR_ZERO(hwmon_dev);
> +}

[Severity: Medium]
Should max17135_hwmon_probe() clear MAX17135_CONFIG_SHUTDOWN in
MAX17135_REG_CONFIG before registering the hwmon device?

In drivers/regulator/max17135.c, max17135_suspend() sets
MAX17135_CONFIG_SHUTDOWN and only max17135_resume() clears it.  After a warm
reboot from suspend, the sensor stays halted and temp1_input, temp2_input,
and temp2_fault silently report stale values until a suspend/resume cycle.

Clearing MAX17135_CONFIG_SHUTDOWN via regmap_clear_bits() during probe
(here or in max17135_probe()) would ensure conversions are running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-max17135-v=
2-0-83c7d4e04dba@gmail.com?part=3D3
