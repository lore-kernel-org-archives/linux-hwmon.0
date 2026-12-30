Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661528;
	b=Y5FXO2rDXGlnPl/9uINbm35DsmofgWW3Q/gyKrgIcf7gQmUiBb+eZhnt6obDSSO35QGV
	 /BKcf/xZe8SUJoAe7o528+EC72iXwcOExEFGCC13SqMHeYgWvuSDnavLh9caDUI0uRrMG
	 82WdbUJyDPoB5sdXvBMwzpEj5S6+3dUxGtSntM0ocO7oggfBw0CgXAOaCi1f8xRBb3X8g
	 J/H5ejSDN79toeYVOEQAejPCLGXvyNXwCMsHo09XFLfdlEKrpWVoX8fjXa7Ax29OqLlGW
	 9j/IJWcgcPv4+goc/9gybwkqWvqvVg6/+7zQMPe3hVYggK6OaeXji/HY/8T2A9cMFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=imjPK+iPuH/fSWt6X5q4weSzeccXKY/hLoXTRdYfkoA=;
	b=K4m3FYK4njhPqCLgCYx4m6ivivLzBwJNDAuGm0dxdAwWlsi/qnZeIwJB2C2Smf0rg0eE
	 uGS0x69QEedc38myUpDfl0N/mRAYgLmhZOyCTs8RgIgGZsnjY9MYH/cGcB2/DKmwVzwPJ
	 g9LGE2x1NAftyW/3kcMi1KQWhqIQ8sA5qWKKNNn7lJtj1sd1JHWaWl6tpxL7iP6WcZHyc
	 0D2OjiOWkQp0SrcRs9Qh03hPT24Mfk0mK8hYUS6pnPQVrvDRsc3DXDuv+3le1zYx3rThY
	 fShyci4v3c1StoAmAjZ2ar+w7ijEWvca812up1Ec+s5uN98cxMOG4Y9wso/5zAqmvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh21Z99u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D796B606A31F;
	Wed, 30 Dec 2026 20:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh21Z99u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599F61F000DA;
	Wed, 30 Dec 2026 20:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661528;
	bh=imjPK+iPuH/fSWt6X5q4weSzeccXKY/hLoXTRdYfkoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oh21Z99uvN62+rpogwGckjSVkdfgAtMAm1b3yAdNDpC7ncSl7McPT0pjck4LqOVk3
	 RRiHqRRRonpl1HOokURXsQsNH8/90uR8EEzDoSpVxtmXjp+Sajbi6cLt1uUpL9QomE
	 xwkzo9wWcx0lBwK39uItF8rEIB+JPBn7BsD/SAelSSzJvJqiLy+P7D1STZU7wqwwES
	 TxF1PGEtYk9stof4J5uHGIh+y1T1nT/2v2giQFFg2bAeARht9PxB2A0u+zA1FQ1/Wt
	 pC1b2Mam6AoQ0hPnN1ZDWqYZqr+xdWGQh2tucPsG9/0uUNUmvYmVGe26XTykUoYot8
	 hZ8GjOVSgaGBQ==
Message-ID: <sashiko-outbox-293279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] Add the Hasivo switch management MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261230200308.1903379-1-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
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
Date: Wed, 30 Dec 2026 20:12:08 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("watchdog: Add Hasivo switch management MCU watchdog"): 2
  potential issues (2 Medium)
- Patch 5 ("hwmon: Add driver for the Hasivo switch management MCU"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230200308.1903=
379-1-github@szelinsky.de
