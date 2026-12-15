Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373505;
	b=eKlVrUfizv6i74O4gRIG+OnGx7Zo0dcpAyKwQHIREWTvr/nKC+Zg0D6LNWweXF1H2Ohi
	 uq7AU5ugGEUYslaV7arha2GbTE2j0GYkkaCjg5k7Ju0UfYLQF0kOfThEidX4Hzbv7rNLK
	 vMzIQDbaOyLJq9za47T3aAmIsEvKezNca2wq/ZcokggaUvX3I0n18YpUwKUrChzQDlXDf
	 89xqDik7u00D1dSMQrWDzjfvseaKk1bnRTbackJBts021sybNNGxw7p3QUqw5gIy2VlQB
	 X/wqICWoL07XFzuoQDmdSQPu0x6UQaipId8w8bZfPtxT4x05N5V7zNYM9EbycIJ81ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LY77bszEZej3LI2iElbsE6s6OFt4VmtNBISaNRdg9Kk=;
	b=2zaX/sWtov+yesOr2qlOKSHd1aqboIyHW3b8MjKngUVFUhHO+2mJ7VtcLSigkvpdW45j
	 NHBNG6h8Y6UzFT4ScSjB3dWILBQ7MLsLsawai7Zsb5dYftZVuG9K1BQSkZ81m8176wI9q
	 p4qL7euEYW7nYPysP9SgGPik86ac7JYyRFa3AkaxJgpJS47J/b83sm0a5fd8A57JS9z18
	 zZcfxfu/X6295ZV2XlFh5w6VGhj3artbB49pANjHTSJvFuzYS5Xl1xpHHmh37CDln7kWp
	 WnGzzi8pufv4ZyPJ5sZbDzT1bprWk8j5J0O0UNHtMDQdSU6Z+Gfoc4DH6UbOcxrsaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCGZ3fT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CF7606A322
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 22:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCGZ3fT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666001F00936;
	Tue, 15 Dec 2026 22:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373504;
	bh=LY77bszEZej3LI2iElbsE6s6OFt4VmtNBISaNRdg9Kk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RCGZ3fT9shDtXuhhGLeWLwzYdNmwiIlz8vLUY37XaPf3uYogs8PXIdGwLx4+7lQq0
	 V4N6bkVykOUROea10Z4d3pTN/Hrtjdc6bZxg6cjytmxtKUmBqfOYXa0JyJzJEHLte+
	 cB8/jx/STpElUBh+nXWP2soqrxDkf8vu/2VPklmYNl3aM9PwU1CkP9Q8xfcvhQKPt1
	 rJPl/CgYObrkD+WEJXNCpkcTVoo7hx6wqxM61aoQDv8Kxlnh1Pp81fpneNF7hvs7Qp
	 JSDd4ZwUKp+RJ0BXvIf39I2mtwmShq9mC28SLEj/731sxNaXX/P8gXqZAF3pK2dNz/
	 9Zcu8ik2kPDuQ==
Message-ID: <sashiko-outbox-271517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with
 NCT6687D
Reply-To: sashiko-reviews@lists.linux.dev
To: bizzehdee <killallthehumans@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261215221920.147435-1-killallthehumans@gmail.com>
References: <20261215221920.147435-1-killallthehumans@gmail.com>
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
Date: Tue, 15 Dec 2026 22:25:04 +0000

> MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
> their fans and duty cycles through nct6683, but the duty cycles are
> read-only. These boards control fans 1-8 through the same registers that
> the driver already uses for the CPU and pump fans of the NCT6687D-R: the
> manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
> the configuration phase handshake through 0xa01 and 0xcf8.
>=20
> The out-of-tree nct6687 driver has controlled the fans of these boards
> through these registers for several years.
>=20
> Enable fan control on the fan outputs of these boards, so that
> pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
> already documented for the NCT6687D-R: pwmN is only writable in manual
> mode, and fans set to manual mode through the driver return to automatic
> mode when it is unloaded and to manual mode on resume.
>=20
> Link: https://github.com/Fred78290/nct6687d
> Signed-off-by: bizzehdee <killallthehumans@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215221920.1474=
35-1-killallthehumans@gmail.com?part=3D1
