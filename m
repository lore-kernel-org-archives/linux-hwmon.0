Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349432;
	b=ma2ZRkgSRwIh55om0N16wIw9tyB9lHPugf721Vt/ZbJZitMM7qoRETsI8EUmlkc3j6r6
	 LxVavQWsoNYTmy9Dlpkc5AEEBLh4hdOzR14LoO2BCRuS7GEKhWRnrUcIhsj/KWgXns92m
	 ZuaV215mBYtSG8iszUU4w1Z9JBvl/tSuVQUZO22Gl+Ibyh6PWwZ9FttPr4UGo9QIuSmnf
	 uldQEtsKVqCL+wEkxZdSCRMzRYAwe7Tp4FIbTW7/Xlf3KKKqChM8Cq9FZCXQ5uxgrOXzL
	 6tp6fFGY8SW3ppifJeKDWOFN2u7mgZiXpHwjtiviZ3K/uMq2XCg8KgY6lDLkGWxfPSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AbeThOZ6GHb628ocQjCVzVA1Jdij85Fl1NGaElTIAnE=;
	b=2oxNyrNj8fy9zILqiO0+Ruckvnm3tTN1xc5MgggIFeORBmB9JzJnzqtohC0s1yKjbE7Y
	 FeFl1rueo25yiKf7fI/wcBvWqcSFy/Qe7qmMyxVcd0Gd00XGlq/ld1xToe71Psz1G7rH7
	 iTqZty6OTv8eUIrCKahudAUKA815t9OGzeLByB4O4e+2/73Lg7c64zNvWfOs0FgdaFisf
	 5lB9C3Ozb+VK7oO+wO199LNOza5IRBknRfo88CrSAJNcA7/R0cge9IwrxlNbZ6vdVpAYd
	 LRLUUJ3TTYQ0WU9lNV4aS8frWuy3AlTn2NzQ1pG7Z86SSmHxKY1FfMEnogBmh2Bf6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwKnS0V7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD39E606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 01:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwKnS0V7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7568D1F000C2;
	Fri,  4 Dec 2026 01:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349432;
	bh=AbeThOZ6GHb628ocQjCVzVA1Jdij85Fl1NGaElTIAnE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EwKnS0V7sqJzc6cOFcLt2LCXdUhsAb+XT8R7BbShxMYb5g/I89yWCIZrm4bdR1+R7
	 vW7s+kepmQspLTqilb193rSh0Fksi8hbaMQGNldJOAQb1/ZzHu//NEWJoKk56PVejg
	 E+5FrZVx6g0hBCyeFPo2lCL3qLCMHuS+KUJqmgTWsDmd1iZnp1Fb81uO8XoIBj4AJG
	 cQzphRdcTWBwH6UGprwDp1OIFoeBBmYeYXBglJj3EYVGZVDg+ZBGsHoCJ0E6h1HYmA
	 CcOwJBa5IhjOtGHnng6+20qOt2Redp28VtYP7/gfPLS3XwM1AD8tq0PmkafHWk6Pcr
	 7owr9OIsRu46A==
Message-ID: <sashiko-outbox-248927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (pmbus/ltc4286) support building the sensor as a
 module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <179634903882.74470.12607115542458648726@163.com>
References: <179634903882.74470.12607115542458648726@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:57:12 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> With PMBUS=3Dm, Kbuild descends into pmbus/ for modules. An ltc4286 object
> placed in obj-y by the boolean sensor option is not part of that build.
>=20
> Make the sensor option tristate. Export its existing OF match table as
> well: an I2C client instantiated from a device tree can produce an OF
> modalias rather than an i2c modalias. Keep the existing I2C IDs for
> other clients.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 0c459759ca97 ("hwmon: (pmbus) Add ltc4286 driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179634903882.74470.=
12607115542458648726@163.com?part=3D1
