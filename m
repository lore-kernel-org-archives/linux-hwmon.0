Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575261;
	b=UYbZiVfp+ZtmuGoiPeUV5ruRg27JGTyLQwih6IygL0B0TTholme/Dx+QvlUU+lTTmB7H
	 z7GASLyNh/NFZUnWf4xhPp3cnxzCc3cxlDY322A7X3UjppfsSzJCAByV8UMTf3ZEOA20F
	 dtxJgojnE3znf0RhHwmrXnuEEh99S2owk5nU2BwK6Xio+bxgTbOffTwtFCaEvfgVx6qWa
	 hMLI/uwKfh8e7rgne2z/9eihXQgJ0Pzo4hzboC1n019TJoN6lmANpmbdmHimMY3dVByii
	 SCxYtDFssSuNgtgohb9J4B94yjMJyJ/pdXgMxFVCmq/R3mFCfkbhvojUpLAGgvtMZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2hXkQVf6ztqSyk3B/HuxgPu3MMjkJhPIA3keBORXUFM=;
	b=x2Gvnwi4MLQm+oRtW94Lp3abZoSbvWfi/t9pH7BBQM+vI9xgCzQmWyO/pI0eIkQLubKj
	 BFGdqjMjegq5v5+uJ0SoCZOIruRsYGYRKC/9PE/US24/0DqH9iRxlut2hOsTrDO3UvwsE
	 MwJ9TedqQ8PQHqHevfAl1a8dMGzXCeObVJATnUX0PathZtT8JzBeI8+TsF3FbcoUpLSfY
	 p5Zo4YauRQlo6sdO94Xq7dJMsAoDpH1ooGLIVVAnrAjp0LUccbOFfY5ZnHbygpHPRHLqy
	 KKhI90RUE63idMQFJ489NwyWRkpyrSbeJeRzqd2cKupP0LfZzDAW0+NbOV6i3n9W5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAQVZT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B743F606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 06:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAQVZT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7401F000DC;
	Fri, 18 Dec 2026 06:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575261;
	bh=2hXkQVf6ztqSyk3B/HuxgPu3MMjkJhPIA3keBORXUFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHAQVZT5g25W3DB5JZapQt7EcTldVxJvEbyvKG4yKCXcl9oBxwwuWzuJDGDztD2Ye
	 UC5BdLoeaQqEXALmZY66V9Z0U5wirI41xPaPnnzGP9DRTm2n0Mz0GbfwgRLBc8OR1g
	 B6i58yijuKw2jxZpJlGuLkHcbdRwlEOjA16kpLzqIEhmnyD7Z/9LgLzmrg/sd0o7UQ
	 xZzA9DLrVHhB7xJh5LDauufMCTCGhyU9LHLHrrWuN07w8m9iYvfOSXs8t05jmU8Sgg
	 rIlV/TtPiSX8Lgy1qn+ZGb2TcKgjlsOOR36Ha9QfArY3ExQI/jW2XHNXhAoV4tG6xp
	 VPbQFAuIBGiBQ==
Message-ID: <sashiko-outbox-276831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] fixp-arith: Avoid overflow in
 fixp_linear_interpolate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Ruijian" <li.richking@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218062003.2728167-2-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
 <20261218062003.2728167-2-li.richking@gmail.com>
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
Date: Fri, 18 Dec 2026 06:27:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fixp-arith: inaccurate ncpXXwb473 worked example in commit
  message
--

commit 876bfb8fd65e12e62262014bac75b3debef011f8
Author: Li Ruijian <li.richking@gmail.com>

fixp-arith: Avoid overflow in fixp_linear_interpolate()

This commit widens the intermediate product in fixp_linear_interpolate()
to s64 and uses div_s64() to prevent 32-bit signed integer overflow.

> - drivers/hwmon/ntc_thermistor.c: get_temp_mc() overflows across 14
>   cold-temperature intervals in four NTC tables (ncpXXwb473, ncpXXwl333,
>   ncpXXwf104 and ncpXXwm474, up to 6.54e9). At 1715500 Ohm on
>   ncpXXwb473, (-35000 - -40000) * (1715500 - 2228000) wraps and returns
>   -36253 mC instead of -39677 mC.

[Severity: Low]
Is the ncpXXwb473 worked example in the commit message accurate?

In drivers/hwmon/ntc_thermistor.c, the -40 C to -35 C interval of
ncpXXwb473 uses 1747920 Ohm and 1245428 Ohm, and 2228000 Ohm does not
appear in the table.

For 1715500 Ohm, get_temp_mc() passes (1245428, -35000) as (x0, y0) and
(1747920, -40000) as (x1, y1), so the pre-patch product is
(-40000 - -35000) * (1715500 - 1245428).  That wraps in 32-bit arithmetic
and returns -31131 mC instead of -36253 mC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218062003.2728=
167-1-li.richking@gmail.com?part=3D1
