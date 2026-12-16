Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428188;
	b=DqxCXvBFZNQmvlgqerSKogSovah+sMXkqZvDtOSHxBt0LpZph+hHkS2Z8s38Q6LRlmXA
	 Mjsyuz7kXfG+zn3Q/Wj4iknoXkz6thXs1jVmDuZuvuBK003Ls5p7XpQ2Fe2XPIzsU1erK
	 3BTTwSeMSZNmAjOPSCUpcLh52sqDWQPO9+TIU2UKbZJ1lAmV9sDZPkSYmVWxqu3rm+1G1
	 EjF4xuUFII5SNKVRYkYzQoJF+REiWpvFUku3fA1KtZbzpv4iksXWMOJLfDUL2jrbCF8lI
	 fmCl4cDhSi7B7Zyzv6GeP1R+NvLBFm0VDxiwlbAvynG3AJymLEpj7nX6WSQ8ssfp5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=467+m17CmfDtG2dpUKalH2tzMKowq24of8uaDlLLN4c=;
	b=qVywNOnnPz2L1obOoHN1sDTz0FiFQMnfvyEY5cpuYO0JjtCD4p8KPspoeZRTJ30SZyWF
	 ABggl49fCyoM0kGPRqCbkC6u7Ym4AqHuql95xL3228TA3j1LQdZdtNH96SJ8kan7aECgN
	 AG38bewQF9bj7DqMvtGeXPWgQUmTYMaqbAfyat3y0yVh4SCyc0bm/3UdOsD4soAfoXXGG
	 w0rN9/OxiSNP12fgwAH3pgJmOe6mbx+zQlo9saKISzHk343F3lUmomkrmE0rFwaqiq+XX
	 bKH/SsgjnPrdI4cAVAzsleui3S+k9RFRqMauCBlH6IuwrzwuNgLIJ2/4A2LgCZt31vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg7b0Ufo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634E2606A324
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 13:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg7b0Ufo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE651F01562;
	Wed, 16 Dec 2026 13:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428188;
	bh=467+m17CmfDtG2dpUKalH2tzMKowq24of8uaDlLLN4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hg7b0UfoIlDULWwwbEVDHaKNVJd6MetcNGUHpacwi9ApOCjex/PugEqQcAQP+NlcE
	 6Wxwl7tsC7Z4WdxO+0NPQ6x0DVObLcytrosEG8yEc+t2M5x45TwRX1/eErPUSFZwSb
	 ZcTcuJ3ZpY2U4d0BBqKr5vbVvcXlMfWNOKzKHYpIl8iMc2hZHpufd9lS6FvDYJOh+o
	 TP4+hbDv+PKjBjybD3tJs+MCzgH4Q3rTmT7y5CNVz1PB1fg048QBHVtBfhE/RVP3kA
	 9gaCHE9J2qTeCndbaC4H3zbp41RMRLq0JU43dH+fRJwoX6PakggKiHXgSEy1RPttxZ
	 8kULnzE6kfO4A==
Message-ID: <sashiko-outbox-273078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziqiang Xia" <xiazq123666@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
References: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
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
Date: Wed, 16 Dec 2026 13:36:25 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-emdoor-int=
el-wmi-rfc-v5-0-a1d558db9ee1@gmail.com
