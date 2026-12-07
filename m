Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606250;
	b=V09bxpFHnbPnTR8h7cijWWdUXXDB05RnS6Dhrj0apgPaTgOOctHSeDHhSNQ+ZTHelsyc
	 5tr9E5vLcAHGUNWbgCJBJ3Al92TdxN+wbXFfafUSFO8caQWeoWnX6lHwvdGgdDVDw8K5Z
	 LUkybfQCIKiPZK+SDBq/eqv8jZAS2EkhTe3PD+0V2s4oOcPlgzFNHwtfSHdMy1uKn/R7F
	 Xa58Sl11EAEFS9lB+mhpUoRNFBWES0mU4YUQhYvRBzQJKP2KAZRHO+2US/92H+8ukZhaV
	 kepSjYgILl50FViGekNYvTWjcTaGQo+34ZgotfUQBGpNFxqhd1FN3/rDtQ/tADfB23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Dq3/rYe1Xd4kc9VJ9cnyFWhqXskL7eWxo138/VXBtkg=;
	b=3HXX73n1diB2h4837YslWi1mGSlxN9FXlrWWi7FBkR+pHF8dd0rXRrJUCwwyZuZNu/DP
	 8glGG9JC77/Q8/gFnjKpKaITqzFNqs+jw9T+uuKISulY5xEDW7ht7camx+pxOwDU9/1zq
	 r9gheeOAcOuD+xmBAppRK5E+1rDxxNg0qwvl4egbmDBk+YdZkYL6iB5PVW6ofPnzXRs3T
	 febsbdAMnslYZ///IIyYBzRWqFgVEDUz8iKCt5j6xFStndrSVAqXWdLX8i3WkPQ2G1UOw
	 NbovVkwDTzC7pcUxCJGRcGh2Qq7Eqy5/nOnPu4NegG/2Z0RS6NInuyNDL0dRGnPjfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAag0FD6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C860F606A31F
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 01:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAag0FD6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448E51F00936;
	Mon,  7 Dec 2026 01:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796606250;
	bh=Dq3/rYe1Xd4kc9VJ9cnyFWhqXskL7eWxo138/VXBtkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAag0FD64SzJkNbIx5kDXCfQXVaArm590PksM1KoWolkkDUbHpmcLz4uLgHdfLrB+
	 P+x2RJ7tnirPggloIahnFlIewM7dIgpCycKrXca6+gNYj1CKMU2VOSte/+twJe7Khx
	 RN/lNScPS15RjLAtw3cKO6ap9j/tGV8g/+wAFo1ae2Wl55xFVDfuAMI9YD3fht3vU1
	 on7onG2FAeb9eGcpA5wUg3FfJRVExyQ7ugSmwRd2TF/b/2iADaiR45tPY/0PFhU4E/
	 UYsKCnJTOi85L1h8gBzBWs5eThs7WLrTO08xLiGz4IEsAnnLLubaTrfRa6I4FT0Ret
	 6463tAwLKO50A==
Message-ID: <sashiko-outbox-253084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before
 scaling by clk_rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
References: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:17:29 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> aspeed_pwm_apply() limits the period to ULLONG_MAX / clk_rate so that
> the multiplication by clk_rate cannot overflow, but multiplies the
> unclamped duty cycle by clk_rate. For a very long period and duty cycle
> the product wraps and a wrong duty point is programmed instead of 100%.
>=20
> Clamp the duty cycle to the limited period before the multiplication.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 7e1449cd15d1 ("hwmon: (aspeed-g6-pwm-tacho): Support for ASPEED g6=
 PWM/Fan tach")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-kbug-l1991=
-v1-1-ead3dca0b25b@illinois.edu?part=3D1
