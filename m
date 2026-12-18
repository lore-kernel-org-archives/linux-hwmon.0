Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610492;
	b=aw+2ef4iQ8nYS+TwEUqOXdNYvOskyPaHgJOj7kv/OjBBNYCjbgXRW4ZfQlkSAYwKFyA1
	 wM+UvsgPpkf8uHhd5+EJWwr32FpV7GQ191AZVR4oFdhxvsd4BphCk9VcR5VQ77po0aX0F
	 gBoDpcdLjnxyvufBTqiizMAXByYVqi4+gzMAA5HbTjiQm0GgaKRrWSuiS55kMvTua2bXO
	 h2HU7aic+VmQv2noFbdAfOxhJ4rd7CxxS+rl5nWeu6iSazsQgwcfvzYi4GWcYScmTsI1L
	 lOfB+I7LMK7tvlai0I2LT7uB/DRYHGk4cpJ0YR4yBJ2COdgPgtKxrVxkn0B4EpEc5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4YRfSyR/sh9Jzn5KeJ3DQsz6jfRr+c+HTljQoUmdVcU=;
	b=XsfBrjZ5o5joM3ap9pgPwzFX+uYgZcsDvPcX/9zAZrFU2EsMUxROJdi5aQhF+w4HmLKI
	 T4Vw4c/aagW1PeynWaxLSJZdDl2RVGTCXqV/QisXH7g1RNfuO5rI1/Tm7nisiLqOLUwpg
	 hDcEuoBom/moTpf6Em9Po9ZftMrMwKEmBU9Nr94oe9l4GXhMb3woQSJ0Kf/G7zYVENLGv
	 S6iIYMKLS+W8OESda8aqoQo/qHorLw0zgUElTXVm+WrZlzMCpU5K14XD1UuL3f9ND1Igi
	 alJqRnHjD2olHDlvyKUfvz54BLdigNwaAXo1MfbhcfJBlHzWyx/DZa3sVU5Z6YklyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RAU/QSNC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CB8606A336
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 16:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAU/QSNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09881F008B0;
	Fri, 18 Dec 2026 16:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610491;
	bh=4YRfSyR/sh9Jzn5KeJ3DQsz6jfRr+c+HTljQoUmdVcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RAU/QSNClEm5dLqymytCmAJ6XKpBeaEMYjQiMhBE0Ai/xm9qzDCCWwsNHKEBqh8ib
	 riBSLqu736GF96itssEhdneS5OxqGRWIdcWZPzAma4YwEdE2kD4Pz6dEjqSrWni9D5
	 RBYPn9Ori0oBBAogd0QfXZ6lKa6OTB9dl+BG6RQiqzl1+E5SYez/wvV0F6dBU3N3Qv
	 xPIRbo51Zm49orMgFws/ZMOhXIhlKyggIRqDQXqwfjC8toz2St/wrYGO3Rdtbw/Nzq
	 62X10Jwr1ApwvGtZjcGuYXEiuHc+qyhYDQWWXu4VJ324YDb+ADziERxPC+XIfrCRDn
	 HNXLuGG/Y6YOQ==
Message-ID: <sashiko-outbox-278156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UHJhZGhhbiwgU2FubWFu?= <sanman.pradhan@hpe.com>
Cc: =?utf-8?b?bGludXgtaHdtb25Admdlci5rZXJuZWwub3Jn?= <linux-hwmon@vger.kernel.org>
In-Reply-To: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
References: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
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
Date: Fri, 18 Dec 2026 16:14:51 +0000

> From: Sanman Pradhan <psanman@juniper.net>
>=20
> Commit eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current
> registers") changed shunt_div for INA234 from 400 to 25 and shifts the
> shunt voltage and current registers right by four bits. With that,
> current_lsb_uA, which is derived from shunt_div, is the LSB of the
> 12-bit current value and 16 times larger than before. power_lsb_uW is
> derived from current_lsb_uA, but power_lsb_factor was left at 32, so
> power1_input and power1_crit read 16 times too high, and a value
> written to power1_crit programs an alert limit 16 times too low.
>=20
> The power register is a 16-bit value and is not shifted. Per the INA234
> datasheet (SBOS844D, section 7.1.2, equation 4) its LSB is
> 2 x CURRENT_LSB, with CURRENT_LSB the LSB of the 12-bit current value.
>=20
> With the example in table 7-4 of the datasheet (8 mOhm shunt,
> calibration 2048, power register 7188), the driver currently reports
> 1150 W instead of 71.88 W.
>=20
> Set power_lsb_factor to 2. Shunt voltage, bus voltage and current
> readings are not affected.
>=20
> Fixes: eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current regi=
sters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanman Pradhan <psanman@juniper.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218160926.1140=
775-1-sanman.pradhan@hpe.com?part=3D1
