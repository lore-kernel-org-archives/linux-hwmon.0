Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174441;
	b=FatliE9BN62dQPq/TAyRGRl730+dHPUKM6oCNe/6c70IfuXZgL58KorYVweXzgI/4RaB
	 jhcZ+zE/nXvMCIj4iaRlTsZprpYSz4Jd+JpD/8m+HmJASE2NM+4TpYK8fsigs2VDOGp24
	 jtGD4MbUSCxesIQfzli9SEG4yfq5PNWaiRcIM26mtQa2n49yTNeNbAiCezZElWBXd9TcE
	 u15GkFGo2pvqKJ/o7I1/u+Qs4hK1Ugee/RUjY/4dGZgxzRvIb5SsM6VQL48Wv88Z7FX3J
	 I+S+/UKPMpfzDnMa+syc1NQD5oF/lrxMX3Qr2VnObgQhlGYpoRdGitlomqDL4rdwnIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ajxDZZSkNMBLcjAp4eCiSZqeSh1NnsQxjuv16CRQl9M=;
	b=J1H6h9CJwFn0SDbjvfrQBvmpabwZRVp5F9Fs6HQk5JB9FEGPx2bPEvtMIyjaUb4TjjyG
	 ud0dA+Keh9gQxp6TEWFUuk+M+985dlc5magWUw3MyhxwKX72sY0P/ETX8auQTWCn9ASSk
	 7I+U4E79BtKnUZsc0+0fgxS2r5Bx5VEag7VfVJo69+t+NvBq3CNjTsOaUtjIfSKW7nDQl
	 j3xqyqI0zE7MJfHAaHElPf1bTxSg2pDvMDjaDu1H3LPez8lYtiCbRzrb707ZaXXOLR5+H
	 uH7c7U8eK1FBNlt8TFXvErspGCbccKHOssWIu4xRFKHXksrWyvfKvw1otH9y+608dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUblMPW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E621606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 15:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUblMPW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81601F01563;
	Sun, 13 Dec 2026 15:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174441;
	bh=ajxDZZSkNMBLcjAp4eCiSZqeSh1NnsQxjuv16CRQl9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NUblMPW5zr3n/6ZcsqqAT8jkhjyq72o1wLF1+AMMj197zJCD32H8Tf0TrGnrC9uyd
	 bg/jPVnYQH6M0TC6/XTIOpYCew5elQKO8qcQhA6zqFaWbU5PuxQgyDiU054gzQLsbb
	 TTJ7vaTy1W8u+RFmJotKGznMx1Uk5glIsk204bvlRvnxr4k3eIwyyDZWLJIfq2V4eN
	 oZL2ExpSPzafZ+XqH/ME5PGn9FWll117pTP4Ih5scnn90De/7mwFv24eymHclVbhvM
	 5V/vchuQyevkMTtw4ZjZxkgF+P6p+Sjrn7acEIXbnSxD0k2BYc6gPqIcHCMIfcYKcp
	 lZHEi/UZxChTw==
Message-ID: <sashiko-outbox-266876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] platform/x86: bitland-ec: Add driver for Lenovo
 ThinkBook 16p Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213145730.1770845-1-ldominguezvega@gmail.com>
References: <20261213142924.1736593-1-ldominguezvega@gmail.com>
 <20261213145730.1770845-1-ldominguezvega@gmail.com>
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
Date: Sun, 13 Dec 2026 15:07:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/x86: bitland-ec: direct hwmon registration outside
  drivers/hwmon/
--

commit 5355e6ff6b9a57084876b2cf8686b834335ac854
Author: Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>

platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2

This commit adds the bitland-ec platform driver for the Lenovo ThinkBook
16p Gen 2 to expose fan monitoring, full-speed fan override, and battery
charge thresholds via vendor EC RAM commands.

> diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bit=
land-ec.c
> new file mode 100644
> index 0000000000000..926514bb3628d
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-ec.c

[ ... ]

> +static int __init bitland_ec_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "bitland_ec", ec,
> +						     &bitland_ec_chip_info, NULL);
> +	if (IS_ERR(hwmon))
> +		return PTR_ERR(hwmon);

[Severity: Low]
Should the hwmon part of this new driver live in drivers/hwmon/ instead of
registering directly from drivers/platform/x86/?

Hwmon subsystem policy is that new drivers registering hwmon devices belong
in drivers/hwmon/; registering them directly from other subsystems breaks
layering and bypasses hwmon maintainer review and Documentation/hwmon/
guidelines.

While existing drivers outside drivers/hwmon/ are grandfathered, a new
multi-function platform driver should split its hwmon support into an
auxiliary device driver under drivers/hwmon/ (or live in drivers/hwmon/
with secondary functions implemented as auxiliary devices).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213145730.1770=
845-1-ldominguezvega@gmail.com?part=3D1
