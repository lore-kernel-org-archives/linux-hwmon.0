Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660864;
	b=fEZH/IsRrYicqpt+U6S8MOgwozz2UM6/hR8gZh3O5kOhWwWZa/2aohvwlJxui5+oX5kZ
	 o3FTASR5rh3g32pcrsKGtaRlRGdMoG+esl+oz0aVZzHKiHVz4pCg2p7wT6YcdajgPsZOV
	 R7syAcac8gd0XbZDMLaZdFhxDrRHxTx/I47Ftba70oF0crS6KHHsGythsr3ZojAidF0EK
	 nkJ5jJGHbym97IMmWY+FZalLIfJ8EVW28PB7a+otH9Q6z0goc55miDphObgnHgohGvP3Q
	 1TxeNCjyguXKqtaYN/wq34x5D8dztqVDpoDbuemnrQqbddATgv6koZaDRtnHUP+vdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HANPIsupkvi+x1OwOocYGbsi/gfUUSDj8bSnMGrDZes=;
	b=MNSsnyJZlrHCp/hjPtf1NqOHiZIQ5Xe5cPHCgslvaygw9++ylqN+W7wrW2OwDMkXRgt6
	 smqmWIkQoJwyvS3PEF9jW6L6WUSHMEN/tLiZOEGnlShrA3ZIThcH0F3IRf1NXYAQzddgx
	 3nPqIaGL0HR8b9a3DTbfoWJAYAcFWY+9qKzV6YdN3AtE1RzJ/4XJEu+3I+sUhG0On91Nd
	 dE8lYFV9F8j9lFUpDNQ5lUqabYmZR4DXHoMsyYlUoOtto6ccAGhSh8r5U+y+dIPj0xT8M
	 Fpi+SbPJ8aEPcV7DhrjOtzlZQF+yCxRGWDQU04OHTT2rdBcIIgfA3Kjc/U+xMsjiPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdHiS5HH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B2F606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 06:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdHiS5HH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB691F000D9;
	Sat, 19 Dec 2026 06:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660864;
	bh=HANPIsupkvi+x1OwOocYGbsi/gfUUSDj8bSnMGrDZes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdHiS5HHl45U93ct4LumvfxT3ZO29bFoY27EAQLW7OI92kpFkAoum1nBDovMd1V0A
	 JW4u1pn3cSxgBmNgb9pchJWCcgOPFOszCwPSe95yrqjRk9U8QWdpnPDWrLKh4IIseT
	 O1buZOpruw6BT7mVLabgHzKfig3KFkRDE/IiWPKaW3fSV/jgRMA7kPc1XLeLmPiwj+
	 BjWD5haznbUAhCE84KOje+Hn6uq8vWIIwoCJLLJqS3KaSMko0LDkYpcgF6WXZtzVyx
	 kIV8ybv+QP772nBs6HZHW41oGX9yw9Az8BItKmH+8JklsRiGS9nlvacKl3c1CwmW/a
	 1NpxJin9r0vSQ==
Message-ID: <sashiko-outbox-279090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (pwm-fan) Turn the fan supply off on forced
 power off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261219-pwm-fan-suspend-supply-v1-1-2ac258296dd5@gmail.com>
References: <20261219-pwm-fan-suspend-supply-v1-1-2ac258296dd5@gmail.com>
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
Date: Sat, 19 Dec 2026 06:14:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: pwm_fan_power_off() early return skips forced power off
  when stopped
- [Low] hwmon: missing Fixes trailer for commit b99152d4f04b
--

commit 3b5f40451b01be3cbf4543e7168fdf0cc89c0f6d
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> hwmon: (pwm-fan) Turn the fan supply off on forced power off
>
> A forced power off disables the PWM but leaves the regulator enabled.
> Across suspend the fan then stays powered with no PWM. On boards where
> a low PWM line means full speed, like the NVIDIA SHIELD Portable, it
> runs flat out until resume.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
This looks like a fix for the suspend regulator regression.  Should it
include:

  Fixes: b99152d4f04b ("hwmon: (pwm-fan) Switch regulator dynamically")

> diff --git a/drivers/hwmon/pwm-fan.c b/drivers/hwmon/pwm-fan.c
> index f21150a566254..13bb9b51521d1 100644
> --- a/drivers/hwmon/pwm-fan.c
> +++ b/drivers/hwmon/pwm-fan.c
> @@ -184,8 +184,10 @@ static int pwm_fan_power_off(struct pwm_fan_ctx *ctx=
, bool force_disable)
>  				    state,
>  				    &enable_regulator);
> =20
> -	if (force_disable)
> +	if (force_disable) {
>  		state->enabled =3D false;
> +		enable_regulator =3D false;
> +	}
>  	state->duty_cycle =3D 0;
>  	ret =3D pwm_apply_might_sleep(ctx->pwm, state);
>  	if (ret) {

[Severity: High]
Can the early !ctx->enabled check at the start of pwm_fan_power_off()
bypass this force_disable block and still leave the regulator enabled?

In the default pwm_disable_reg_enable mode, stopping the fan with
set_pwm(ctx, 0) clears ctx->enabled while keeping the regulator on.  If
the fan is stopped when pwm_fan_suspend() calls pwm_fan_power_off(ctx,
true), it returns early and leaves the fan supply powered across suspend.

pwm_fan_cleanup() hits the same early return on driver unbind, skipping
regulator_disable() and triggering WARN_ON(regulator->enable_count) in
_regulator_put().

Note that if force_disable is allowed to run when !ctx->enabled,
pwm_fan_resume() will also need to restore the enable_mode idle state
when ctx->pwm_value is 0, since set_pwm(ctx, 0) currently returns early
on !ctx->enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-pwm-fan-su=
spend-supply-v1-1-2ac258296dd5@gmail.com?part=3D1
