Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264510;
	b=Em4cDRCDmq2Vdwt4xbx7JMTWz/jZFldQDE+LhN4pAQ/Ud3bTfRGjaNnkb3C80c0wFWxI
	 cgoJ/gOKll5WbHgbdqoJAvcNxyto+w7/SO1WnInT4gzDRdYNuIpVqja3JQjETByugNC1E
	 VhIdtuQt96ool3c84Xul84iMGDDgfapYmqwRCuvFdsMKrDkUijqrrKpiCmHyIhN/yCZtt
	 xpipIKHC170LDAiqhLVdt0QE4zGUvc8RHoxy73w0T2bU9FdPfNbURbHPvsZwmh8/YGw94
	 L77lmP/qZr1wa0LNhyBqOv8bPn0OkV/X5TT+hZANz+kXZdIl/76XgAEcyM03afegHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQA1TcTS+h79VHKUhU7v74AacDgB1xEdktjZBK6MiC8=;
	b=LGK/GWSCImqGdzZahO9BzOXtG7TU+O1NuwzYGkM7z1gevaUjRMHMsuuTd7bAN5VGze9T
	 omd4eUXTh9Y3MBG+zYm5288nxAA+upCFtqQpnIl2pae19Wu+SBAt/cz/EAFAqG4CZyO3W
	 p+mG7Ua0JNwMR6hfyDC5CsCxo1q6Nx0AzMMGUbsYhmFVnw6/l6o+tC4DSudvySgoeT5lr
	 t1ihfPlvfIGCHuk7Z6YFdAWBdhjOQARG52AiVESNVD9IS2P9eZFy2jTQxLtaw3aih5o0J
	 vQbvbXqnOGALyyAu03vv4qnOnnJLOthHWpcceTpgvTIhIAKwzyFGU5KHBVSknO89acw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvaE4+ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAA1606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 05:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvaE4+ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6F11F000D9;
	Sat, 26 Dec 2026 05:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798264509;
	bh=PQA1TcTS+h79VHKUhU7v74AacDgB1xEdktjZBK6MiC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EvaE4+ceVoDDqxa8Ha+L5K3fQ8mckCMpQWDigRxKZEl18ip6XSwbv2MYo5lmYfMtl
	 DKMTtF2czTq5PKRTVOH92FgmFrlUAq3thGnFCjNYqRMpdSvsaaqLIokHNGp6A8erAK
	 xvCB0FfqRq5CZBNwjQ8XSt2FRcDre1wLBG5R89Lkj8E4a9ooYL3vYA78jX9Vw5N3PL
	 Tm3dpci8bbxVdSAXWzkYRxu++C9VFP9YfhHfVkB12Lo2xauZaJEnyzPgjOgi9nR5ps
	 206j9Z6Eo2fZgCNHqbhtFp5crCEIIbvv+sO+LIozJ+w3hSlBSoe/EqVve5Ak+wZuMg
	 /rdgI2pjokpTg==
Message-ID: <sashiko-outbox-288689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6694) Rely on subsystem locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261226054446.337054-1-xqjun0315@gmail.com>
References: <20261226054446.337054-1-xqjun0315@gmail.com>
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
Date: Sat, 26 Dec 2026 05:55:09 +0000

> The hwmon core serializes the read and write callbacks for each
> hwmon device. Once the NCT6694 hwmon device is registered, only
> these callbacks access the shared report and message buffers and
> the cached channel configuration.
>=20
> Drop the redundant mutex from the voltage, temperature, fan and PWM
> handlers. The MFD parent still serializes USB transfers between
> child devices.
>=20
> Made with an AI coding assistant, reviewed by the submitter.
>=20
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226054446.3370=
54-1-xqjun0315@gmail.com?part=3D1
