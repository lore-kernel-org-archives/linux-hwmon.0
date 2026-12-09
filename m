Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853804;
	b=1vibq431GIeA6UsQ+LepQcDLRoQC1v46IWHPxYvUbhKVH6G1PGALJAK96lZ9ZJSdsYKA
	 Ivp3LODi0JNKCDhNkuRxIzcwi7GL8JQgslrt0Lum7kLzQyk/obI9chpqff1D5obxsMnZr
	 OzSk5emLgcgY9FdZ+YCntdmn3VSI+f+UvDQuxrS1Au+vTDrVRAbD3txKJa2OtfSMTzqAP
	 JIOKTU6P2id8W6vnKaZ/iIJ2QtoRMRvJyB/jIo8cSn2MOehT8Jnrc+0pEJPhxQh+WGKEX
	 54L0d0ighxeuBz4cOa+TuiSCwHVSMEko6WmqfVcwzPEoe35dwgm71FCXGXALHHN11Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853804;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2BRMtgq91BMchAepGNHtgWIRSBE5Fn+GDMGatC1FR3k=;
	b=eYLDm9ibCmJPsHSdVw8CPmjvMwBBPb3tRGHO4C8i+SkaAd7N7z+BdoAwvtnTEpwOhnhf
	 3uq80dbmL1k+N9Moz26ch9mK+h/rCekQ+SXQR16rluyvEfTUw6qhiZ3i6eb1iCcK0PBtf
	 wKNU8pPiCHzNvyB80Macv3u/v7GRlPQMJWd3RYJs7f2r4K1koueTRFxveZBFtGE2bNkj3
	 5iiBt+YCcxErx1EjGE6Pi/5gyGUTHO5NyIptBcfT4B9vMOEve4Kf368qdk49eiZSqBPM0
	 oeHQA5a3P6/F7kmzo6d8w4f+cjYHjJfuvuTpuGVCJvNTVdQfto0Xpm+ed2+LTL3H1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exqs6C67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391EB606A31D;
	Wed,  9 Dec 2026 22:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exqs6C67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0E961F00936;
	Wed,  9 Dec 2026 22:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853803;
	bh=2BRMtgq91BMchAepGNHtgWIRSBE5Fn+GDMGatC1FR3k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Exqs6C67vTrugjf8lfcZPAEO25QZ6q81M6VtkeDlNzeI5FFMywo/Dl9Ahje3Nj0yE
	 41IfVW/t02ms4M3PLDDg4phubLNBQSAE0v31whUg4dVhVpI1CmIjzkKdugoVI35As2
	 ngsAnWRRRwLkfZwETJSNNXqYCikOH4NIyBXLcUx5F7phYI5WQmE74OsbscNZHG8i9R
	 fAxQk/mVUjb8mNARe6UVdr26uP0qesjPPVsBSmnq7HJWoJWgHfs4fO4Id93i5/cq1Z
	 WKginUoUAavpoMyieQEd5907KifOhInq2DjkKETtKuzjlaeMWeRGpq5FAkeZmvKlXQ
	 U2aVXu22S+CjQ==
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
From: Mark Brown <broonie@kernel.org>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>, 
 Pablo Mazzini <pmazzini@gmail.com>
In-Reply-To: <20261209-max17135-v2-1-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com>
Date: Wed, 09 Dec 2026 22:03:18 +0000
Message-Id: <179685379813.65207.1340494861916028450.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=492; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Z1JWxBkCNFqlLrhCiU08MOv4/66ZZex6lmqLsy7MtW8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlL6gJ/599vmPak7T8ZbfYXlXIpG4Jd+BpXuD48/FH1
 dKiP3LPO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARTg6Gf+buxW7msyzjjokH
 Tzhgsb3cM/C7nHVFBuNNvpKlUZ68mxn+h6yssxa+dqfo18qPXMw526IevOgROjFfekHnLJmqeoa
 3rAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The MAX17135 is a power management IC for E-paper displays. It provides
> the source and gate driver rails, a VCOM amplifier with a non-volatile
> preset and a temperature sensor.

> +  vin-supply:
> +    description:
> +      Supply of the IN and INN pins (2.7 V to 5.5 V).

The datasheet shows two pins, IN and INN:

  https://www.analog.com/media/en/technical-documentation/data-sheets/MAX17135.pdf

which don't appear tied together.

-- 
Mark Brown <broonie@kernel.org>
