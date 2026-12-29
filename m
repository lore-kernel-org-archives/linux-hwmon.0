Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540435;
	b=XzhTU3lcC8ZUGgn/bs+wWl6Zf+d7GyO/PKqye36mR65QkQ5gzPpjv22ATpYJ3RBM8Nfc
	 9CN0ymrVZZiOLTpnNaQDSzmJoPGRvllXL25o6Apd09EhNstiyZGlzWOj6OpfTDoa7oafu
	 S5k+7HG6078eQUOhFSSeJaaCbQX5Q6ymyN/g5AM4gVp9IPOV1QgErcuz/XD1J5n+E+3rU
	 ZcvMWW8SaWRJzq/VlZIcQmrh8UXJq/WKtx3SPmbUx88rPBeT3Vlgbjy3+sJi2AO8zW1G5
	 rtITNkUwt5j8eckviPSa4FHF1PZJ75DjbNHrhlEwITSvtBK2h7/vgZ030P3U+fjjM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AuPHMP1Za6LjHMEI3rqMhBeNPLsZKKDsJukA5yXLjQg=;
	b=RCjySbN7Qqb/EyvNHfWLSebzPmNBs09jqHTy+O60ub9pstJ+B0NZeIbM3jc84wHMKhex
	 swcVmL7c51LFQEQ1Kgwr8iUesZZ9XXHKXyU2+Ft0sVv0uHkkwmTwrP6ZYYFSpSfP0FdpG
	 mNHIFMhvYX1ZH2rZ8PjJ5SnXqy321yQGEf06EFZcXZq17p7e3iu832OKsGX1333FY2vuX
	 EJsfXKKathdJmA6yVp5RQXvOdBJ4HXg82QQkFSVedksUih71NrOqoqAMqkAImZUuLVCct
	 m1yNPpYD9koTlu67wiuVFXa6C19uo/+64PKCXpMwNWiu0AZKgbfS3XT+vVTWSgo8W2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcWes0F6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEBB606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 10:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcWes0F6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6501F000DB;
	Tue, 29 Dec 2026 10:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540434;
	bh=AuPHMP1Za6LjHMEI3rqMhBeNPLsZKKDsJukA5yXLjQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gcWes0F6IjfkfsrJ0KllmXLgtyzjVY7AE3+g9950MQ19mPXSQGKhuv4ERfI98uhIf
	 1LRZ5TF+/nrpSpwlC9R20NKdAlhVWZ8OwdFiZldlUNWUOGGVWGfmIP93z9tweecwSX
	 xD7CP1OOD6/E03x5oSwTZ0ZhEeSMN6cC8LBLoD2iJwQrswApe4GP2a23cQcclob965
	 gzmVbDC5Zt0C8ATzZ6LMleLpSsGljRD/ID74IRmvk3GmFxARJpxOTHEkKvU+nbIVt/
	 Xw3fzFKn+aX628dyo1uy3Sjt6Cd5DfiTwm8AlEJBetf6Um8dC1YPOwZRlbcFF/8hrs
	 xdGPWHad7Ug4g==
Message-ID: <sashiko-outbox-291360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] hwmon: (pwm-fan) Rewrite the PWM if it does not
 match the cooling state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mao-Chun Chen" <c6h12o6james@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229102550.113291-1-c6h12o6james@gmail.com>
References: <20261229102550.113291-1-c6h12o6james@gmail.com>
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
Date: Tue, 29 Dec 2026 10:33:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: NULL dereference of pwm_fan_cooling_levels in
  pwm_fan_set_cur_state()
- [Medium] hwmon: unlocked pwm_value/state access and TOCTOU in
  pwm_fan_set_cur_state()
--

commit 94a79a5d4ec17b04fee6e4b7737e162df6c1c3ed
Author: Mao-Chun Chen <c6h12o6james@gmail.com>

hwmon: (pwm-fan) Rewrite the PWM if it does not match the cooling state

This commit updates pwm_fan_set_cur_state() to return early only when both
the cooling state and the current PWM value match the requested state's
cooling level.

> diff --git a/drivers/hwmon/pwm-fan.c b/drivers/hwmon/pwm-fan.c
> index f21150a566254..ea7e6d817f432 100644
> --- a/drivers/hwmon/pwm-fan.c
> +++ b/drivers/hwmon/pwm-fan.c
> @@ -420,7 +420,12 @@ pwm_fan_set_cur_state(struct thermal_cooling_device =
*cdev, unsigned long state)
>  	if (!ctx || (state > ctx->pwm_fan_max_state))
>  		return -EINVAL;
> =20
> -	if (state =3D=3D ctx->pwm_fan_state)
> +	/*
> +	 * A write to pwm1 can leave a PWM output that is not the cooling level
> +	 * of the current state, so check the output as well.
> +	 */
> +	if (state =3D=3D ctx->pwm_fan_state &&
> +	    ctx->pwm_value =3D=3D ctx->pwm_fan_cooling_levels[state])
>  		return 0;
> =20
>  	ret =3D set_pwm(ctx, ctx->pwm_fan_cooling_levels[state]);

[Severity: High]
Can this dereference a NULL ctx->pwm_fan_cooling_levels pointer?

When the optional cooling-levels DT property is absent,
pwm_fan_get_cooling_data() returns 0 with ctx->pwm_fan_cooling_levels NULL
and ctx->pwm_fan_max_state 0, while pwm_fan_probe() still registers the
cooling device.

Writing 0 to cur_state via cur_state_store() previously returned early at
state =3D=3D ctx->pwm_fan_state, but now evaluates ctx->pwm_fan_cooling_lev=
els[0]
and causes a NULL pointer dereference.

Guarding against !ctx->pwm_fan_cooling_levels before dereferencing it (not
just inside the early-return check, which would fall through to set_pwm())
avoids the crash.

[Severity: Medium]
Is reading ctx->pwm_value without ctx->lock safe against concurrent hwmon
writes?

Thermal callers hold cdev->lock and hwmon callers hold hwdev->lock, so
pwm_fan_set_cur_state() and pwm_fan_write() only synchronize via ctx->lock.

Because __set_pwm() updates ctx->pwm_value under ctx->lock, the new unlocked
read introduces a data race and a TOCTOU window during start-from-stopped
spin-up (when ctx->pwm_fan_state, ctx->pwm_value, and cooling_levels[0] are
all 0):

CPU0                              CPU1
----                              ----
                                  pwm_fan_write(..., 30)
                                    set_pwm(ctx, 30)
                                      mutex_lock(&ctx->lock)
                                      __set_pwm(ctx, 30)
                                        usleep_range(...)
pwm_fan_set_cur_state(cdev, 0)
  state =3D=3D ctx->pwm_fan_state
  ctx->pwm_value =3D=3D 0
  return 0;  <-- skips reset
                                        pwm_apply_might_sleep(...)
                                        ctx->pwm_value =3D 30
                                      mutex_unlock(&ctx->lock)
                                    pwm_fan_update_state(ctx, 30)

In addition, because neither pwm_fan_set_cur_state() nor pwm_fan_write()
holds ctx->lock across both set_pwm() and the ctx->pwm_fan_state update,
interleaved calls can leave ctx->pwm_fan_state out of sync with the hardware
PWM and ctx->pwm_value.

Holding ctx->lock across the check, __set_pwm(), and ctx->pwm_fan_state
update in pwm_fan_set_cur_state() (and across __set_pwm() and
pwm_fan_update_state() in pwm_fan_write()) would serialize both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229102550.1132=
91-1-c6h12o6james@gmail.com?part=3D1
