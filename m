Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538820;
	b=BBwS/ZMgslZtMREDy5wusPhtTNeWHrFaAJ/OYByTlOIF3s++JQWSWqwsuA3HK/8LkKKL
	 edK/5T1pwf6SYp58pVfBAauzV8tDPgS3Z6ptELi527nlD4NOVXD8094LiD40MTJf2sZfh
	 SDkwCxdSqelSj2rez4smeoVUM/ofa+43HHTSfvo3juXoHWzIep9FLwo7bTALdN12XJVVN
	 eP1QbxzateNZO9WORGL2NoUybBsjH0QuU2N3RKHKL96wnv9BRri8QkC/fm0Y80HCGQhgM
	 ec/jja6T8a4T0RUg9aSYBYXqh3iQeGtzcFbIWgFoG7HOghSE/XkwIHsYv3LGw9ITEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0vNmDzmoBcFb8X89h1PA5OOH2mKING5JX14TLcqsIsM=;
	b=qJn9a2hymecHNOmftfGMOB0PzHg3pEa5PoVYzc68Mk79RUIpMoo0FjXj6+6fvgGouiEa
	 A37ZQhHJVoW7cuEuH0565btw1pZBQ1V1XvNSdkq0Vd7VFawM1rEK603dd7hX/dRHHJA9+
	 HJc4lYPINYHt3ihE4fXTj9LYF1Qu0+GSccmz+EINztZtZ4Wh+ylbn9UnyPONq5fJlYStS
	 ky47Bm11woZ011XCyvkzkxg+Jld80wUeaaBHuFgX40mruiDTAbhvbhjsQE5Ym0bj9xEY/
	 S6fRbInabNqVWyRyqnMROQCRTo0F4gwTp9O3bSSHFnWufMRTO5D8K01+egj1Pc9HTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aybiHHYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB8F606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aybiHHYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E44B1F000D9;
	Thu, 17 Dec 2026 20:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538820;
	bh=0vNmDzmoBcFb8X89h1PA5OOH2mKING5JX14TLcqsIsM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aybiHHYxNCFyzBoHYaYwB022qxIXf7BB6fuZislVjPT2qNac/Ydkuh7idWT0/bp0F
	 j6Y5bljOtLOsMzQuiGZ3ryTvtAnn+lRKS73Ob6XlBQ+hpvf9UkIYw5y/GiNj61k+fa
	 TBi4sxBsPHCxb0SO4tMXzG9KbqkXrKPwb3sw8zaP0JPMPYDLbTQkGaSpBFqCYz94oU
	 dq3d8tIfz3sidhHGkYt5nafJs5373pJe/QEdFlHSAZV4VsEJgIrU5XAsPNOyxYvyyA
	 b1DHBfQPhHcZE5dJnhrREoyx5jJK2JS5cp5nfMfKIFn3rNI8Vpe7QKqwyE+OWEMubg
	 qKUl/8v3hmO9g==
Message-ID: <sashiko-outbox-276159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] hwmon: (emc1403) Fix diode fault reporting on
 EMC14x2 chips
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261217200924.989903-2-linux@roeck-us.net>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-2-linux@roeck-us.net>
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
Date: Thu, 17 Dec 2026 20:20:19 +0000

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217200924.9899=
03-2-linux@roeck-us.net
