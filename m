Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021299;
	b=183AXxRp4jYt8vGIn/mRSq/bxWlpRE15AA3M8TkCVJKY4xup/+AADrAk3k0Z62luoDUg
	 co1DOgayvTk5/5AUKShSBzRlrOiG0TWH+y+TbO24wVPt4PBEGvzJRUEYM4wxSGb/Ko20E
	 pty3ePbLRwaiHaK4JYHTtW3OEpNwJs0MVAy6sGU3N5Dn9Aq6yn282szamQW5TZ8Z7PWRj
	 iOi02RQy7xKSx0pmoFioBoUKcxDiTE6qb/zm239igp3mSe+tixRd4pl7U6kPvNmPs+9YM
	 duZhFlb7upqz19H4VcOjSiGtgbhUKM5vh43CXq+2ZNy8+Sn5tqvRgM+0Th0HiLqmcbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eHtHQqOyKjnfTcHzx6XWkwCHrrp3K9SdQsHI1CbZSyo=;
	b=DYtYZpNTK3FTBwcDtbRIMKMiNquw2YBOmU1xlGsZWZdmi0dXVG6f+t5tpORSuZstf/bp
	 SJeRhXyfFmrv8mVFDp0szXI5z6Bieu3rHcSs7mnruRkJS1pZViLHVZmp6KdETH/aKFhuj
	 oVtMGFYFUtxpoXHxnpIlYQEMOlKk16Y59ZWRdFrzJdB3vSzUlwua201NgDGSUJ1l+mgco
	 mfG+Vl7lmjN/bhXOkSeCTakVyeFIXuL+1LYZ/X/W0WF3FRWfTis1Fg2FAHDgezRQ6Ukga
	 fyNiFPSqbKZGKdl7DctZfvyMlto3CqUGvFKdUhWQSHUHRK8tvGEFqa8zRfGIPxM015g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmMdy07P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB092606A687
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmMdy07P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38BF1F01569;
	Fri, 11 Dec 2026 20:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021299;
	bh=eHtHQqOyKjnfTcHzx6XWkwCHrrp3K9SdQsHI1CbZSyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nmMdy07Puygo59rliQdI+kfkOswa33IRGlzUenVGqzcoBNNEOOwvSFnAv86lRGrQY
	 pqzVcsqy6DiwXf92k1WX4PSEgrTa2WWNkRjWogNNDm1P0PIKuiAq7B3dOZMbufmC0D
	 ZbG3qaxSTcfnFyw/Sa/eh2fbjBrapk00/uJL8zisoohTPy3Rs6VALHa/HIjqUzUcsF
	 ZKZKGiIF2L2/U5aEIHSjP8oE5/93VssJUksBZJG/PyAMXKXdF1J+MvHQ5yez2/21is
	 HYAgrZxxZesnODYs0po+HmUKuoF/vWZFlYcKvNDaVVqM5hg0f+Ftbd9BwHe0qBeStb
	 gToi0S1ynr7Pw==
Message-ID: <sashiko-outbox-264553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (lm93) fix out-of-bounds read of
 lm93_interval_map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Kumar" <ayushkumar2.0ds@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
References: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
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
Date: Fri, 11 Dec 2026 20:34:59 +0000

> LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
> entries, with a 4-bit field of the PROCHOT interval register. A value
> of 10 to 15 reads past the table, and prochot1_interval and
> prochot2_interval report whatever follows it in kernel memory:
>=20
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
>   index 11 is out of range for type 'int [10]'
>=20
> With the register at 0xfb the two files read 1685091679 and 7105653.
>=20
> Report the longest interval for the values the table does not cover.
>=20
> Found by running the driver against random register contents with
> UBSAN enabled, and checked with the register set to 0xfb: 37200 for
> both, and no UBSAN report.
>=20
> Tested on Linux 6.8 with a simulated chip only, not on hardware.
>=20
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
>=20
> Fixes: e46957edfb85 ("hwmon: Add LM93 support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211202757.7218=
0-1-ayushkumar2.0ds@gmail.com?part=3D1
