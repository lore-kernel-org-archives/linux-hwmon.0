Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849345;
	b=KYrlJkZaFRI/FffFD1Ictj9o2jcGIlgs6vuKLCRnddOu4mOp/Eohyz+Rz7qsYLfaQUpW
	 QTRbu68q7veIziVlXOfTTqxFb+RARYHvJiPe3bdqp3TF+dX4W2HYOy/08wZX4W3wwpi8C
	 9frenBYwSYGEHQkGlmOipO79ndWP7UL6LPi2Eyw9K4VnZUw+fI0wWDARz+Jfk9FhUwXVQ
	 X2Frz35WZMgBywbf3BMn3p2zGmF0VeTqhvXmvj0t8t9S/ZvKv9oEvHEfwoKa5CFYZ/9wU
	 9jz2dD1ih7RIkAj+lMlIeXepHSB2sGD1WT/Wq5f0ICsBaCD4wLxVBzR7dY4MwlPtBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9P5/c1MhcDTEy0PfXSZAP1XU+FfCV5OKulYu/bUeYZs=;
	b=n7SkzGbAZzoKR0pFdZ+Z06bE539XOVjfeMf5Ct1MxlKHllz2QbKHGaTDvzea0mY2q2ue
	 JXMrmJXEBD0T3mWBsj9wzTfBDM8ij6BBM16NTnp9+OT5uNTp8lb8+wBh+d4pODppg1E5N
	 FnWRZqhJ19h8BF+MOe7wgAz4mThAWHgQmyUWxdBgBKtl/sCSy0x+z6diRpSMBXPzew0gg
	 sCq4s7lEKLgeGg42vkdo2jiK+8MoK466R+0OpJxlbibAsKoqfpsTBHb22Qv+LWI77/U0N
	 yeeYoRyGbjJWmUxiySFkCz7V3ykQtKiPjuJ699XlSMyZHBVilDEwdFVlVIuZtQv/sag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jXkw/tTp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C6C606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXkw/tTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500EA1F000DB;
	Mon, 21 Dec 2026 10:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849345;
	bh=9P5/c1MhcDTEy0PfXSZAP1XU+FfCV5OKulYu/bUeYZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jXkw/tTpNZMzQAmkDwxvM2cpcnNC/uLOl5qw8InlzV32FMo1PTtH3qxskmpI8LIqu
	 RTq/ymfslkYDLM+Zv79PGI5jUPTvc7yvhfn1SzUU1HgslE/9G9E/jtwA4v+3MG5+nt
	 LXGDop8MSD41PPCmhEe36F5uQGyk7yz5r27Qrx0TmNK2VbGLcqWUkh1cDIHRyM05pQ
	 Yj10t2Pi1fA0LWqhLnSH4TsI2TgcO9uWYJHHlNr3tO/9NKxgcayTqc3+rTHMxKG/qV
	 llqWauD5y8e2cHTGV4Z4iktGoGIQZtGc6RlPXAnqsWiMh4DlH8/L19S0QVgEiw+uoY
	 nW2zzhCEuhoug==
Message-ID: <sashiko-outbox-281492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/14] hwmon: Convert eleven small I2C drivers to
 with_info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221102225.3299763-1-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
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
Date: Mon, 21 Dec 2026 10:35:44 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1-12: no issues found.
- Patch 13 ("hwmon: (hih6130) Register temperature sensor with th..."):
  1 potential issue (1 Low)
- Patch 14 ("hwmon: (shtc1) Register temperature sensor with the..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 13 and
14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102225.3299=
763-1-killallthehumans@gmail.com
