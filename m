Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564129;
	b=0p1rq/60RKNvLjAiGcnE/K5FOxgRCrCTq8h6XmyNcnZ3M1R2RuTpfTXPWFRQ0D6wKwe6
	 Ir8sc3dhqcHZiJN78m5eE+wCiN4f6HvZBX0COWgFdOpYn7lO6t8kBmWiag1jpeGgdle1d
	 ycvTNZcJ2S55w9giPuf0OljN6asY3VkAZvilc0jvJIQ9PKg+Iodh2TeHCtXS2spzNVkkq
	 c9jS5kqA6eemUu7vzRk16cEqJzaJngRihoymaVvaXIk6tIIdEXU3lqjOlhw6AAIGbN9Ao
	 H86yz3kip8J8AuGb+QEmjfPbu0vJu2xVks8ZoPalRR1Z/r2bLjs8xT6ITfISNAONIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K8Q+Lcu+3n7Rgd0C55C1vgowEmAWLh/4RTVDm/eLpKU=;
	b=nfXT/DUSytD5A+mVuSTFHc+cEXCb9YPLcGnRv6jcUEnD6h01g2lKgS74hmnJ5b0FdSAy
	 JBRg8bkHSYRgfzk/zJFmPXYAQLlJLVGSvpi9yldF65B/sT5duXXgYfQH9io8vjdk70lTQ
	 2dAGR+CfmrUGxH8GG5ZzPEjJS7znpg0PHpa7yateHvovjVAlEdfX4pKZZ5950tY0Cn6Ci
	 WvsGxo4v1hwT1Od7952o2rfzoyhTTd3Jbuv7/2qqiJzCbOxB6sZOYLAx0R8Dk8hGjlTyD
	 5efMvdHlYRiwIPHVwDIDj/R3h2hfkDiUcomsOGdN7NKUFcxPgtMKdf9ncCoqaWPn6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faWIXL2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4727606A683
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 03:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faWIXL2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471EB1F000DD;
	Fri, 18 Dec 2026 03:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564129;
	bh=K8Q+Lcu+3n7Rgd0C55C1vgowEmAWLh/4RTVDm/eLpKU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=faWIXL2Jct+eNe3yAvBJsZCvx5PfeimA4QHjooefqjcBMZEWV1dXpyqo468ihlrTC
	 g29Lyyp1XhxYJvgthQ+YZnT75nXfHgd0cNRbb+RqNIcGTY7Kfm0IZbJ0LR1jAMoq2F
	 1wwIrBHirzYh/xTz4xX/c1INKNS7xL5Hk1XbB0RzRV3iRBiyDXuR2UZhwICWBA3Oqy
	 P42nED0UtWBGPFMECxQHbw3oFLsU9a8/j8nkz95PhSNIithdIgPzZFZ1JvZjGX1O6y
	 P+BVbBFly2BKUkRIwa+NA5oIZLwdOTiLBF0AxXmV5dxD4EiGw+kSCYImDZZjafu7YI
	 sI6kpxb4ew/vA==
Message-ID: <sashiko-outbox-276641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (aquacomputer_d5next) Add support for D5 Next
 flow sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Ahlquist" <rahlquist@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261218031312.133485-1-rahlquist@gmail.com>
References: <20261218031312.133485-1-rahlquist@gmail.com>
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
Date: Fri, 18 Dec 2026 03:22:08 +0000

> From: Sergiusz Michalik <indivisus@gmail.com>
>=20
> A flow sensor can be connected to the fan header of the D5 Next pump
> instead of a fan. The pump then reports the flow speed at offset 0x59
> of its sensor report, in dL/h.
>=20
> Expose it as fan3_input, labelled "Flow speed [dL/h]", in the same way
> as the flow sensors of the other Aquacomputer devices supported by this
> driver.
>=20
> Tested on a D5 Next with a flow sensor connected to its fan header:
> fan3_input reads 295 to 301 (29.5 to 30.1 l/h), matching the flow shown
> on the pump's display.
>=20
> Link: https://github.com/aleksamagicka/aquacomputer_d5next-hwmon/commit/2=
64d57c8811b
> Signed-off-by: Sergiusz Michalik <indivisus@gmail.com>
> Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218031312.1334=
85-1-rahlquist@gmail.com?part=3D1
