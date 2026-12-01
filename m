Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150985;
	b=mX0w2au/O+y6EBIJxx26eGk5p/7wbKHTRAvPZzEf3sYjpSutp4/Q3ufdWzrY5b6io/Nr
	 LJWgZ8/zPK7GQjPogDxCXKqGXlorlKFbOCV5F6bZoLHHE2ekL+FpQvDJyw/dtw43YDehq
	 yF6IuQzZfIiz/P+UhCd+jXobrpS7UpzVP3u/oO/IJ4eIkqq3TKOaXe2oxmTgDW8GytB2t
	 7fdlIFDsyz/8lhbHMx3e+LBkEh6R1y1xE854pVanR2/e7yLlzadS8RawLs07tkJm/8a9G
	 d+u2eflXXQJiKWFqh5+iY+pFuq01ee3WRz3mx10gE4vLcSqCi7LxYICoPV2NSWl/KBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eqTtwc/WpRSFHHeG5irBN/j7kK7C1d5NogUYYWkoqT4=;
	b=l+gu8cGd97Y0eScWrNROjciriT+5seyG+FxzUAJ8tl3ksQUXYCHDkkFnDNIBiwhctmUr
	 aVMiqpNEY2P/69w4ss2m13oD2I+j8d/Zm9TUerzUjT6QAwEGrk5jaMhqupgVBRJNnfzTL
	 EwABr64Ju5W7ukR76/VS1te2uudtwaK41jb9TkH7hPPTGEGe1JiEljukdPcRVHmAj9eYa
	 Twqt+My2V6QnDmRgoYU37YKFOwBqpw1saxs8yDzC7tCjk9r7+q8lgdG/fMQVvkrEWHOk3
	 Ytevm8QNrxYU9CStfmX5B86lJ+k4SZaIQ00cHMHk6ndcsdCJNCDiBJFjvP6ciMVpn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z3/jZb//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB2D606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 18:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3/jZb//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3498B1F000C1;
	Tue,  1 Dec 2026 18:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150985;
	bh=eqTtwc/WpRSFHHeG5irBN/j7kK7C1d5NogUYYWkoqT4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z3/jZb//QkDRiRH5btf7pscHW4SrbZofo3rcxsupBzcfp0ke79EL0q4ZSAd3hhU9x
	 N7R4IQQsXtx4CUdNc1uRGMIdhG5tB6GRN51jDURZntl5ogj4inBBGfJx9xhwGLzf6V
	 d7fyQ1vjz46lFDA7h4xZ3wW7WDIgX0Dn+pLe27BtGf4p5abVWhDwYOmGfBInEOkvYV
	 oebv867toPUQj/elzrDaWHa3CSl6OzmU7DYfTNX6h0MDn8/hNQhM3ARQRCqhBYU+5z
	 mAGE5gPcqcAXhVQSeR/6VjWECPZ/wPdwURwNhxvP/xR0KPUVMLsLKGVJCRtHflVZ0a
	 Sz11jccvzuv6w==
Message-ID: <sashiko-outbox-244000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] hwmon: Add support for pmbus max20754 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261201183859.2704824-1-dghosh@juniper.net>
References: <20261201183859.2704824-1-dghosh@juniper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:49:44 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("hwmon: (max20751): Add support for MAX20754"): 2 potential
  issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201183859.2704=
824-1-dghosh@juniper.net
