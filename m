Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795611;
	b=uzBceOx1RbclAMHZBLTA6X5hte9XwlS+AAQLLxNgroKJ3aWUGZIk+4txKHxrwXetChFA
	 ue0KjE/eu5qEZ8Ov6/LjWyKITDrlRd/IXoKGNaC2MnuqJ7Ow/NnfSNKZGkYX7WtbFze7p
	 QXQe268a+l/vW0Q3hNn3c0zGN3oHehwwtUy3QcDZORAPfI0yYYoeEsmCk2Vd30DjlNpQP
	 8oenycntuIvZqII75QDLtkW4KvO6sEnk2zVmUjRBd3lmjg+7Cj3tbPJmVs7Fh7DGQYE7a
	 Xhl5SVBN2kJs7rAdsYtVT+u6+szw6SpfX8nTeDHSlDImxwOdnerU+xNPG/jpzdUYpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JpYvgZMU3ZY5EO3ns0Tl2w5owygqUmLVFRHLgjmzMGs=;
	b=oQp9XX2vYR3ADo79q1cRc8p/tBnSn9C7tWd6tGpfw+zeEUPPounAC6nB12D7OAB8I9SP
	 J0OVXQvf1cUC1cqi7mKFvQNJRx9cylV9yGgC1oSCq8U6RmHCqGrWZNGWzf4Bz9OEVZ3nU
	 1dQKNyxp9/df8QiVweSscgUdPR11x/n55R+Kx/TKGitXVbt4IbMDa9EQaH5TJpoCnuvIT
	 ukp6T3j3PevmpjAUzIDLCCL6rVmwnjEI/4BH3G5tcro3r8junZfGlWitgvLV4zZmDjXi2
	 ta2khFKk4aGNgtZEtQ+I25qctdV7Kq8ywwmB1BUd62lF891M+Ddou/jWp9jpC/ItoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgKPmdIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F8A606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 19:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgKPmdIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16EF1F000D9;
	Sun, 20 Dec 2026 19:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795611;
	bh=JpYvgZMU3ZY5EO3ns0Tl2w5owygqUmLVFRHLgjmzMGs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UgKPmdIplxn4ok+pgzx1XVOEWWP9hFMNRKHwGD9eqoyGD/FPq6U5W7ebWR3XdATnz
	 0o1Cd+6IqRzZNVSw0xmmriyqrm2iSFRmMc97QZQM3TarQ1J7cbkx8+/fhiGFUrc4bO
	 jy3K3skVX/c7yJOfdUBkOLlM5JbPxzd1EntvZragstz55c2VgDrsyLqqW+aSLxROGC
	 yv3KXlAOGtuRFCPF8ceksrZAJfdZXIXtbS5rHqQ8uhN70umbkCN4mGKoSKoo/12T6p
	 9FFTdT7z6r7IMkvzXehYpeSCpe1otRUmhafcLs4LhXx/4ipQSmdDPBY4n4B3kNSHFn
	 e0/BY1Swudo5A==
Message-ID: <sashiko-outbox-280646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (nct6683) Support ASRock X870 Taichi Creator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Weber" <webertob@mnet-mail.de>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261220193427.1011696-1-webertob@mnet-mail.de>
References: <20261220193427.1011696-1-webertob@mnet-mail.de>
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
Date: Sun, 20 Dec 2026 19:40:10 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193427.1011=
696-1-webertob@mnet-mail.de
