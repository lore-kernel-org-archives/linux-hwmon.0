Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225602;
	b=ldpy3/hBXkKJrR0U626pL9E4muXlVuFLNv6RcEUK/wkL47tAWp4ABR90MNsHrIAsDUb8
	 GJSjzRpzGkVIHH8GMN7s2Mrq+W1klgrCZGr0YBQbkAxG+N8HN3U5b35iszFz1bwx77K+l
	 cpqJVkeL4XsZ10IX2vmPiadohhK6pMJEJE2H5DNWHw9v/DfSLpmyUyubhYnv/IbAto5Zh
	 A15+Qn2++HiTv1had6vcyvdwvahlVZSq73QW/s+BzBNEsE5hfn3uBCS15xDCSwX3N/C4U
	 FoSLSIzeMA0880+Q9YzIuF0IBWHuUFjO8qCtJ+cCX/14oa9my6dvlVfk+lZiVqvfMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p7MXTU1CTf39PNbfVyq8F4L2BpIBW22Ev6IQSkbZx6E=;
	b=qD4B3Ihq5RZDGsLvlYSb+qGaCR3GhFRCdV1CSrVzXfakDlcl5FhkCfxjUTwZUreTG7Qm
	 sJKziB+LRWDUroKAA9hygITYKFIy+eFHgJ/Y1SnLAsI4F6G2UDVYvuCNoGhMQaHWgzX4Z
	 AIl7z6RH8eD67/nZjKy3v2y8LwkqpudVQODtcaRIHApBi1kjPwGGOM0w/9x2KD7wTUCFd
	 wqyzH8DUjQyddQ8CxynWGVPLgx1r/VXdn9ofVpDPlX96U8npRSd2Y74ZhlC4Dk8zbNQDB
	 w+Ua2MPRrRkBX8QtkxXZzA6xGNs+HbkSDZhM8IkhwoOkvuYr9zD+0dV9+yt9+i6F7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mncxHBl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6B3606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 05:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mncxHBl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609961F01563;
	Mon, 14 Dec 2026 05:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225602;
	bh=p7MXTU1CTf39PNbfVyq8F4L2BpIBW22Ev6IQSkbZx6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mncxHBl5BTI0DBjGY0NgwB9BrjdTGjVSpimEIUkOFo4/K4GvbJFRsewplX2YJxmB3
	 mpPO4ZVURRl42IPRInQ1XVAdd0kWFHk9G+4KS2WKm/ck6ZqH44jk9XKPsxvVOoX3jE
	 tE8eUCbIexz11faWMf3/9rwi4OVkMcrfR6BhcrNAFcwfB5H4fnGOtuoEO+gt8BCdXu
	 tq2O9+/RD3BtqfYDG85YeUaeVsPJN0taYjZrI744AWHNXSaQYj1zW2nFcixck9IW1V
	 VUmbnUb0alDa4hEeafPJ35HEQW8yrDJOc5ogWp7d1sdP0mOGwPpgg7q3EiuoqbEAj8
	 r4LiytFnqIjRQ==
Message-ID: <sashiko-outbox-267839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (yogafan) Drop nonexistent second fan on IdeaPad
 3 15ALC6 Ub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourajyoti Basak" <wiz28@protonmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com>
References: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com>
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
Date: Mon, 14 Dec 2026 05:20:02 +0000

> From: Sourajyoti Basak <wiz28@protonmail.com>
>=20
> The Lenovo IdeaPad 3 15ALC6 Ub (82KU) entry is configured with two fans,
> read from the FANS and FA2S EC fields. The machine has only one, so the
> driver exposes a fan2_input that always reads 0.
>=20
> Lenovo's part replacement guide for type 82KU lists a single system fan.
> Under CPU load, fan1 rose from 1900 to 3200 RPM while fan2 stayed at 0.
>=20
> Use the single fan configuration, which reads only FANS, and update the
> documentation table to match.
>=20
> Tested on my IdeaPad 3 15ALC6 Ub with hwmon-next (7.4-rc6): only fan1 is
> exposed.
>=20
> An AI assistant (Claude) helped draft this commit message.
>=20
> Fixes: b1c986faa7a9 ("hwmon: (yogafan) Add support for new Lenovo models")
> Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-yogafan-si=
ngle-fan-v1-1-d2d40702b7b1@protonmail.com?part=3D1
