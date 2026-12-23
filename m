Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025451;
	b=yUJplrh+o3wrHzE6DPgkLakRxb81gxVI2x+DEaBuzrqdM55dgcz+ksoqEc+gaya1TX/Z
	 yARyvBQ6TOxkS3XlFQpmGzEup2E6XAXy4OBdnPZw/GYHVx0YjOdyWeKwxU3asjf0kbLON
	 kfTCK3pXjMjmugmCtR55zOAmIPolwBrq5JTRBYwx+sRKhjwWSXgBIulflOmpWQS7t+RjC
	 AaWbn1ZUUwN7sSycunHCfaRLpjgdbTEd1XoGdbNaIL7FxzdoY0EAVql/p9Q1z2wQLhMEw
	 RJWunBP2LABMkHzeYic7q8ymua5Zy9VctlCyvBRgBH4+Dnj+Zn5HkqpSJkIO9E3wK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zQcE2qZ+mJxodsiqPG02MpjDE1lWGDU/SDTLnMs/T4=;
	b=tboP37qvMuyMbkSSzq0qV9EeW2UGnGGYQkxd1asBqs0WS8czsR0P1DFldFfg7GAannwS
	 NsEjfiSpce6yk0N1wETUg8ESHRAc/PZ/a86ElOE9zKhXXAIeCPaC7JTAt3cHNZLZLXiLE
	 dGdpN77/AXFcUCZ6e9x18pp2KESNM8KwtScKgJYtHApZfXcgNgHWHqaMBtIlYNHIsCwOQ
	 X7jr85KmVNQazNdPC+d6acDcsqNHPGaYOF1pYXYebcnpee1lVyoktpIX+0+RVsStLIEhB
	 i3FzwkWjFAZu156tiP/SAC1UVbagdEKc4zskqAyAh0gQ+UozqdOHYQS4D+Jc7fI/qaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZeM9STV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49134606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZeM9STV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F8B1F000D9;
	Wed, 23 Dec 2026 11:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025450;
	bh=8zQcE2qZ+mJxodsiqPG02MpjDE1lWGDU/SDTLnMs/T4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZeM9STVx6ztanK0VQWjk/rMoGM/WT6CXgRiFzniDGVlU+kopcRC5FQzRvkK9IuPo
	 Btd+8EtWwRkrAdSzBNVgEVbdcRI0es6i9ePEIxBZxJPe+4jI5Hwt4dcPrF06vi+/9V
	 Rr0Kj38QFvFpySY2u1WXeiOsrK1I6uKXjnGwOoSyixzMJg/N+F/vfcMPDNYAdweC73
	 ZQ+BzUlPXYKTYLAEjIpj2wEIZHj3srvhY/sZvYAON7YjfZ7LN1t3iUlZXVkBFXhQbY
	 aeDBcbPL75VPOn96QA8Ou4a5lzlWXffbsfxd/U//ZOxZp4qKZbOIG7HVUpbwEjKzpI
	 fQODcAVry0olg==
Message-ID: <sashiko-outbox-285988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] hwmon: (it87) Lock the device while checking the
 sensor type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vegard Hagen" <veghag@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223112410.48011-1-veghag@gmail.com>
References: <20261223112410.48011-1-veghag@gmail.com>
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
Date: Wed, 23 Dec 2026 11:30:50 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223112410.4801=
1-1-veghag@gmail.com
