Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786562;
	b=H9vdP0UYjqzfipypiemoNhtrjzIFkY42Qt5qmg3fVV3IjCr5PFRYBpMRbqz5DOXXgYoN
	 YscqlyJWAOjpFAHAmIBy+wvrdFG3Xu7vEU46mn6qaPEV3YDSAcmdG0bvnLoBecTt8ci6C
	 INf4WxHfwrFxzcdfhVLsJ+IxKLzpWPogsTSRd1Ji+Smm64elUrio3Wq2xFI4I+Tlhtkwq
	 bH7MempXnNIJjxICRbT4WV5Ki/mUl8X2c5iUD5InJpayyY0OlKlawAHnuJkIdHgKllQII
	 kaavQN4sXghCQil0RCR9ghEsa7kGEEsRzWNajnb6MkSGxumGFnA9sh8qyLJ735trSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k2/E+dcejJY2S5vMzkTGrseWEXxMil5VgbPcupQtshU=;
	b=EzWz8i2qt8bOmz9Pg0HX0jCs4CnGYeSiaO1BIBfzjIXOn8PuESG3qd5jMTj0AKIPiB76
	 1xak/fFOf/CB3anMugpJCYHJiGWU8zNh/wJtlNs+NJD97ASIWmnkKxZ6f/KMMobodgdCf
	 ng+UXuTb1tvIvQwwqVYR8XUr7SR/h/Edm0R9yL3NSvO81zjwQWTsg9SzsA7oiYoyCzYzD
	 SpEBdMh++y/CDHzhZphreKiOMJm8tS4YRGhf0SRfvv+NozT5iVeiA7cO2UEk9MF3DIasT
	 fZWStYEhMNu+btDmKnOMcGqVR12LHXYg21g/p7dCpuQvyXzNM7tFWhi5kmSZlbZBCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5yZrlI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60AD606A31A;
	Sun, 20 Dec 2026 17:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5yZrlI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CEB1F000D9;
	Sun, 20 Dec 2026 17:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786562;
	bh=k2/E+dcejJY2S5vMzkTGrseWEXxMil5VgbPcupQtshU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5yZrlI1ADMv1nBV/pQyDWxSm95Q9/ZhdlCvaRGnNN71RuLa3HPlIiiVDGXnjxiLY
	 xo/KrvXJUxcwwqMoYNzPpRttu0mMXyDWr+gUZUYCJJIsQxq8AIPS6fluWg0xT9WAxc
	 5R37EJK9Tg4sy4V9CriwP/gyUn6GXL+C50EP5vf28KcfInT7y57bejjUvyCkg4jVCf
	 09tnjOiUJU5jnhCfUDctu1+cHH2s+IG8aMr2KRb4Pg9WS1g5yhQzjYRivMg/h55jtD
	 9u/CrIm5wL8v1RvgKJUoegZ50VxrzeRHqBMWUnsv4BxKgF9klm2BxMlCU+iPFpH2Cp
	 5++eWZ8yh0thg==
Message-ID: <sashiko-outbox-280542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error
 paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-hwmon@vger.kernel.org
In-Reply-To: <20261220170019.3834498-1-bailuyao1997@gmail.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com>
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
Date: Sun, 20 Dec 2026 17:09:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wsa883x: manual regulator_disable() inverts devm
  teardown on probe error
--

commit 1ea5d923bd9663d8b3b8af3d79139e9fb20d7ce5
Author: Luyao Bai <bailuyao1997@gmail.com>

ASoC: codecs: wsa883x: Disable vdd on all probe error paths

This commit updates wsa883x_probe() to jump to the err cleanup label on
devm_add_action_or_reset() and devm_hwmon_device_register_with_info()
failures so that the vdd regulator is disabled before returning.

> diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
> index 64391d654a08b..deb0acc7aa27c 100644
> --- a/sound/soc/codecs/wsa883x.c
> +++ b/sound/soc/codecs/wsa883x.c
> @@ -1644,7 +1644,7 @@ static int wsa883x_probe(struct sdw_slave *pdev,
>  	wsa883x_reset_deassert(wsa883x);
>  	ret =3D devm_add_action_or_reset(dev, wsa883x_reset_assert, wsa883x);
>  	if (ret)
> -		return ret;
> +		goto err;
> =20
>  	wsa883x->regmap =3D devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
>  	if (IS_ERR(wsa883x->regmap)) {
> @@ -1660,9 +1660,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
>  							     wsa883x,
>  							     &wsa883x_hwmon_chip_info,
>  							     NULL);
> -		if (IS_ERR(hwmon))
> -			return dev_err_probe(dev, PTR_ERR(hwmon),
> -					     "Failed to register hwmon sensor\n");
> +		if (IS_ERR(hwmon)) {
> +			ret =3D dev_err_probe(dev, PTR_ERR(hwmon),
> +					    "Failed to register hwmon sensor\n");
> +			goto err;
> +		}
>  	}

[Severity: Medium]
Does jumping to err here disable vdd before devres tears down reset and
regmap?

When devm_hwmon_device_register_with_info() fails, the err label calls
regulator_disable(wsa883x->vdd) before wsa883x_probe() returns, while
wsa883x_reset_assert() and devm_regmap_release() only run later in
devres_release_all().

That inverts the power-up sequence and cuts power while reset is still
deasserted, risking back-powering through the active shutdown line.

Since wsa883x->vdd is only used in wsa883x_probe(), replacing
devm_regulator_get(), regulator_enable(), and the err label with
devm_regulator_get_enable() (as in wsa885x_probe()) would tear down vdd
last in reverse order on all probe errors and also disable it on removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220170019.3834=
498-1-bailuyao1997@gmail.com?part=3D1
