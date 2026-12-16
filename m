Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408967;
	b=U+yxp2wGMjgWqcZ9Et0RttGWnbTIWCoLySjEEarB4lDIjRZ/B92kD7i+JL/O36B/DkTg
	 jrxmoPOokUSgH6cuBGqbNrpORNAPwjf0YsyW/Lgro6kxbpwgWOsAEF9CAlJ5vzHPhvJsI
	 OEnFCWYJccLqG3zkVgBB10WXvNmz2zPS45RAdjDBSbad9R26pOhlnlckR2mvY32FBhh5v
	 ksfow4BlR4gLCDdjWWkkdTm2XJO01vbY7bdq4iMRbUgQ3O7ZXr6O5cUyIsEUeMswTdrmO
	 YEWWde+cBYMaTXJPqEbjjvyyqCM3IQ9A1EZxBquEfbJYaWJp3wxG0lvATEaQszqoHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1gJdQGzqRHvqCHIz3jdFowmhdYzQkB6DHtVKN/rDTs=;
	b=cNkH9weUvHuytnTb2w24rXxs58TnlYd55pURF9HWxYe522FXV3sNKfhfCiYRj/GDTC0o
	 rXyULTFWJ/1wQhO7a4nmdj3k8SclPIwX0w/BL6o995ZqrVLCZnmBw7+hWwDdtR+uhJAvy
	 RxpV2fBYoQK32sHNsv6+wtG9+OZp6ZBKSlzqx3k3PidhmSOzuk/rI8F9PQa5dZAmLVono
	 y7uYS8PQLms84uEvR8/ApRIVLYh3sbJiKU4WPW9L1L61D2g4SJscD8DjZfMXpn3u6E6hU
	 fvsvtr9U2GAUQ8BizvNp160ILYzLw3wW8/upc+QGiR6wVrvsRDS17BOjNdisO2nN+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/eSUCBW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B962E606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/eSUCBW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4444E1F00936;
	Wed, 16 Dec 2026 08:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408967;
	bh=z1gJdQGzqRHvqCHIz3jdFowmhdYzQkB6DHtVKN/rDTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g/eSUCBWWCYNbic/LWk9sdvknxfcJ8ifj9+tIs0XAHZ+aE7NhOM+e6KEaDCAoDuK2
	 tqeXgNCxnC6yu1z56CbeeFc190STBO1Xj9OxFeiUU6eP3JW/zaFPhZuYi9zSh8ptME
	 +ILDppIvGicJlXfRYiSNBpa0SiyzrLADDiM5vjl30AhmdSfLRhVW2VCxyMHDd+LT7s
	 qHXpA33UvnksN+Ntwq9MFaN4RYq1K+T1AzzZyavGyCg0C850IlBLTlNxa7XnIWuvTA
	 wozbmcYPSUVZYTy0V/dFK8RWWCVwB3f7NUR4xm6NQ6H1LWFkxaSZvgd2KGHAcRNfnK
	 Bi634r7HeHZ7g==
Message-ID: <sashiko-outbox-272469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] hwmon: (ds1621) convert to hwmon info API and
 add DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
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
Date: Wed, 16 Dec 2026 08:16:06 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: (ds1621) convert to hwmon info API and regmap"): 4
  potential issues (2 Medium, 2 Low)
- Patch 3 ("hwmon: (ds1621) add device tree support"): 2 potential
  issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-ds1621-v1-=
v2-0-1d1a96cfb392@qq.com
