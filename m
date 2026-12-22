Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966792;
	b=stSstHkNTy9ep7Z7E9Xjz8gWwyQOlXo0I/YYNyw2EFaIlSo40FnuBz3tyyFrwtEDYNUg
	 TVDrEGgstHNARp8ELXaVlLQTM0Gd/xZajN5k5Qm6zjajm8LAh9df2wdU/Az108f4o01CG
	 YgtGel2qPDOgVN7asTc9poA6BFbJ+7jjzQ3eG3dLufBTUazVvw2ZTlqiqOu4ERfhx/I2t
	 AfrGsQG3W8Pytl9eRRu8nV/TIPiDFHQW1u6BkgSxODAHrsXyj/L8enOuZGy5oxm52WfJp
	 fNaymJULv92m0g3vZA2eKOlVgV+BkonBVQtYa2M73vFoK5jIsZXoKRyiKqcWMz5a1iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiL4rSDr2VodJzDaTS7dAL8E+FQtAfTZmtDiH7J5UUw=;
	b=lnFHStX6smemYzYHzcsBC8C0ukYPVztUFDME4W+8f33ePMwDluE5QcOB1hswsYEsVvw8
	 uT1YVlxTEBOU1/vvj/VtnHeWvZNcIc/dTLYjSFq/AMxTITYSOcteBWDRrITk+mGYxJ7nq
	 jSct9OmHeGczMBKiT5VsrnDHIa3akyItmds462l3ELcbrenF9m5LIVG0P7ejj2wmr8/wV
	 5VxxnWxupFZIGmPzrp3jgA39r/Q6edxEUPpy22UbJHV1RgfrX/HMCRLEOLmOey1Y4FGtA
	 YPQgaQ/P0ILQrK9blId4iVXSsKIu4/1RMe0jDKj8SIVdw5qwcEKiJsjxfIVhRFAnjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HWNXa/AY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DC2606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 19:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWNXa/AY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64DB71F000DA;
	Tue, 22 Dec 2026 19:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966792;
	bh=WiL4rSDr2VodJzDaTS7dAL8E+FQtAfTZmtDiH7J5UUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HWNXa/AYUzP+MFhQsZCQjNChSbprzZyqP5O7aRmoQbcpJX6hDYfQjl3HQn1/qB2ws
	 RjPQxH/cdjnYuEfF7W4eNXgLyecaOtZSLARUg9jJhtsNJMddX2GgmQxL6gzPhGLSPx
	 m+DYA4qwEMDOqbty03V1EqWI5VRHGelSkMP50aS3OAodJu05uLNWmi7vLA8hNHM4tE
	 BGyBef5nn6LKfuIlIDwIN9cMFRM/U01MHR35RWv67CrZZ1W8QYPZYeWsEztgrdPLPe
	 jeoho5SsEmghzTImB2o5C0DnigdXVkEyKwLXQgPI6UBhTQkvK3mxcL4rNbtf2ukmSm
	 5T8ae7FQciOrg==
Message-ID: <sashiko-outbox-284865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vegard Hagen" <veghag@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261222190603.2223-1-veghag@gmail.com>
References: <20261222190603.2223-1-veghag@gmail.com>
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
Date: Tue, 22 Dec 2026 19:13:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: (it87) it87_temp_is_visible() reads EC unlocked on
  wrong bank
--

commit 2d663820e002c52a341e6ff74857ec74f26a15ff
Author: Vegard Hagen <vegard@stonegarden.dev>

hwmon: (it87) Select register bank 0 on IT8613E

This commit adds bank selection support for the IT8613E so the driver
switches to register bank 0 before accessing the chip and restores the
previous bank afterwards, in the same places where SMBus accesses are
disabled and re-enabled.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index d0bfc8e3fa088..4d0597f23d805 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -3842,7 +3894,7 @@ static int it87_probe(struct platform_device *pdev)
>  	/* Initialize the IT87 chip */
>  	it87_init_device(pdev);
> =20
> -	smbus_enable(data);
> +	it87_end_access(data);
> =20
>  	if (!sio_data->skip_vid) {
>  		data->has_vid =3D true;

[Severity: Medium]
Does restoring the firmware bank here break it87_temp_is_visible() when
devm_hwmon_device_register_with_groups() runs later in it87_probe()?

it87_temp_is_visible() calls get_temp_type() without it87_lock() or bank
selection, so on an IT8613E left in a non-zero bank it reads the
temperature configuration registers from the wrong bank and can spuriously
hide or expose temp1_type through temp3_type.

Because earlier sysfs groups are already live while it87_temp_is_visible()
runs, a concurrent sysfs read via it87_update_device() can interleave its
indexed I/O in it87_select_bank0() and it87_restore_bank() with
get_temp_type(), corrupting data->saved_bank or misdirecting bank writes.

Since this patch carries Fixes: and Cc: stable@vger.kernel.org, it cannot
rely on an unmerged series to close this gap.  Bracketing get_temp_type()
in it87_temp_is_visible() with it87_lock() and it87_unlock() (or caching
the initial sensor types before it87_end_access()) would handle both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222190603.2223=
-1-veghag@gmail.com?part=3D1
