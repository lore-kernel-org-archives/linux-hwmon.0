Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608097;
	b=reZ+2yiLkBPa/mq5eLxwDoBO+jUN+Gk2odIoGJ9RsZ8RWpc2JiNRSlGeIUS162U9ir40
	 1gazSY0Okv0hY80SkWncfZtmYzDaSFkd/Ii/xBb2OSQTw5EyUFU8qr+k447eMH/RKWGmA
	 o30Zkc2wQFs9UY005hUnZlR00teecm6snbnepTAYUUnfrTD9Rr7Fl2rIMleBoTQMKG1Jb
	 SbeS5LyOaHFdxMKUewXxEr9+MLqA33tCDBCAn9U0ivfH88XX5NVNwPkhW2nQaQ7Kom1XM
	 KqZlbziqMWogc/Xh5J0aAz0nGSjkdVO8Gwut+IuivhTjK0KLXeLU5drRCQJHtlKWekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DCapxKBdVo5gBWxxLjd+nHk3tfFLX7NC0kxkFYqRARk=;
	b=xpBitSvcGdcbtV45u1JeO08b+3kPxBK4hJ1ocPja2cgay6B+Hl2/zI+i3f+6fyyqSBuj
	 Yx+ZHJFSKGmajOzDq45nPBspYR90diLCCCX9zlUbnSZhl26jUEo0534rcPZA4+NJ1LkXA
	 4/lCZjoGU2/J7oQmY3nORcLj9irAH8EjG88AKmTjyKIActSqzqh1Dmu5LSSsQgmlUVuCK
	 12nh6Tk89211D4MqvsQDZthFIpoYHrUK8kDOwNHhn2fFuyq5ZvUum3S2MXldRLsuqVKag
	 UC96deVGWGboFyGIzSPSDSBgLFXrx8AcbCjMekj+wVXlcNOirED1awnFlxtBo8nDCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyKz97L+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933F5606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 05:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyKz97L+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0151F000D9;
	Wed, 30 Dec 2026 05:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798608097;
	bh=DCapxKBdVo5gBWxxLjd+nHk3tfFLX7NC0kxkFYqRARk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OyKz97L+pfYCcSBMrmGsAaA6hLk/aeXo4ebA9XfsrUQH9sJdJ5/X0LTxvFeohHYnU
	 ZCA6aYnWxqw85SWrnw/YNV7itEX+mkHmhXXMZylgv1L37DP0TvRrPhyIP6c84f+a5R
	 PZ0X25QuOrCMwiGGwfoyu8msn372L14OxH/jgOt+W/d0mlkYYJHsvjA54v9MJ1G6fW
	 DJP/R0BcUSIylRMlDcbDd+JhtAkNA0G/E8jGDJ25dIktfwvxCBts63jXOZvrJ5jefq
	 y7WYywiSX+f7u5vqarSiiM8BwUUYx5wf/EssXYx0iNO+oLeldXzUhXDbteNQsm2Ijt
	 p5atcBqfiFjlA==
Message-ID: <sashiko-outbox-292309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (stts751) Use the second high byte for
 temperature reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiqi Zhang" <zhiqizhangg@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261230051720.16346-1-zhiqizhangg@gmail.com>
References: <20261230051720.16346-1-zhiqizhangg@gmail.com>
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
Date: Wed, 30 Dec 2026 05:21:36 +0000

> stts751_update_temp() reads the temperature high byte twice to detect a
> conversion between SMBus accesses. When the high byte changes, it reads
> the low byte again, but then combines it with the first high byte.
> temp1_input can consequently report a temperature corresponding to
> neither conversion. For example, a change from 25.9375 to 26 degrees C
> can be reported as 25 degrees C.
>=20
> Use the second high byte when converting the reading, as lm90_read16()
> does. It matches the re-read low byte when a conversion is detected and
> leaves readings with equal high bytes unchanged.
>=20
> GitHub Copilot found this issue during a source audit and assisted with
> the fix, reproducer and validation. A scripted I2C adapter exercising
> the real driver through hwmon sysfs reproduces six transition failures
> before this change. All 13 cases pass afterwards, including steady
> readings and failures at each temperature-register read.
>=20
> Fixes: 7f07ec0fa17a ("hwmon: new driver for ST stts751 thermal sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230051720.1634=
6-1-zhiqizhangg@gmail.com?part=3D1
