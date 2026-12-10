Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909153;
	b=eRP6hefOc+WdVxY5XVmHt8ko4Hvnt4fDOno0hJLZaBF4Loo7q9bDFjn80RdegjFTv/Vm
	 wsokUzBHJ2sHn2eES/RkrT3MFXrZJsmsR4hNIZFug5QB9740d1CygvNg/ZK10KV77fTua
	 xmhRH44okYjm6SRYAmwvXiyhGerPIuIQXUfebApuzBJFWYoFlGxSUjgBPzdifRW16W6pC
	 KBn0rwEd1SKkqMw0Iw3c1Gcd6oXaK+ZPiRgW4mSmU6bD6Si2CCxdowYnPaM5oMnxTawE/
	 AVGqxvr20PmHjcV+nxa0MZ5ZiS1UUIuNMUBcPfcvvZq+K940wYH7ra93PMXFj5IEwPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d8CRO7Ib67f+T8mG8ztVUBGE9dIOhgSeG926Zital7M=;
	b=zPROOoNmIEl9paqjAQaY+jJx1Zj0yT4sTE3aGds5NcVdkvII0ayXpKq9ZvF7/mLNs8rP
	 t87MgMTfiC7DrrGVO4LvI3TV+pmFo6yrxHLdzbvtk7IpkgdA/uDSfbgvKzh33QLEcGaOf
	 WmvfQSDyDCmx9uxD22F3rKz4qnRxtfAGBH2AQniE809vnWo2S4/ViQkLG3frew/1FJIJw
	 iVTiJdRVdJ9PiQHDreNM8+u5li8KOMgJNpYOzsUVRiNBr2WHnD4NyLqN7wcKjJMICkKDE
	 hOzV+r4pjyVEcGoZHYYoMaYcRZvihAbrgk6XM9i0VWELKHeWxPxH9yoanj2246AHy8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdOYQKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787EC606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 13:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdOYQKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432F21F0092B;
	Thu, 10 Dec 2026 13:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909153;
	bh=d8CRO7Ib67f+T8mG8ztVUBGE9dIOhgSeG926Zital7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIdOYQKcvLbJAq7NqkFHeaow0ntysQRYy4n/pajbu3B1uwg7tKkacDh0lPW9YAd0G
	 dRsXXebo3B3gC27XlzAY81LAvaTkOk6mmZLW+ulL+iKN3eGH48n3lbLbEt1BUSCOkf
	 Qo979Wj+QGbzi71SoEd7Y/cCtzJTfrnwPraX9UW7bwOAEc7trNFXo22Gz8U49Q8sww
	 5KpILxmUmE1l1NgGgBFHE8ba+sR0ucVCtA/wveBL5gbrKFPopiSFCQi2nY9cZjZRLZ
	 aW3ABE5mMfjjpMAfHtzErJRZN85/mCBVYHhS0Ov2SPnTM40BOJYawQrNMFdtSh3sRM
	 oaDkCRLgj8U3A==
Message-ID: <sashiko-outbox-261149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] platform/x86: dasharo-acpi: Add fan control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RmlsaXAgR2/FgmHFmw==?= <filip.golas@3mdeb.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210131035.1884261-1-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
Date: Thu, 10 Dec 2026 13:25:52 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("platform/x86: dasharo-acpi: Add EC fan curve support"): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210131035.1884=
261-1-filip.golas@3mdeb.com
