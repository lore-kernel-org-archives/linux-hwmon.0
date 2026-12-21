Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892271;
	b=J+QSGUgMEQ/b3aJTF0crpOxE5onr87Ngnq+zpUC81//Zam6wUZpDQtp/kAbZi81UUyCw
	 CDI4tvXFf8uzOF0vt6T8aQzGEkrpot4XXXWOjH3/NLA+EbxMwBLL7TTrlpmIxpJlrDxcs
	 arh0OTxht69U7V8UrW66mtnu99liBNJ/gwJbThsd5uKoH0sXUeH//disPlbmIzAfJxnXD
	 bI2trDkRKIk6E3uynHmBKtlIQtKzQJAaauOuOpjFrX6o8Cf+GhtjToHRilXQ4ina8Lh37
	 na95F6SV83zZ0Btg6Kurp/GCSU8618Ea5JqUYfr3Tv9rQt25TPD7pUfqakXgpapSr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1GhMk4zVGJS5bPGKG4XWMzEirr/HdR2ZCYqy7Mb3tZg=;
	b=bFqaXPddQR8G9pzmOFZpe69MfpurZC859azkBwH/xusIcyca1xwonHz/F/nsCq/IASZp
	 BFfdlDM3llGXNKSEOYyr0mZpeBQwyGI2PNppAOieH5Ox5qAEMJLG9YPmz6T1nQvl2MOQN
	 T94XauTHxYOjobOFwepCDWhVpGss5nVwCVqdVgGA6WT/vOGMhndnW0qhl6rb1AfxzH/Qn
	 Hf8jxtCOKOd2vRxFF7kRZXPauYjWMQiG6ScR5k+V9y8Eiv+z/WWldMbkMIBPHzEN+e4we
	 XTy2U5z5j+pN6/RUqJwotB7jflKr3rI9s9Ry6WPaHPZUKDS6WWP7D8bNn/eFG5ASgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DczvfxSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918E1606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DczvfxSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE4F1F000D9;
	Mon, 21 Dec 2026 22:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892271;
	bh=1GhMk4zVGJS5bPGKG4XWMzEirr/HdR2ZCYqy7Mb3tZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DczvfxSp0p8ldrfgO40XD/j45oRlUVMHwq8PwteO1beFVmHFBNjDZz8tItDsV+r04
	 HdEwnCIPSUWt+lxuaGMo2pQI4S203lU7b7Va2HFwMXzXTb+B/xUGf224pp61+1g2P3
	 UeevazkCxIMsqpEj7/s+FYVtPQLxaLNgzihVElS+ez7yeZQwa83b7ufWBFCKQdrMMc
	 703lFI1BFgvT4Z7eOxF/xd5G+IrPUANncEmgRNfBXpzIgwJim9BcMyrDz6OZDEm+hM
	 NAPLgBI9K1qcKElJP2HfODP/sgqxwKEAAPTwF3FzREn4AcOLpQan3XOT8xmvsSnwF6
	 ki+m82puN+UMQ==
Message-ID: <sashiko-outbox-283406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] hwmon: (it87) Restore start pwm value when
 leaving manual mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221221542.12374-2-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-2-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 22:31:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (it87) set_pwm_enable() races with lockless
  show_pwm_enable()
--

commit 2a3e065f3faa09738b255348be29757cd07ecd63
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Restore start pwm value when leaving manual mode

This commit caches the automatic fan curve start pwm value on chips with
newer automatic fan control so manual mode does not lose it in the shared
register, and restores it when switching back to automatic mode.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index d0bfc8e3fa088..e72271800f7f3 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -1775,8 +1788,13 @@ static ssize_t set_pwm_enable(struct device *dev, =
struct device_attribute *attr,
>  			ctrl =3D pwm_temp_map_set(data,
>  						data->pwm_ctrl[nr] & ~0x80,
>  						data->pwm_temp_map[nr]);
> -			if (val !=3D 1)
> +			if (val !=3D 1) {
>  				ctrl |=3D 0x80;
> +				/* Replace manual duty cycle with start value */
> +				data->pwm_duty[nr] =3D data->auto_pwm[nr][0];
> +				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
> +						 data->pwm_duty[nr]);
> +			}
>  		} else {
>  			ctrl =3D val =3D=3D 1 ? data->pwm_duty[nr] :
>  				pwm_temp_map_set(data, 0x80,

[Severity: Low]
Can updating data->pwm_duty[nr] before data->pwm_ctrl[nr] expose an
inconsistent mode to concurrent pwmN_enable readers?

it87_update_device() drops data->update_lock before returning to
show_pwm_enable(), so pwm_mode() reads data->pwm_ctrl[nr] and
data->pwm_duty[nr] locklessly.  During a full-speed (0) to automatic (2)
transition on a channel without on/off control and auto_pwm[nr][0] < 0xff:

CPU0                                CPU1
                                    show_pwm_enable()
                                      it87_update_device()
                                        /* drops data->update_lock */
set_pwm_enable(val =3D 2)
  it87_lock(data)
  data->pwm_duty[nr] =3D
      data->auto_pwm[nr][0]
  it87_write_value(...)
                                      pwm_mode(data, nr)
                                        reads pwm_ctrl[nr] (0x80 clear)
                                        reads pwm_duty[nr] (!=3D 0xff)
                                        returns 1  <-- torn read
  data->pwm_ctrl[nr] =3D ctrl
  it87_unlock(data)

Because data->pwm_duty[nr] is updated and written to the chip before bit
0x80 is set in data->pwm_ctrl[nr], a concurrent reader can see the
intermediate state and report manual mode (1), alongside a data race on
the cached fields.

Similarly, in set_auto_pwm(), calling it87_update_pwm_ctrl() before
storing the new value temporarily writes data->pwm_duty[nr] into
data->auto_pwm[nr][0] before the register read completes, racing with
lockless show_auto_pwm() readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221542.1237=
4-1-brian@bmak.me?part=3D1
