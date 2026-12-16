Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431677;
	b=Oo30aqBEWNhTNtJ5ZuRrQO9OjYph1vlH4VAQuSmjHjTy24JxovxWk5KUBfYcT+ZoyAex
	 FmjdYZXRfkwVyjqXDHYogbgUNNDYpNTa4wLqAJo86X7urLk1jl4DYg7QWqdcdIYv7vbN8
	 ClJzNmLR/o63IOOH+bluCuWY9rT3eCP23XHlFdzPg7LvYVR360gTn8koXaG501bIPXEPM
	 hCn94vc24cHAPVvtx3xiXcjgKqkpOtMcW6eiBCaC6VQ7559Mn0W/GAfFvoMRhhrio91r9
	 MJgRD6TYw1evhfLOiDPzh23THgupp/ZsDLhpr2KMjHzKd+b9YhwWoGIO0etwfH+FZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UrwVvfvLufcChwUtqpfZ+0f65Qml4Yt/ICs0NvXNvhc=;
	b=a7dMwknlTOn4XS5n1Xbh9KK3qaIi7qOtXyRbuh8czVqUrQ+lTNAx5Ck76eZzssr1QsNM
	 msDK4oDzWszP1EqVpQ0Ffk6UnFII8PU94pgn5D6CQMsB8urMUnzn/bpO91cIHcDOOtPdy
	 cO+KYhcjAjtf6WBQj9BFBhCVjYH4cK/wMwLBCCD9Tm3nOLNvVkRnbl1rrP8S+hVke/vbj
	 k48Yv+ZvF7IBPk1AWd7VwWbvtebYX9Fh5PlnvyGHLdBfQUCQMOgq57eCEArg4FzHUAxWR
	 Qn8hYT41n323AF46vmG2+IsryGQhAsp41td+SJ7XIS2pT8LU354dC8BtuwkzVQQotuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtClhQVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6069A606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtClhQVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0EE1F01565;
	Wed, 16 Dec 2026 14:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431677;
	bh=UrwVvfvLufcChwUtqpfZ+0f65Qml4Yt/ICs0NvXNvhc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AtClhQVPETXYAUAuS4enKrowmTZuY6p1hGENEIDobSbf9gOliYad/laTBL76qlFsd
	 LIWi+QmM8XLigNYzIkSI5nL0mouQ6+ajuebjTGyJt48M+Fc2UH7Y304VX+L56q1oiH
	 PlF6ovCzOGPxlZiymHoYDqoKJPy3SEWc2dAXFrQcEDAAmViqPuStFzOPfpcv90llyO
	 dlghpW6NALOE99A1cKqRgof5geInfrST1jkIg4+D+WujQ5Wxgbsz8NJ+FmaW5Yjzrx
	 qpgVBfwhk2QpW4iNukYd+C6WGonZDZRfLkVXhCPp4mFHACMY6N1tvuCqo1pFe0LGj9
	 +rTHl/8BicE2g==
Message-ID: <sashiko-outbox-273229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (nct6683) Add fan control for MSI boards with
 NCT6687D
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261216142923.438942-1-killallthehumans@gmail.com>
References: <20261216142923.438942-1-killallthehumans@gmail.com>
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
Date: Wed, 16 Dec 2026 14:34:36 +0000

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
> Based on the register usage of the out-of-tree nct6687 driver.
>=20
> Link: https://github.com/Fred78290/nct6687d
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216142923.4389=
42-1-killallthehumans@gmail.com?part=3D1
