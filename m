Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929219;
	b=UxFokTQ+BHWCVmjGokLlHtxBUBl5UbWu1iCuoNl1er55gxPvjbo9KCYie1vQAsnkucmz
	 6W1DfKCQLpmYKHiVBg9JcHIf+Q5BCITVS5y8pQ3B0QSgTouojVbu9N2KerP+NzpuQd0VZ
	 8oSnsWnjOWzPQl1UdHHq/gi1SyH/DtvVKfDUePBmYKmCAMBM++o5lkam1gdwgd55OG5bj
	 nwg7ywEFUadyALPAuTsSvHklu49eaUdhQK+kds6+aoZ7t9XEM4fkqD1ZVurpb77K+J5MY
	 OkmWzb5TJqjmkxLCzxHtd51ywKNru+RkO9ceUX0ELNojIQi1jzdOJIiefPUfZJxHyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=72YvZzPbCyiXjHLUP+4h9NhLmbXZ8nCYkvpCZ6kZfM8=;
	b=igbYiEfud/auaGxI4CUVojzha2w6o9uZ+SZAKaTkWOcYH6US8gu7ZFjfQlk7Yszx0yMK
	 lDuRkjVyhtJ+1/yUfK43vksLDkgim0o5QeucCvqbPs4chF4C1qBm4+SuVJW9cyqOSndY0
	 bipjRgjbSLuIBawiUSOcSN3cI5RtyeZ4qIULThoUWr9Mvu705/g+6AjgG/YUK2eCZNAED
	 eY4KxrCr5M2FllSqaj7XTScNI4AcKN/3n6EJO0TxTutkIOtLLyQ+QXZ4y/d2j97wBDTpe
	 B0fW2aibZ9kIdsTcw9DZTojBAXIU9Cu5lzOJAESjyJZa0JG2EwFS5ZyVNRzK0dtJZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAysnbsQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52963606A31C
	for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 05:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAysnbsQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B621F000C1;
	Sun, 29 Nov 2026 05:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795929218;
	bh=72YvZzPbCyiXjHLUP+4h9NhLmbXZ8nCYkvpCZ6kZfM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hAysnbsQQt5eW4QfbsR3AZaFvDOeZxpv9pOHMh/gjwwkeVI8YbLKVh7To4q61jxVt
	 j/wE9QF96Kv4bg3TRP8V57oKA18Ge9pODJbJt9y514TyTJksXEdSSBdWFfLkHrln8f
	 PXeFheLItJZffUmeWY+IjjiAHsnb94WrzFAkw7CKdQXOvrAn/6jtcgJuF2fUfLw7Kq
	 xsRXtgci5EnIKKb4GBbPZVABo6LAODdPVhCXpYYg0f6zgndRZXi2jzAh4YZnR2AubI
	 +xNDmejpcxt+qi8NC0V3sG1wpsTEcBgmi7y0L3DgYScCeUftapb170ErGZdBwI+ON6
	 BFJSv5nWeC/dQ==
Message-ID: <sashiko-outbox-239330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: fix spelling mistakes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vaskar Kafle" <vaskkaphle@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <179592910887.2222.8084251064997207106@gmail.com>
References: <179592910887.2222.8084251064997207106@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 05:13:38 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> Fix three spelling mistakes found while reading the documentation:
> two in Documentation/filesystems/fuse/fuse-caches.rst and one in
> Documentation/hwmon/dell-smm-hwmon.rst.
>=20
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179592910887.2222.8=
084251064997207106@gmail.com?part=3D1
