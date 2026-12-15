Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302740;
	b=jUIHERXhwykEZR1cCUnM/o7YvkrxnpR+N07zS6/5ZoAzRQTqLipbBxrZcSs0r1qbZOWX
	 W5uYtyhRvqVtYrQm7LvXXEQdS4s/mTd31XUF6647YcYiP4/QguyTAmVIOHdQfoH3nX4Qo
	 /RGTlcdRvALz7XsNtp4WnAcZRgZgZIWRRyTM0EppM8GtFk1wBTyttpncGUorBfQbAl+MZ
	 MeHS//x3Ku96ug4yiK73gz9F8c1eFwkUrXiSNaXMaBcbXDFsWcEppB3ihWR3QQUQ6+l50
	 xjdYDn4Zb/9EqqaSIIQZp/tfe62euaZmb19anr9iWI1gIX1iDA38ZNkYbgdInhADlXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1GY8/PEn2wwy3CyzI8k+tspX37ymqceLOq+EULsOV68=;
	b=2LA1j536OEYgj899qJK3QpWJ0lZbnTaibX6i5mXkEkbVRb3hsjuC+rhTkrRamWzj4t32
	 4N1GLwA9/6SIrlkiVjyam6LEAJlY93nMuiDkys9sVZJDnBt845d2nXk1OlGGgkMilUwq5
	 ICWicGuz36eWnUT8rxBw9zfNYyRn6Iwu3yPXx6b8IieTtFSWY0EJYc/cNh57JAYCUm9te
	 5+a0cjzeffbOlz9GSS5YA9HVcy35b+NoAvLXFugUkzj1Itu8zUtGpiVRbck/8K5ubuwrl
	 uFminKmvSks/mu96Ex9rIAS0NrV2jwkpIpnWEPe/DP+90ohZcHM3jiCMV0upYuBEyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HF/Pg9ns";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AF8606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 02:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF/Pg9ns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056011F01564;
	Tue, 15 Dec 2026 02:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302740;
	bh=1GY8/PEn2wwy3CyzI8k+tspX37ymqceLOq+EULsOV68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HF/Pg9nsUsDOsK76A+2nyHjY1wT0AmHxcZrwMJQMRvd5lBreWJkmMRiixzTDn8gS9
	 87S+Iy0SwN0f/YA/Flugs1HKJAp/3MHDzix3Yl1hdspt2cQybg3Sp3yIR/RLsjEPec
	 RC62gNuFH3Fz0/stGyzFdAdKdSpZZhtH4zW2OBqqwejc9SomBWgF6kqELV2GIZ4Zk0
	 IYuPMqD/dele044smGsXkAOiE7b+2Ym7iepRET93Ldav6XLuo54kchbXOfaTpWSNaL
	 r9i6tn6FzmOIIdwuHKAQ+43sySD+HQej2CzTYUGvP7mO2ann3ieUgz7fxcIdDsPpqU
	 RnLS3FQRuUIGw==
Message-ID: <sashiko-outbox-269847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] platform/x86: Support platform profiles on TIMI
 A29R (TM2127)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miqi Zhang" <tsubakui39@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
References: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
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
Date: Tue, 15 Dec 2026 02:45:39 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-huaqin-hqw=
i-tm2127-v3-0-f24c0525c877@gmail.com
