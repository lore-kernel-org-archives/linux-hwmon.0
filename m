Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080519;
	b=W2BlibcjhUdUGbfQvvTYn/gKh6WR6QEDWM4NbgUhOhjGk3k3eGJV5kuwkfUwSFhsd10F
	 mgtKdgUSKL14t7wktmGhbdUIH5A+fwu1sUwv3l8sUOBu8qGXMGTFHBrSu8VRPjEpk3AoE
	 JXbrd4TT2FNtcHhfsfeGYO9YyfNAguC5xOn3LYY5NTSrqMvX5BoVv0DIIlYOOVm0KjxXt
	 81v7gOhHyzNVaLzGdhqJVooIodnzk9kJm/JJVsH4CbtQes8Stxo3ng3ZT+ed2MbyJTxkj
	 w9GeEOIWH3iBlTvlRce9+SXn4GabEqe0GmH9pC+eK6umiyN6WEMJ8toS9rc27W1WR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7SMXZnLrTFXid1oymxetJpOAP8OKxbuIUKD1nlZ0/fg=;
	b=YNs6pigg77zrmDQ2gUEYPmXbN3YSmwpegjq29eUIUCAfBTuxZ3xKFq+fSX0Wo34IWK/l
	 x4NUm/XzU0oERbl4mDcSz5yIBrUNLGifxMPuT2EN5iwIycC0SO5qVXJfvwE9jFs78r3ZV
	 mlF6/9yAAjJQikVtBFYDE3g3UU7kG8Eb6wcTKqeI0h5E1QMU4ICajadKwmKMJz++1pgmn
	 oPPiIkYh9KdRriajCiZ5FrgGfmUoDY0NnJ8DDje371i86E3TFq3wXIfxUQGrQajUKPExa
	 pmsAaaUlNC8r9hQrkxzdR+lVvJaJHClxcRGNnX9uC0ighepJH6PwE2EAD5gHeY6+GjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJ4CLems;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79911606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 13:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJ4CLems
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241D71F00936;
	Sat, 12 Dec 2026 13:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080519;
	bh=7SMXZnLrTFXid1oymxetJpOAP8OKxbuIUKD1nlZ0/fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJ4CLemsE9QQ+lzt28w0xQWUGVGWgprA/6NelNfw1ESToFWqzqdJo7ERn1ToTtL4M
	 WywmzN1c9pJFxvO8g1gqPupsjEL8JU+UAHLuMbGaYJYVA/Kf5fyjhCPi5fJXtl+m63
	 Y0UtKVds6aEuJRHLLazQ6qPp9JPWM9eKK7wjTRA2WqWxcPW3Wp+z/VscPmTysKb3Ia
	 vLHebOedoFqpTjkScaSvnakzbUI6ip0xktYyDoOLIKrjq5WVgsNKHs9SWtok9H6D+8
	 2nZQ1DbL/lAPrhOz0mrzxffprVZV4LyBzRrd1CwS3Og+niQewzGEGW5yULbNAkZ0cz
	 EPeZEr9SofVuA==
Message-ID: <sashiko-outbox-265563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] hwmon: (pmbus/core) honor vrm_version in
 pmbus_data2reg_vid()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212-pmbus-618-v1-1-61745785de37@certik.com>
References: <20261212-pmbus-618-v1-1-61745785de37@certik.com>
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
Date: Sat, 12 Dec 2026 13:01:58 +0000

> From: Abdurrahman Hussain <abdurrahman@nexthop.ai>
>=20
> commit 828cd614e2af053ca5e1d6da767bbd8a1b5cabfb upstream.
>=20
> pmbus_data2reg_vid() hardcoded the VR11 encoding regardless of the
> vrm_version configured by the driver, while pmbus_reg2data_vid()
> already switched on it. Any driver that selects a non-VR11 VID mode
> and exposes a regulator (or hwmon vout setter) sent dangerously
> wrong codes to PMBUS_VOUT_COMMAND -- e.g. an nvidia195mv part asked
> for 200 mV got the VR11 clamp to 500 mV encoded as 0xB2, which the
> chip interprets as 1080 mV.
>=20
> Mirror pmbus_reg2data_vid() so writes round-trip with reads.
>=20
> Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
> Assisted-by: Claude:claude-opus-4-7 [Claude Code]
> Link: https://lore.kernel.org/r/20260620-pmbus-data2reg-vid-v1-1-55180304=
32c4@nexthop.ai
> Fixes: 068c227056b92 ("hwmon: (pmbus) Add support for VR12")
> Fixes: d4977c083aeb2 ("hwmon: (pmbus) Add support for Intel VID protocol =
VR13")
> Fixes: 9d72340b6ade9 ("hwmon: (pmbus/core) Add support for Intel IMVP9 an=
d AMD 6.25mV modes")
> Fixes: 969a4ec86ca5f ("hwmon: (pmbus/core) Add support for NVIDIA nvidia1=
95mv mode")
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> [ adapted to 6.18.y: omit the unsupported nvidia195mv encoding ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-pmbus-618-=
v1-1-61745785de37@certik.com?part=3D1
