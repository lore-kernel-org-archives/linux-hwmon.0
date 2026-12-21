Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897141;
	b=eB15iJLg3Dhs0cIkLe+zcjfXpIrJqJ/eOMoxsZIEye7ktasuPjM1hyl+0vBhGO5cHsi7
	 orkxEcaggJwva9Y2N12YVlJJkxJlxkQ3zxmUGv173DKeK89/lMeDaB/BtWUoytgQI+/Ml
	 BN/4JVdHPhccytk6rvvpGQ+Lhwn85hAQsfw2ej3fxzozGsUlyWznxcQma0FFi4FnYNAeE
	 eUkfV+GtF3cFPPs73fgRAUfYHd+FEw+mFWB2/hyrurfcMPWSqM+kKCpjjjRSQ1dqPPiPs
	 YQYLH7fghs/LSeBCjGHzi+v9vx1imcqElQnmp90S70Kp3I/86cN5TsFt+7hsBKtGs3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rTgxRkflyZ+6LsP1KWG6/n4o5fIPNpvdNrJYLuOCsk0=;
	b=5JpKgpqqQiVsmTW3XKFTmGbVENXW9PkhHJl8xamxcGERtH+9XiOfQJgVHsZP1ThDPAJU
	 YHwepcmG+bIY9zkFU40Zz4TWMPtWW0eCzQBIJ6/jx2QPiY8GQkHeRQfZ4BlvDYtF7QKO+
	 KGHvKQkqIbrBlseD35epAAuxoMj6mXPwtkj+3Y8rs1IjJMGsTw+e5p7Ieef5XEhgMLkU/
	 NP9RxSikdgf7F/hoJLWEBF/KjfxmfdhfT3eSHaZof/+1M19kS//pf/zORiqTzajsqVRx7
	 DSJz3H2YWQPYtJ6Ly32l3VBtszlWTls+lUgQYU6XldboglxeR35WZd7PxPE8ZiYpg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WezGiayU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F076606A336;
	Mon, 21 Dec 2026 23:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WezGiayU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4451F000DB;
	Mon, 21 Dec 2026 23:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897141;
	bh=rTgxRkflyZ+6LsP1KWG6/n4o5fIPNpvdNrJYLuOCsk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WezGiayU7N6AN6nyuSpVfUtLEKK6UfaIZm2JejhhjmudSu03q9NuvIroc2JKw3Col
	 9Ham1r8iABdiqXBLGY6FDEecZkH6qlWm4zK/kQAAuZgyYr88Cn2mv90fBkBM0Mu59K
	 xZghW2lP8mhiz15ai7rK2yBHNN7I2WHsev9b/9dnIFu3/Xvj8t20AYHmkL6WcPV+oJ
	 4eSliwMfr+VParIKV6WaWu1BB4OaGCNgFBGkY1JvQ66v4RZDH4q8NNEbwO6KXf3Old
	 qaWFDHEs9AnLIefv8bMPDc9DMkRK9yImbnYv0sQGy+h2vCcEl4BxtZfDREu5giTuut
	 zhP5eJcj/+WBg==
Message-ID: <sashiko-outbox-283500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: wsa883x: Disable vdd on all probe
 error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-hwmon@vger.kernel.org
In-Reply-To: <20261221234547.1011969-1-bailuyao1997@gmail.com>
References: <20261221234547.1011969-1-bailuyao1997@gmail.com>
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
Date: Mon, 21 Dec 2026 23:52:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: codecs: wsa883x: missing Fixes tag for unbind vdd
  regulator leak
--

commit 5593750f6bad04d721bef1a2c9cb7b374d4f4222
Author: Luyao Bai <bailuyao1997@gmail.com>

> ASoC: codecs: wsa883x: Disable vdd on all probe error paths
>
> wsa883x_probe() enables the vdd regulator with regulator_enable() and
> undoes it only at the err label. The regulator itself comes from
> devm_regulator_get(), which only puts it, and the driver has no remove
> callback, so nothing else disables it.
>
> Two error paths return directly instead of going through err: the
> failure of devm_add_action_or_reset() for the reset action, and the
> failure of devm_hwmon_device_register_with_info(). On either one, probe
> fails with vdd still enabled and its enable count unbalanced, so the
> supply can never be switched off again, and a later successful probe
> adds another enable on top. vdd also stays enabled when the driver core
> fails after wsa883x_probe() has returned 0, and when the driver is
> unbound.
>
> Get and enable the regulator with devm_regulator_get_enable(), as
> wsa885x_probe() does, and return directly from every error path. vdd is
> only used in the probe function, so the pointer in struct wsa883x_priv
> goes away. devres now disables vdd on every probe failure and on unbind,
> and does so after the reset line has been asserted again, the reverse
> of the power-up order. The err label disabled vdd before that.
>
> This was found with an experimental script that looks for error returns
> in the middle of a function that skip the cleanup label used by earlier
> failures. We wrote it for a research project that turns review feedback
> on earlier kernel patches into search rules. The hit was then checked by
> an AI code review agent, and I confirmed it by reading the code.
>
> I have no WSA883x hardware, so the probe was run in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
> registered by a test module, with allocation failures injected into the
> probe one at a time (fail-nth). Without this patch 76 probes failed. 28
> of them left vdd enabled after wsa883x_probe() had returned an error,
> one with the failed allocation in devm_add_action_or_reset() and the
> others in the hwmon registration. 17 more left it enabled after
> wsa883x_probe() had returned 0, and so did removing a bound device.
> Each time the regulator core warns when devres puts the supply:
>
>   WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80
>
> With this patch 73 probes failed and none of them left vdd enabled, the
> use count of vdd is 0 after a bound device has been removed, and the
> warning does not appear. Not tested on real hardware.
>
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>
> Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for=
 WSA883x speakers")
> Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature readin=
g and hwmon")
> Suggested-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

[Severity: Low]
Since switching to devm_regulator_get_enable() also fixes leaving vdd
enabled on unbind and on post-probe driver core failures, should this
also include a Fixes tag for the commit that originally enabled vdd in
wsa883x_probe() without disabling it on unbind?

  Fixes: 43b8c7dc85a1 ("ASoC: codecs: add wsa883x amplifier support")

Commit 3e29fb747976 ("ASoC: codecs: wsa883x: add clock stop support")
later removed the runtime PM regulator_disable() call, making that unbind
leak unconditional, and neither commit is covered by the existing 2025
Fixes tags for older stable trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221234547.1011=
969-1-bailuyao1997@gmail.com?part=3D1
