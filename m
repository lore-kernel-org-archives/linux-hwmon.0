Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714272;
	b=419xaXjXHQHcuetCoTlxagRr55ORNLDHZ6pYivjR14sBy6cGRlccoMO90zGVuG2KQrMI
	 T9tgerywiE4ytnKOmrdkgmQtkb8u7cLjbA0w0Ptu3N8lQKZ0BNjCBDfWxCs7Kh24o+mM6
	 hQmWV5T4HM7cy4AvHJclcNvapIMzGU3lFzBzD4obIx/0fPQLRhLD5Uu/Twwl22NpTW3Yl
	 ScXQZP+A8IFe1euX/BG8JSyP1mdJvrdj7TNM1bJjgX1maqO7N4JNWdx4gVAXKC+i0Psfa
	 hdZz61UYH2dnazYLZICZgt/P7GRQ2FfHJCp07xZJVMOLDkBIVc3jhcxyeazIpmTzO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MFNBTLZ/J+Qtidt5j5xN9PHuhr1ieg0qvmF+jpre7Q0=;
	b=ldC1LO/1k2VPD6qFikK96GsQFwlQ2mXmPgFLtuVmXi1auRGEsoEodS87Ta4R0M42H3jQ
	 8/r6xCYnr/vrptgB9OnM66oN/HBlvuPjla+3uoZYfi8qRaF6CUX+zgQvXt+qDzAZHwUs3
	 WhrH7vEoHJX0+/FNpDfGQ6jzGwo9l87g3aBlc80+V33GuzSZCJq+tFyNeKn4Udnxjx1pv
	 Oo9fq7RgVYpya164wP5rvNk67YRx6DMNlg17QaeVu3jGL8q+krhqsUFyA9BtsNzbDgrKj
	 TVtzPAI35lwJWFKI4QbwxqYuev02Wg9bqxsqY0n7Xdec14Es/hu5XRXIayDGElmQtZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd+bdZJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B013606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 21:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd+bdZJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4EB1F000D9;
	Sat, 19 Dec 2026 21:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714272;
	bh=MFNBTLZ/J+Qtidt5j5xN9PHuhr1ieg0qvmF+jpre7Q0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fd+bdZJ9ihp0sfOrQt9zfXhAmwJBqEEPnRqmkCuAWmDAqLMLiptx8spZZ/sVK7u1c
	 A9kgx4H4cfC0DPb2UzCgg6dAyXnW+r1hFPuABh53TjBjr/QpUqO97oZRg+K+5VR5xy
	 7K1Oq2EFIL+FR2nIJC0r8SmUKmb5ZAjhuUlXW22sXvMqCKZoXTPaDkyShOH3LyFxZn
	 DDh6ES0K9sCsYUnCoEzYxqP8Pqyv7gQuYZqZ8yCGQiAauQqm3Y1YvjKTqMBIVlTdPT
	 A2SLVwaIPwYqF/LEqXP+M3r+taoVCdgRn729g+yQZ2ETW0fArmGwH6nwUAj8zPVNN9
	 PNV/+XvCgeTjA==
Message-ID: <sashiko-outbox-279828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] platform/x86: add it5570 hwmon and platform_profile
 drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Kerkmann" <s.kerkmann@pengutronix.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
References: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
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
Date: Sat, 19 Dec 2026 21:04:30 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: it5570_ami_ec: add support for ite it5570 sen..."): 3
  potential issues (3 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-v7-4-topic=
-it5570-v1-0-0a70e8a9b234@pengutronix.de
