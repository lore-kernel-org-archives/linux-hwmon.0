Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614586;
	b=gZgbX4mjS0EIwhlTX51OxeJC4NHFUrS/NqfG5i4B99ikFPX0Qbi4S/AWMU7UMwE/Jn/V
	 KV6cbAc5wON9IgDe4pluD1jQzcPBsdsQqNjg/IjO7sIVT20Ei1f8u0Xl1/Ry6n5mvd0yE
	 cjI2b8RGXodnmoohOkqbZweZZiX4enpRJgQzedKBueeASC+lrKEqjZAoNVcxcXTxQRPLa
	 WqLDOg44dIHSBY6HVxTemODGIelYdGvNPJCfKsbS/YG4I7YB+8xe9pDpdQN3ZARjr+Q90
	 fnk2VfbApclEjPCuwVr8AZPY6h8h77QS0X/Z+YLPpsGdd6Hii6wcvxZx00pWvXKIKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fOhOxyvzdMBAtSrc49OdD0uxNBSKgS4o+FxOtb9+5X8=;
	b=xhH6ENJAG8N27KEUvGCQEXORXmvZ2PyaKCSDgELPQJzcNrr1yK10rKJdhnBCZ9DPnX+y
	 jtvsmTdy2vV45sWTC6Ao98uj93PEPcXVAy1e9UYIFRKhYEgmsPrqO1jsWQ1gaXHkmV92j
	 z5oVSYU3X2gh5MDYnzhHCJuQUTyTlatfP1BY57ULxSpPyxogC4Ag1SnytybkHMWmd4Lc9
	 B+WmMmiGXhIhX3zMgGsrAAjjJku+5ofK2AQ9vTnBQHXEsbpkb6R2sSaImpgPVvnh55Tz2
	 5rgYt6jAdIi3ywnZFZ0i45M/4997EG5i10by2jrWeqLvqnl6gH41prFk7DFlaN2ZbHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eogqGAwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45668606A32E;
	Fri, 18 Dec 2026 17:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eogqGAwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D3F1F000DB;
	Fri, 18 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614585;
	bh=fOhOxyvzdMBAtSrc49OdD0uxNBSKgS4o+FxOtb9+5X8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eogqGAwfRTzkvXtA1EpQt85Zq4V6591M20wWjtipXebOvWcly2o9hJSkeAlvJte6L
	 16ZBHMXpcHb/jNTIqGsrdB1eaYwOE4lWzUSmJoPXUI4RPVD0qkTwj2MlKGFC23KThm
	 k1zCI6uMaiYRmUAoN0RO7N81g+yigAe6AjcegMcMxKMXNax7dXLD+lyukZkaM+195k
	 AwBBGTu9veu2suCsqOZJaeNgIVoYCAhrm4ht6UWF8T9nY2BItWPyzsnQJlpnOUE+IQ
	 ebnEyQHsL3ep4wu+PRxRMke3bqP2g//LCxs9fVEUCQFSAboo3tpH+l95Da0F43GMxC
	 ed6nIZ1Y4PZ6Q==
Message-ID: <sashiko-outbox-278295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] hwmon: (ds1621) wait for nonvolatile writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-ds1621-v1-v4-4-e85e803966fd@qq.com>
References: <20261219-ds1621-v1-v4-0-e85e803966fd@qq.com>
 <20261219-ds1621-v1-v4-4-e85e803966fd@qq.com>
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
Date: Fri, 18 Dec 2026 17:23:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: ds1621_read_alarm_flags() drops alarm on post-write
  NVB wait error
--

commit 07509050bc82e4ac20055f44a72ddbec9c2e2ca2
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) wait for nonvolatile writes

This commit adds ds1621_wait_nvb() to poll the NVB status bit before and
after nonvolatile register writes on supported chips, skipping DS1721.

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index 0af860545886a..03341d290afc2 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> @@ -299,6 +337,9 @@ static int ds1621_read_alarm_flags(struct device *dev=
, u8 mask)
>  							new_conf);
>  			if (err < 0)
>  				goto unlock;
> +			err =3D ds1621_wait_nvb(data);
> +			if (err < 0)
> +				goto unlock;
>  		}
>  	}

[Severity: Medium]
Can this drop a latched thermal alarm?

By the time ds1621_wait_nvb() runs, i2c_smbus_write_byte_data() has
already cleared the alarm bit in DS1621_REG_CONF.  If the wait fails with
-ETIMEDOUT or a read error, jumping to unlock returns the error instead of
conf, so a retry reads 0 and the transient alarm is never reported.

Since every nonvolatile write already waits for NVB beforehand, ignoring
the post-write wait error here and returning conf would preserve the
alarm as documented in Documentation/hwmon/ds1621.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-ds1621-v1-=
v4-0-e85e803966fd@qq.com?part=3D4
