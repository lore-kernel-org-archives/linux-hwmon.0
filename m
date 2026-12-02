Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230493;
	b=5C2zuH2kSihpyaxxRKanflv3zq7XJtUqQ+O6MzWtf/gAaVeUGxU43CPgO53k3L5H32Yx
	 djHF4Xu7E2xIF+5yE2I2Fgf2zOcAVBqssTEnUM4j6vIf4Ii2IfPHq6fW+I51t8stAcRjj
	 a4QFkZgQ327lGbyqA+sm25rhulQGCuloX8sSOhUPurgo3KPh13gcJQXSVOQJcniL0eQqZ
	 K7+NvNucfpuLxc7HkROFZ+3baH3KHUe9GN9cRAZcgSmDXpzqMUI7GXf3nS7ztFUKkdXPW
	 piLUU2nkCARVWzhr26RaoqFMGTpnc6LwN9wMRShS95l+eRFSrIFOC8M57GRocAd3eXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rZCeswk8UQHLPawJuBUxTfbY37jTmiXM3zHBunXI/1w=;
	b=Xl7ayiRfhMKUSF3yn9VIoamzmZPqEeLNj120xmh8GmTpwcU0/1Trdca4QifvpPobOVN+
	 G3DOhC5jr0uweREwKZsRhx/dhTbDaqlOcAyYbLzvCKFN8d28UufvbHESmPqC7Y5n2QvuV
	 kOVANzBEVoPXPbxjtq5nV3z5bl1HnscjWPnJMilTtNobaMdPU/isvuOCIIUsnnSknUegh
	 EUrIikyg+bg7OCR8hYyUFd3XgOrqA5tphxIEscDBOUMqYpy1taiBos0ctqktxkH0fE/fe
	 BxDCBPv9tz8Gr1yJZZzyhUiHbciUcYc8p6/w+rMf0JlmU1UYSux9Hxah9oulxo4Df2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP8oUVKK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B095E606A325
	for <linux-hwmon@vger.kernel.org>; Wed,  2 Dec 2026 16:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP8oUVKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DA11F00893;
	Wed,  2 Dec 2026 16:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230493;
	bh=rZCeswk8UQHLPawJuBUxTfbY37jTmiXM3zHBunXI/1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nP8oUVKKgma6cbYLpkolkKH1un++AekcbwR4PQ66dWzjWAW8/3cWKwExR2ZUmhFxg
	 pr5+gnijZ6fiagNWN6VP/SXXts1tiXXbtO9xDxT4fZ6JGPik3/aLZLQmEQ5TyThwFF
	 3xsakEdtDocQTNIibz2O/r2MS9fbmETMc0UHkM2gLlS/WbLbu7bNaWhxqDQnoQg1un
	 i9XKiatVteRe4c+H0xqn0jUKUJi71NdBEH71maJpZKI9/dFfQ1qQ+M9T2XPN4148lj
	 QFpxA1mNfdoJ8h+WraxVfk6h4a7V69V9gugvDW3xdxi7gxdDVWYqXxTr3Ez5m2Tm38
	 ESPD/qmUOQ1zw==
Message-ID: <sashiko-outbox-246268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] regulator: Add Maxim MAX17135 E-paper PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:54:52 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("regulator: Add Maxim MAX17135 driver"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-max17135-v=
1-0-beae6b70d575@gmail.com
