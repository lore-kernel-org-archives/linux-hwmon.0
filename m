Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097035;
	b=NekpDq3E+M4WdINsEYuMezyVH3sWxxNUoYZZl+SxreKc8H3k6TobaSKtgsv8C/fMkZbm
	 bpvVvavCruS1ZXNDsNSUq8vXism7mm6nbxF6ZcapbPm2TV10DPGwtp3Y8lugaHP9rsGRe
	 k4i3S29OdhPTRTD+ofS1P9V79IATr0uTRzDl0TXnWp7FnjGsAetSkvxIm/YrxFmFb+uFG
	 Ims8hDC7ay+CkWTv0cvM5ah/lDKNUuaDXCGVEkgcwDN8aZgvEP4aRI0q74gTqpP1pfxrr
	 NB3LFXsg0hBcolexkh3iciDPHvyf461Gft+g5IPtNltmg13M/s50Au3jJ/3GJv/YcuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihHvNSQCZMbMtwRVUu9NlCx44HXo4qyr4gaz4gl4bpE=;
	b=mXzAeD3/fwhflTuyJS2FInw9SBPS5COXxorHXJLMIDwacdG7N4eWVeF96eWwTILkj0/T
	 aT80Umo2J9khpRelsVQnecHNuu/Qe76kqlk0nDMTvv2It2mDV4pQrR9F4+obMJhIxRoZ+
	 O9VxKwnrJMeoiOOD7sRpcxZo3IuLOtQ8ea90XWq+0i1cM0hTDZPZ5foWVzMjlxPsC9LMk
	 aOJwY3ncnHracz5tolmMwvhTKN0YGKeqwnoOgHBCIqE1EaSMnjXkk7ttYUKSbQEZ5ekUD
	 GPw8u8r5wmHjslMZLgL3hcSnQnuDWM7blgBssV+xpg8RtZECiMzkigx/Tsy39z9yJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksZPlK3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E49606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksZPlK3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDF61F00936;
	Sat, 12 Dec 2026 17:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097035;
	bh=ihHvNSQCZMbMtwRVUu9NlCx44HXo4qyr4gaz4gl4bpE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksZPlK3uK6Kk7BCd9e2qhLCqpqH3ClQc0m38uBPDnJd9j+KWrejc+IzouaHIbq285
	 R8ufDp12PPz7UeMXjfpVxKg1KtFwmFROn+Wec7MBPXzIs5M7yEQNHsRu7AHZIID9eu
	 CCJzWP+VMrtTYueVtSA2C7KjSKmSiRS7DT0yo4G+fdm1uwYI3NqMtLaL66uvGYqOXz
	 68neMEQ2G3giyxyZB5P7HRvUZnfukyRswF54N5soqwSaz0xQ37YfV4t/Bvg9yyciRQ
	 zsxzAzkP+UHq75gr1kfEZ43bF9mL0+FqNhW0VeGuGQ7V0VhoV0jmKK0rML8xTE4sVy
	 N4XW5IS90yTZQ==
Message-ID: <sashiko-outbox-265842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212170447.339840-1-denis@mfthesun.ru>
References: <20261212170447.339840-1-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 17:37:14 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212170447.3398=
40-1-denis@mfthesun.ru
