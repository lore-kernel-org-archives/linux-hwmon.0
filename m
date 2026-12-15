Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339279;
	b=m0c7OwxsMMWu7OEK86w3AtZA+CHjIW/Opp7r4T1bbPNRwnonk4kOTDm6QgXXgDRToqwF
	 q5cyghaUlxrcs24EYfPzcHFa86Jpf9LSUzPSc00Mspv91iadrTO5/PYwBIvHxLKhMcbpO
	 fySRr2qHUtnVl1RrsSH4LnwZapwgTyeuM9NrieVyC7hHFAbBOv9YXZ1USzNRKGoUKTZIG
	 i2OEGpNkeMue5GIIwURs/Ws8vLRDCuxqp0RLk7Zm610rRVg4kNHrsZ/zMcvBMqmQZS/gq
	 Dm3OB89sXObO7z5kCVZrfjaxuRN5sh9i7JbTJ9D9mvEA3GXQC3IbcGTMGgisC643+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MCIpctTMb2ojaP3K+SdwTcGm4E0S194AEn7UmFer/7I=;
	b=kjiInUFZPrXuy1JPouucd/6FAo+gUMVb8RuBg9oAXzKmpJqt0xPl6s+JvKmJQumMsr7V
	 u/8fOQwJIdMowFeIaxvXzKv4yZB/wSLJNB7ckxoPjqeal9Chu6GUxoVN61YNwRDSZsOht
	 bKke91y2iDPgPhhlJaV7MljZlAg2TbP8HY6GQs/nMVBgnTFNBHeRFEqqS6/SyA3NwhxAQ
	 riJ553Z6N5BT25CmTqsOfYGeXdEWXToaND+tpswctFVXSWb+I8LJfYYGgh/YATKNtmLWi
	 S4PUy0oKra11y9xcj7qL6gPituMAWKuBOaqt7zlekj1Umi0xy9fd8CQgo/v5U4SBmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSn8t1un;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41DD606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 12:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSn8t1un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321561F01565;
	Tue, 15 Dec 2026 12:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339279;
	bh=MCIpctTMb2ojaP3K+SdwTcGm4E0S194AEn7UmFer/7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MSn8t1unQlF+4lXyHZ034rfeOeVIX/5PVqhOrLZi7td5hH4/pPAelc+28d1CC48Mp
	 h9B/TBHHE5LAKoEvOyVi9q/MiLOlQ4fRHRaqFFvoOEFl7jO5dlZybBGoM9+Zd8D9pC
	 ax7025QhSGm4GWAaExoaVJTeYoKHnQROsyzpUcwH6l6XcE9wrSbFunMqjFnF85HIMS
	 2Q8BvmW/CjdeHI1zJcZrul35OSHWkYGQSjXfqW7qlNGmR/2BbY5KeGZKbRPNpAqQ0k
	 8MykjlskKkxUeW0T33QuDaZJ9E1wCxwP+CA8OOnV1vcpjhu/JAh/2IWL2yeSYfER7S
	 zVlU36tsE9kaw==
Message-ID: <sashiko-outbox-270622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (max6639) Fix NULL pointer dereference in
 suspend/resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com>
References: <20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com>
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
Date: Tue, 15 Dec 2026 12:54:38 +0000

> From: Minase Ray <nemu1.2500.o.o@gmail.com>
>=20
> The suspend and resume callbacks get their data from the driver data of
> the I2C client, but the driver never sets it. Registering the hwmon
> device only sets the driver data of the hwmon class device. Both
> callbacks therefore dereference a NULL pointer.
>=20
> Set the client data in probe.
>=20
> Found by code inspection with the help of Claude Code, which also
> drafted the fix and this message.
> The Sashiko AI review had reported the same problem before.
>=20
> Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.o=
rg
> Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hwmon-max6=
639-suspend-v1-1-a5c282e3a844@gmail.com?part=3D1
