Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183247;
	b=4g13HowAWg1v/Qs83Ag6lQCAnCPmX4s1IgPxpCGKSasmR586dMJTo8WP/4QpT2JsaWC4
	 jiO3G8TKWvtk1I/fSgUCkKQt3pcYO1UJM2wN8BrolQTu2hIa+SgQDFlqX6CdEIKQ042K4
	 caRjBjejHSNeYpL0jWCG6Y5F01SuqO2yLH4VNPU2qhtOFyrFFx6eGcFv3LoCvy/s+lZbx
	 NWcun/elpj7pGVIAbI3A6RE7eAWp4zGX8X6woTPeA/ivUiFOi+k9Wha4fTXJLBg6cppTS
	 5CH5bQ2PcEz/mOjYye82Ok2wyQ1eJnPrDZCGR6P7aqtlRWRtt4Ru2aqQuEYxJ7XUpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VcjDY0+aUkrvJPb4BhXACQl/2dyrJY7pbf5xet/XUyY=;
	b=cE2X52n+OUuPswtfL2xR6Q0L3JrB2yMFFJEWBjFS9f0G+z6fRbcBaLeDqnCdYkJIkIde
	 NlApgiCVnHXFO+tY+xvqObDg3qwzxDS1yJ3QyPzh96+J/Uq3LEzN1OVBUqEL/Iitz6ZpS
	 Fdl/1sRHTA+q9r8lo3J/5xYobBX+pEAp/DrZCAgrigDCGGpOdK0DvI8qX3u1w6X6ey9sp
	 CuH7svCo9sX+r01PoWzLJgEsGkKspZzR2c76t1vxhydapIVVJzZLm6W5lOcsxNfHKVaR/
	 c+9rRA0xfsNoiokL19svGuAVjvQ29aKNv4FzsKpJlHyLTHzJPSz7Xl+K7dET7akzQPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRpsOejr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED38F606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRpsOejr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606361F00936;
	Sun, 13 Dec 2026 17:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183246;
	bh=VcjDY0+aUkrvJPb4BhXACQl/2dyrJY7pbf5xet/XUyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CRpsOejrzUDIcudCl/GU7i1NpWq90WuSa7w7WIEwvuVqy97RbE4c/oTNjEurECp4j
	 QC7VHnVw9NPBgF36ANoefQiziveZ+W5Yl9DQ/72vbNSYaNKNevHaowzPRC9Bi5AYR+
	 yhgZSXYPehohqw6BhCflOgbxXWYKFdjm7v4IY7+++5B229vF4UW3/Ox7syhBNBcGav
	 +7BcBSueh4hDMhSXtGJKwvRr6e/+WLPHcx6jMYKEj8mo8iUBon4nQfGRduKMTe3uVs
	 j/2v07sVJop+8uiD4g5a5s5ffs5r0DRdKlv02Sh5U2zXOiJWk7/+QR9g/MM56R7k+m
	 D0ufQBlFoPzxQ==
Message-ID: <sashiko-outbox-267094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] Add Raspberry Pi RP1 ADC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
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
Date: Sun, 13 Dec 2026 17:34:06 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("dt-bindings: hwmon: Add Raspberry Pi RP1 ADC"): 1 potential
  issue (1 Low)
- Patch 2 ("hwmon: Add Raspberry Pi RP1 ADC driver"): 4 potential issues
  (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171445.8591=
0-1-cheng-yang.chou@linux.dev
