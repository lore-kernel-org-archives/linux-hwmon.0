Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058935;
	b=HiSQSXATuhIC+VpncFi8wg0b8jh4RE2h3gYrBCPVJrOETFK9zztTePDDhLJbGWjLXBEG
	 zIzIz7t+M6+M4DfRkUgNIMLRypYaMxRDmvVeehy3zfNjwaqQsv04XWCgdj6jrehNFmW8A
	 /jIWAq/5ZOIr7GXBBID0GEeB5otamnybPC9QKUdMHMVyJ5rjSUeG5XHQOywEGjnJwsfeS
	 FH/ywzDaNBNZyM8iAPq3FYK+Nq+wnUuFukEzSPyD+hWGaOMEqqI/XlqQ4JePtaaaXwV8d
	 Pd3npFx5yo6QxI6mCk3i/wSxXyayYjB4iBDcIA/qwraP48n2o0sQIDfT8vHuLiAFZeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LdRXoK5CKoOahhNohK2iuEf8lGafQldddPuAAKFYrWs=;
	b=p+QB0Pp7ibFi91iXK3hKy+iGa0j80v0CsyC6vR432xeKH0MZRNOLFV6Ozuv0SD29D9YM
	 5tvTNRs4bdmJ4FVaA2aytxQf2hYrc0u4OpUHGJFoWZTIM6Czlhnei4e+B8/eRYqC5UPhl
	 ptYSbLktof+Tldsl7YXsxpTyAhOssc/nQw0XSpsdKVCs+WYroYzuKk5znAZVl3Iqcfkq5
	 S4TjhESuyt5M61CaM3V31pb8KWELNtV3JF4Z8Pr6KZl+3H3HMGbMGAUmuG5SqAjYPqZTB
	 LhVK9/MMJ4GtU6hv1jc5CJ6pCsFJcZBOjofG+tAGyCvD/DKPf6r0lgHM4sqtVyKvbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLlshRrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF744606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 20:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLlshRrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C65B1F000D9;
	Wed, 23 Dec 2026 20:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058935;
	bh=LdRXoK5CKoOahhNohK2iuEf8lGafQldddPuAAKFYrWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CLlshRrpbGYMxHoSh0kMkHKs2TG8V0XE52GwMCmKIJ+daURkEko0UpSm2JzD61++Q
	 +VzlaxSJtuzvExW/5iH+YN2cNqc3f0q/V5hKaAh9wjeWiq5rTVln0oSmLMoXbgnGwi
	 4JOGNhAD+RuW+izrBJ+qadxAPeYuO3XjTdQSecCTew7Wd8yl8AygCQNqFay/X5/o3a
	 oHUSDCHrjmEGQ0CUzc5q9Ig9CNzL1WMHIgLZbcgQ6V1Q7zdkTzEfPoKpjelg64lCsj
	 3bbDfDrlr3JgwL1U+9JSU+4Gi6skg5UgtpIEOnJf9264EDUIRZct5b4ky9khnfwB2E
	 d02bjdd6jb7bw==
Message-ID: <sashiko-outbox-286588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] hwmon: (it87) Restore start pwm value when
 leaving manual mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223202922.1968227-2-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-2-brian@bmak.me>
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
Date: Wed, 23 Dec 2026 20:48:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: it87: set_pwm_enable() leaves cached pwm_duty stale in
  auto mode
--

commit e5812948624806a068abb48b8652befd5b49f4c4
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Restore start pwm value when leaving manual mode

This commit caches the automatic start PWM value while a channel is in
manual mode on chips with newer automatic fan control, and restores it
to the shared hardware register when switching back to automatic mode.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index d0bfc8e3fa088..f05fbc8e2f3da 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -1775,8 +1788,12 @@ static ssize_t set_pwm_enable(struct device *dev, =
struct device_attribute *attr,
>  			ctrl =3D pwm_temp_map_set(data,
>  						data->pwm_ctrl[nr] & ~0x80,
>  						data->pwm_temp_map[nr]);
> -			if (val !=3D 1)
> +			if (val !=3D 1) {
>  				ctrl |=3D 0x80;
> +				/* Replace manual duty cycle with start value */
> +				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
> +						 data->auto_pwm[nr][0]);
> +			}

[Severity: Medium]
Should this also update data->pwm_duty[nr] to data->auto_pwm[nr][0]?

Earlier in set_pwm_enable(), it87_update_pwm_ctrl() populates
data->pwm_duty[nr] with the manual duty cycle.  Because
it87_update_device() caches register values for 1.5 seconds, reading
pwmN via show_pwm() right after switching back to automatic mode will
return the stale manual duty cycle instead of the restored start value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223202922.1968=
227-1-brian@bmak.me?part=3D1
