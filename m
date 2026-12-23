Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034713;
	b=4M4g9WLBkOZwYaUYbeb+BAL/XNviReqbyIw+/Ez2TvyQ613rZKd6Rw4K4kOy834blcw3
	 tZYbTk3HDBM2cLHnGiJF15VvMJM0HACADJygWOvhaPdbILWsahC2qW6Qb7OzLS3YE4ik2
	 x4h2Ai5bIVoIcArWbGylsA4CvXl/xYB/qNeIo49GeIhdN3NADw/J1P/wMd+v2g6dhWnv3
	 mD4m5kP8aXZiZxPAKZtupYA0jkQ8CgcyaMbLbZrfY3B58ECHXTEQD568VSFjJJ5y7pnxw
	 DtZlz0bO5ADymVOTu21SpbtduLAQ/PJiDVGZCjzM5+/d+rvtFWQVOV6iz2nepFYFxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x78EqJOKHmG/WTxyqAuUphe0PnLwV9ZtOE135a4mHqQ=;
	b=CyPZUca6tkRo4xbwRppDjfH6GM9sik6pGvDrOoBnBfoCKGw82fPfaId5h0hMwYhlZj5f
	 N/R8yOht/S22waFHBraoDpxnRPuwXS68pte5684/Ohu3E9UGp/1Z9CArc57peECYh1kMo
	 05EanMD3IYlMsUXpNV1cLwnZQBKduHPwmzZ7vY2HthZNrlBW7HyXKrLXkstVX+FDFpyLY
	 ERU7q9WoqRc8xrEoUU5Cr5eH3teWxVZ2SJ4k+JMbyw7F0AVl/bbmbfDr/CrbRXSe07ZHa
	 U9UdsOGJlAbfDV91kqSwHO1oVukGSfEqygp/dilbkkUcrKxRAAjJCBe5BZY5iuOZj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SffQI4Ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB85606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SffQI4Ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698011F000D9;
	Wed, 23 Dec 2026 14:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034713;
	bh=x78EqJOKHmG/WTxyqAuUphe0PnLwV9ZtOE135a4mHqQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SffQI4EzS298SJY9p0VDoRR7nf04u8Qlb9CWPgTDk1kuENXGywbJvZAqHSeKmMAnt
	 4COv7KPqWMWjM6KnUKqEVK79TXPwZsCgBwRTLt1Ai8o6y+wxG4TCAJ3jPmv01yjf1X
	 J+J0P4wc7LS51RnoBPe9FdMWiksztFYXvPxzkWnMl5Tgy1nlPLbBBWEganUNgGQ1qK
	 7oa3jNXG5IeRSIo+D5VZxjBck2KO/8/NtHEh0XAMrR9uHyAXD3W+tJOnHThpwTmEkl
	 37JsHFd0ZvHcb2+nGT9uLOh5Q2L2ee6LNPEg5LY0n5LUTs2Yq+3Ee/fJ601fdMhkSy
	 IX+y7Fi0hIn2g==
Message-ID: <sashiko-outbox-286273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (adt7470) Use hwmon_temp_input in
 adt7470_is_visible()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261223140305.28126-1-kaloz@kernel.org>
References: <20261223140305.28126-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 14:05:13 +0000

> The inner switch on attr in adt7470_is_visible() tests hwmon_temp, the
> sensor type, instead of hwmon_temp_input, the attribute. The two enums
> happen to share the value 1, so temp*_input is made visible as intended.
>=20
> No functional change.
>=20
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223140305.2812=
6-1-kaloz@kernel.org?part=3D1
