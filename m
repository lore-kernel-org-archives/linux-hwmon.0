Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914594;
	b=FJF4XG0PQES0HR08+dmAOhhO4hFNI2F05t9Ow7/O8Jmj+wC3H9hmaTuMaop/BFMExR5M
	 eEfc3aMVJP8HbTOfR162mMWIj+hP8O/EkbRRFcfoWLAy47Rkqb2c7BpKZxqSZyBBKLho/
	 lAJlfmcXlsK+9QE1iIvVqGnqw3JMMkHIqcpaF8JeVGzYVRbPFWx/zWB/j6NbathIO12fq
	 xlGZuKKVVr7h5JmBu4KVj6ZtjxylxrlTj8BpW7NvcqUGWf+H+hAU0NhI0HrhLuwfl+qcd
	 k0FIsEDF7YTS4wMWlSa1uW2gzPjRQkU13Xj0C5BqOW5fNOLqLB2OBZlRUb1QqFNWWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o2VFbcHAVKMZSa40hYNBeGfGTR8szg9kxVZoTAp7z/Y=;
	b=3Y611TxCjFfxKnUJwCbXsE0nNhY+YawfmzR94j4F9MroWmx2+m3qWp411rPuJ9SytlBB
	 ldepxzNt1Q/kH6UXKibN0TbW5C9jD9SaLx4hFWwuB2YpC2/ijY5Flx3qYTQJNF3+uz3T8
	 u1R4NcZWLCms3Upl6Y0qTlv47tRZXWLKmQLwFnRyiwc8vfPaNBXpUucQJtA437r3cbPyF
	 db9MFY1yhaZaGz3MwBMfcrnYk27Ee85h/21066vFLgxxecd2SkACLLsYjrQlF6TQyDXOe
	 KV7FrjCvWbyCvOxCKIhAJQ3zLaa1WWR+J1HkKLX08ecaaPT53SNbfICAp1rlJbSahQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVllH56S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C912C606A327
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVllH56S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3121F00936;
	Thu, 10 Dec 2026 14:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914594;
	bh=o2VFbcHAVKMZSa40hYNBeGfGTR8szg9kxVZoTAp7z/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DVllH56Skji2y6t98cuPZIgFHsUhT8RwtdFVkL3pHamc31OtawCEaEbbIUF39oAQh
	 eVork9Qbjd4XHO0G3m+1sMWTBmdNutkRy91MwXGrHpMKQr1oo0tmWjEOKFCKBw04Ad
	 huI8a17M+BSiQew4jDLVlEuDDHXT/DhjuKND5goRicc2B/D7Lvt08jUtWUUZ+MtIKo
	 SFwVPbRUkz9IYjaMGU1E0jFS6jy2+48U+xU7ZW6+oMmZyZs3diBtDe3UpAbkIwQZ9R
	 KSe6nU4cE0UnhzszuPGIf08XcQ2jmYk4DKsRrY5QSbcpD5iCAz/nUr59GV9Kcz0AmX
	 zV8pnGOF4QLPA==
Message-ID: <sashiko-outbox-261367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] Add support for Microchip PAC1711 Power Monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ariana Lazar" <ariana.lazar@microchip.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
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
Date: Thu, 10 Dec 2026 14:56:34 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("iio: core: add IIO_CHARGE channel type"): 1 potential issue
  (1 Low)
- Patch 4 ("iio: adc: add support for PAC1711"): 5 potential issues (2
  Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-pac1711-v6=
-0-2be708c1376d@microchip.com
