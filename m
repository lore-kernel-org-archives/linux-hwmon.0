Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035058;
	b=LjvnRBJG5vuaVFPNut2HHvrKnGbR0XVNDXQQbuOVD9/+Iu3GbrANx/SwPtCAU133dSo0
	 6u+jCedy6cOhghVnJV9cBI2I3sOrXjPtv0EYRrkhLpii4kNogLjslwu1CsVoxkrqvO03k
	 pIpXJIoRLZcLoqVSuAaWTp69WgnNbq0IMgDO95oyZ0+A9vEaZBJQv4sezrbJKz05jbCXl
	 5bqPPfoYLMf3zVhjgZhOg0jHMzwgOzH46uYygrCt0kWXQHQQCjVYXe03PbK3dqIhlON/Y
	 hfTC+6+STxiDHPnGhm5pVHVhIn5z4Wt4gL1grV8z88YU8tTmm8oVi7SmPlAlk/MYk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CY9dq7TvPj6FOuaJyc513u1ZRmCugg3tCuDn1Hmk5Q=;
	b=whAeqhPpfUx6mpf0uCPYN585W7sWMi3DknqFkBNOzdYH7annRKMXreejoM7jRYfr3ztS
	 P1SSUKgb+Y3kxVjYqw3a40l8ugVsTBFIS9pcLIUSqXOS0kHQJShkmjlPzMH1yQQ1kGBkj
	 JzoC6Xhl5uBZDm8E410PGuVlteFxnFF9ki1U2JDnYZdVKjynnwRnbHZ2Z0Z0/PDA6gzeT
	 auQ+TdWdBjiBb/847YkczDttKT8OVpEIPrfpjwVayBP37+qze4QbY3SEpcrYtp0r4qaMt
	 VoCoWhlMEn8Z/11wyEppMscNsUIRX8IBDzP8296N0inocY5hayXRGHaE9QJmqfNQqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+iVWzFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB367606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+iVWzFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3051F01562;
	Sat, 12 Dec 2026 00:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035058;
	bh=1CY9dq7TvPj6FOuaJyc513u1ZRmCugg3tCuDn1Hmk5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q+iVWzFgYKBdC8X20z822sV8xuF0cuSVMFONVZ8V8fXo8/8hQP1lVWRrggkoLHgIS
	 AyEqxd5aNVY9gFsZAshVgw26MfozqijSmt3v/agixIflLg04WBK6VcNY3jgYQMZ48s
	 GCL1/8lIwUTw5cK9hrqYq+v5lFbMMpWy/t1rWAvzUI/lZ7Kfldlav4sF4Z6zHLCoyR
	 ld2mTPfidsfGN8jS8+itNPzA+Mj1o3sg1q9MmudXWbuKkRSz+A3epXf2wsDBcx8c9r
	 7X6VioYgURZGDJZqauML61XqtkIj9Z6pgeKHlEf/nEKBK0v0h2Vhhqz/X66P/x+tFE
	 SGj0u5XSVll5Q==
Message-ID: <sashiko-outbox-264804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/23] hwmon: (npcm750-pwm-fan) Parse cooling-levels as
 32-bit DT cells
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bart Van Assche" <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <bc83c7aaa41aeca9ab531835577c429455ebf175.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
 <bc83c7aaa41aeca9ab531835577c429455ebf175.1797034230.git.bvanassche@acm.org>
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
Date: Sat, 12 Dec 2026 00:24:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hwmon: legacy 4N-byte cooling-levels fail in
  npcm7xx_read_cooling_levels()
--

commit 62ebfdd05a11f3f09bd5cc4ae8d415a7847def61
Author: Bart Van Assche <bvanassche@acm.org>

hwmon: (npcm750-pwm-fan) Parse cooling-levels as 32-bit DT cells

This commit updates npcm750-pwm-fan to parse 4-byte-aligned cooling-levels =
DT
properties as 32-bit cells while falling back to u8 reads when the byte len=
gth
is not a multiple of 4.

> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
> index a019330189366..27072a7288f08 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c

[ ... ]

> @@ -844,30 +845,115 @@ static const struct thermal_cooling_device_ops npc=
m7xx_pwm_cool_ops =3D {
>  	.set_cur_state =3D npcm7xx_pwm_cz_set_cur_state,
>  };
> =20
> -static int npcm7xx_create_pwm_cooling(struct device *dev,
> -				      struct device_node *child,
> -				      struct npcm7xx_pwm_fan_data *data,
> -				      u32 pwm_port, u8 num_levels)
> +static int npcm7xx_read_cooling_levels_u32(struct device *dev,
> +					   struct device_node *child,
> +					   unsigned int cnt,
> +					   u8 **cooling_levels,
> +					   unsigned int *num_levels)

[ ... ]

> +	for (i =3D 0; i < cnt; i++) {
> +		if (levels[i] > NPCM7XX_PWM_CMR_MAX)
> +			return -EINVAL;
> +	}

[ ... ]

> +static int npcm7xx_read_cooling_levels(struct device *dev,
> +				       struct device_node *child,
> +				       u8 **cooling_levels,
> +				       unsigned int *num_levels)
> +{

[ ... ]

> +	/*
> +	 * Per the DT binding, cooling-levels is a u32 array, so parse
> +	 * 4-byte-aligned properties as 32-bit cells. Fall back to u8 reads only
> +	 * when the byte length is not a multiple of 4 (legacy /bits/ 8 DTBs).
> +	 */
> +	if (bytes % sizeof(u32) =3D=3D 0) {
> +		unsigned int cnt =3D bytes / sizeof(u32);
> +
> +		if (cnt > U8_MAX + 1)
> +			return -EINVAL;
> +
> +		return npcm7xx_read_cooling_levels_u32(dev, child, cnt,
> +						       cooling_levels,
> +						       num_levels);
> +	}

[Severity: High]
Can this regress legacy /bits/ 8 DTBs whose cooling-levels array has a
multiple of 4 entries?

For a property like /bits/ 8 <64 128 192 255>, bytes is divisible by 4, so
npcm7xx_read_cooling_levels_u32() decodes it as 0x4080c0ff and returns -EIN=
VAL
for exceeding NPCM7XX_PWM_CMR_MAX (255).  That error is returned without
falling back to u8 parsing, causing npcm7xx_pwm_fan_probe() to fail.

A 4-byte /bits/ 8 array with three leading zero bytes (such as <0 0 0 255>)=
 is
also silently misparsed as a single 32-bit cooling level.

Falling back to of_property_read_u8_array() when a decoded u32 cell exceeds
NPCM7XX_PWM_CMR_MAX would avoid failing probe on 4N-entry legacy DTBs with
non-zero leading bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797033821.gi=
t.bvanassche@acm.org?part=3D6
