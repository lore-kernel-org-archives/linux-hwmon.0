Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172757;
	b=eP0QQNn1njwVBLCYEL9F+AAVd5HO7K1Tt27PG43h5YZjKLsbeAwSHGJ5BdKnSkVuBodb
	 sm/joBjx9atclY7xOZ5tXtVdoZTCet9ZAr8fh/jE6WjzJrxB3i3LEkV5shf6Zx1u3vGPH
	 CqvwV2kGNLl8FvdUthPaZFd2hn2ofUfR1hIe9Lz9JZoZbzhhc99ILpX0ZcqXGhrAGJDhN
	 tl2qBt0ZZIywQcapStz9vAHnsAIWvP1dKNUQlPgYB8JPUwP23y++frz6aP6E7zJkXKc3a
	 hdMNiJ4xMt42iiRHeikNCDl8hGzI2NrvBtXOEm+sBLJr8/dkTvHdJs8AkvQQToIbKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Edjn2TJUA+2I0KQoDcQ+cBkwpEIJtCeDJVtVJz8RQWk=;
	b=eYx3rhnDuBaK5MAsYy48kEorAq+FCLEot1Z/2hTyYEFEw1UnCah3nYr338FHdoGefnMa
	 BOk1/Hpg0IR9TXTQ3cuvjWky2kTXmQkcTCOmzzve1i71NMQq5GCHZu+g3TWK5ZzhpI6t2
	 QPBPPn6d6+m/MBGhENKm9A/QdByTPPJx+/xkaYfa9WUPKhIldc87Ch/OPwk6TEy97h32I
	 RU1S451E2OlxdVPWM+Qpbb9I+S9uEesITgn6ENh0FcZWYrpXzJLKpQ8soP9NxFqUK2rud
	 mvUonVv4cx6ApPwWyFdvLiVGGe6vc7mdWG9dmSKOzloIz3piwNacg8KRA+tbqdhP96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBf6Rk7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB92606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 14:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBf6Rk7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A251F01562;
	Sun, 13 Dec 2026 14:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172756;
	bh=Edjn2TJUA+2I0KQoDcQ+cBkwpEIJtCeDJVtVJz8RQWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBf6Rk7X9hwkPuwR53W37XljVRCASaVPfUam35nHmdvKEHNEdSkZpKA6rWJig2QBu
	 GAcn8CJG5364eAZ0VQU2auEzSiPbEIAN//5ekOZUIIJEZHsI+zLyrhHnKQ/jW0Cj/C
	 EWF88MFUd8HYZ6e8V/vlyEw2ykL5BEO1bDeNaWpjSYg454S8By/FY9oY3zzK7+HVeU
	 TOwjwq12Zs+OG8D7BNl9HuB24NgSqsKpMhfRqmtjWVe38ICbbwA9rxGDuYBmR9MV3+
	 1H5eefzDDMxRLejGTv51WfePdwz4VUSsNewq945T7c/7HwqkqwlyvEgxiLB7LMzskK
	 RD5bV8KCYn61g==
Message-ID: <sashiko-outbox-266867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] platform/x86: bitland-ec: Add driver for Lenovo
 ThinkBook 16p Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213142924.1736593-1-ldominguezvega@gmail.com>
References: <20261213014233.901273-1-ldominguezvega@gmail.com>
 <20261213142924.1736593-1-ldominguezvega@gmail.com>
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
Date: Sun, 13 Dec 2026 14:39:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] platform/x86: bitland-ec: direct hwmon registration outside
  drivers/hwmon/
- [Low] platform/x86: bitland-ec: unvalidated end in
  bitland_ec_battery_set()
--

commit c85eab3dd6d412b6f0a0e97fa73c6c933731f123
Author: Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>

platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2

This commit adds a platform driver for the Bitland embedded controller on
the Lenovo ThinkBook 16p Gen 2, exposing fan monitoring and full-speed
override through hwmon and battery charge thresholds through an ACPI
battery power supply extension.

> diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bit=
land-ec.c
> new file mode 100644
> index 0000000000000..5e475ea8f579a
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-ec.c

[ ... ]

> +static int bitland_ec_battery_set(struct power_supply *psy,
> +				  const struct power_supply_ext *ext,
> +				  void *data, enum power_supply_property psp,
> +				  const union power_supply_propval *val)
> +{
> +	struct bitland_ec *ec =3D data;
> +	int start, end, ret;
> +	u8 flags;
> +
> +	if (val->intval < 0 || val->intval > 100)
> +		return -EINVAL;
> +
> +	guard(mutex)(&ec->mb_lock);
> +
> +	ret =3D bitland_ec_get_charge_limit(&flags, &start, &end);
> +	if (ret)
> +		return ret;
> +
> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
> +		if (end =3D=3D 100)
> +			return 0;	/* no active limit: nothing to adjust */
> +		start =3D val->intval;
> +		break;
> +	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
> +		if (val->intval =3D=3D 100)
> +			return bitland_ec_clear_charge_limit(ec, flags);
> +		end =3D max(val->intval, BITLAND_EC_CHARGE_END_MIN);
> +		if (!start || start > end - BITLAND_EC_CHARGE_HYSTERESIS)
> +			start =3D end - BITLAND_EC_CHARGE_HYSTERESIS;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	start =3D clamp(start, BITLAND_EC_CHARGE_START_MIN,
> +		      end - BITLAND_EC_CHARGE_HYSTERESIS);
> +
> +	return bitland_ec_set_charge_limit(ec, start, end);
> +}

[Severity: Low]
Can bitland_ec_get_charge_limit() return an out-of-range end value here?

bitland_ec_get_charge_limit() reads BITLAND_EC_LIMIT_FLAGS and
BITLAND_EC_LIMIT_STOP in separate EC transactions and returns the raw u8
stop byte in end.  In the start-threshold branch, an unexpected or
transient read with end < 45 passes lo (40) > hi (end - 5) to clamp().

When end < 5, clamp() returns a negative start value that wraps to
251..255 when narrowed to u8 in bitland_ec_mb_command(), and any end
outside 50..99 is forwarded unvalidated to bitland_ec_set_charge_limit().

Checking that end is in [BITLAND_EC_CHARGE_END_MIN, 99] and returning
-EIO otherwise before clamping would prevent this.

[ ... ]

> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "bitland_ec", ec,
> +						     &bitland_ec_chip_info, NULL);
> +	if (IS_ERR(hwmon))
> +		return PTR_ERR(hwmon);

[Severity: Low]
Should this new driver register its hwmon device from an auxiliary device
driver under drivers/hwmon/ instead of directly in drivers/platform/x86/?

Hwmon maintainer policy is that new drivers should not register hwmon
devices outside drivers/hwmon/, as doing so breaks subsystem layering and
bypasses hwmon maintainer review (the new MAINTAINERS entry also routes
this driver only to platform-driver-x86@vger.kernel.org).

Splitting the fan monitoring part into an auxiliary driver under
drivers/hwmon/ would keep it within the hwmon subsystem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142924.1736=
593-1-ldominguezvega@gmail.com?part=3D1
