Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536827;
	b=B+6odwAQbUwdmrIp5b0w+WBRXjFWai0Pmszfw3JXXgMeSVpJaoYsy7y9jWYK/f9Psq1O
	 szb1I2o3grYmr7i90WolFGgENgN5uSQ/ofXbOGyHgAuwpwLgSpOQ40hLKOczbQJ3M3Y6v
	 ideEz1aeOmsazUVllSfbNkRWh7JTMQEV4DPULnG0Ot5588BW6n9Qk9+xrK2VT9GPKZFxN
	 ai6dKEePdxBkqhpesDGW8XhmOOOJKpqx2Ix0GS0BlmvZVjopyOJPcxHWB/R7G9Pbma2lh
	 xpe7snH1OFf8wXiEv/LGKU6nOATyv9jjzCKKHXRHfCOplVd05plpTXEpZGR6t8Zoo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xMRpsD9DXFhbH9sK+Abg1Q40OT/YLpvNFS5+/f+F88=;
	b=Z08ShktpszLwecQrCQgpCSrS/48bSxTsR6z4VBQL6+HrTE++HyEt3KYJy2IwUuY79Lr2
	 u+rGurxuqR0aMSnnVcsdYK0vg7deIno+ZWcCkkyaYKvt5K8951P+rjdxNYwDyv046tuBS
	 JBOVFr5bhnu30fRs+6RYlLQ/KNwX4Re76MRpQvnhpt5QeNEtFl7s4bZvU06OQJAyLC0EX
	 1a//8u9WUu1iRy//IzIpr9g3cAkmyI4MRyf95WLy96afI6pC9WnBnjqonVklmUibA2+IG
	 NQtkG0YwDW84cb85u6QFqFA2RZSbiqFnnKbGa6kTBQXJPsUmI143XWkrzcGUOeBDMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoAHZIr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6758606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 19:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoAHZIr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4FF1F000D9;
	Thu, 17 Dec 2026 19:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536827;
	bh=8xMRpsD9DXFhbH9sK+Abg1Q40OT/YLpvNFS5+/f+F88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SoAHZIr+k2BbMyEcl76ZfPGOCX8yWXW1McNLM2fFBfb9hOKWARHyU5kSYPBTlq5QB
	 Yj0bN+hiMfTsQCSYnZ1Imit7a1EVf7fG+z2hkJHWeToTDtUaJ+hfLA7gCLQsGyvyNk
	 JXl6gS0e/TQ/WxWrGyMR1ZXXD2DSxaGH36yK6FbmVqWqEq9w5JrN/uhoD5xlibuAiI
	 i9hOa3tbGOIkBYBcKQefLRsQE2iEtjujSGp/mYgVL6xyQqXcuJF+2Lcqi/YeRlAcck
	 OJxQK8EJVE29PlU0DcORVQSfDSc5g4hQG5b6YBwyB56ZPNttiIMnHwZ6t18ztsXz93
	 dqi0I2dZUXCOw==
Message-ID: <sashiko-outbox-276074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (honor-fmi) Add the Huawei MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261217194316.20917-1-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com>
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
Date: Thu, 17 Dec 2026 19:47:07 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217194316.2091=
7-1-christophm30@gmail.com
