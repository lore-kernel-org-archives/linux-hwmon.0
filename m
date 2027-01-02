Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894921;
	b=q9aiQ55HgurmnAyOPclYF1HG5L3Dl9epX6Ucc0ffbEzr9rs9Vx8o/EqwSTppZQRpgAxb
	 6NF4kv4inRZ7DxpKPN0qGYzUf/H37cO3AtCH2f0fTQ6PtT//TfjRxpJpoEVeJuWYTIlaN
	 Ez6yB2YmLUamRAteDw3OAi5BUepYejJQLXbf7q1qd3Ab3+rdcDQer+fFGidgbHP52DcdT
	 DDzRh1BzC1+ddiXSRVABofnkuRfFXGT7Ba8ElYVo9aSD5TeKY/DQuCYapWJ9B8OvlQQtH
	 alKiSCMMma0rvt/l42XkahbUdHFUVl9MZ0SZIuOoyRblWRttzMs8H75nh/FyLYTWnRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iv3JQVIjCuLPbiXfUTOzaw5w1iE4G7qV9wBP4PnCCO0=;
	b=TcwDaSWKgcFWbiiRyaYZMDi1cGuWtbVKGHj2HxLl4gc1rbZHO60B5BZJi/acQC9F/e2f
	 b9koqnV5/uLocJYBbo/bEkhtBXaJQdITi3poKucMmawWskfnvBXe1BwRbJ53wRkzjf1UJ
	 phMWwFdfiyO0D/7AoZ7+s3pOWlrK6nKGXfSFguEciFuD1/MvHA1ETKLIeAk6WXLl+YHyn
	 Wjbfgx5SnI91KI8XuRQJqU6h80RMKNp7ytS8TO1tSPQXPoHXAQGnV14343UkNOtDVHFIl
	 zl9Kgwb1DmGQ0wzIKo+SLBF+ZD/ar5b2pOhI9gOyLue3QbG8C420S3VpZOk3pBYwRVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTH9EFPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4877B606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 13:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTH9EFPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D33E1F000C4;
	Sat,  2 Jan 2027 13:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894920;
	bh=iv3JQVIjCuLPbiXfUTOzaw5w1iE4G7qV9wBP4PnCCO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTH9EFPthGdKSUpmXT1unIWh4oYQpV2Hi502/lRYY0dp7W/edqe7utlztuCPu/npa
	 9szrA9Y3KmubXwZC2COuk3M1a9SakyNQFqT2RFqzObsl+eHHuRi2gLLGaqBND/8/YK
	 qHZnYiHgZ+Rtz90vC5bh+3x8wA77pPLupbxpFHV83cI6lghEMBebStlgTSj+lPQPrT
	 YXXJhdMoOr6jI/UYxeOIeuggZDSGtIUIbdne9nO5D5c+yGCeQLs/+zqkhVISPy5zh+
	 0Z+xCN4ds/FirTPj13qZtUiMw24Db69/gMiR8i73ejWHJ9dQOvi0r692CsBe6ugeTy
	 pApSNBhaVUV9g==
Message-ID: <sashiko-outbox-295432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] hwmon: Convert nine more I2C drivers to
 with_info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270102125104.2102959-1-killallthehumans@gmail.com>
References: <20270102125104.2102959-1-killallthehumans@gmail.com>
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
Date: Sat, 02 Jan 2027 13:02:00 +0000

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102125104.2102=
959-1-killallthehumans@gmail.com
