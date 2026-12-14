Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259710;
	b=dIfPPTBqOm5/geLBqxxk+meD4MzQp/I7q4MGmDEwspqvxJBMkGWKIowO+FRZifYB4ZK3
	 GxdjrQqDLTEpCXM1NPRPekhJMd+KLH9lFpgzu1ETJP4FbLf0NWnLagQhM51vuQofToFb+
	 JwXZ5Zi51z/yjM0rISITrqH9Fc7nHR7N2wqzQyTBjQwFdy4393jCMOdToGJyQbUQqQ/cf
	 nOQRb+PH/w+NrOtYZ5/vGpuUqzDqk1brensf2eNRPmBVNSm2Jz+YmMXA3Cg0rO2WnmSXp
	 YWrt0zsNfoQ7FSLOWVeGG7jCm7ZI2z87zILF88p/JBaRvZxppW8y+fJEUBdnQTUSA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2XnvkignFYcvgLpWD9OJAz2FxDCVOqNqGW41PUram1E=;
	b=uF7si2LDKnD9h0R7fNVVNC9qpSlcbvmRjm3e7h+oeKqELme+Ms1e19BK9rzQLiR+QbV7
	 oQ+Hocm9FEwy7vWpyyRWV+meEODFXIjbvOQujSqyCgJdJkaSuLSWXqKX9HC6J5X4NGUdx
	 2SxHjkZZ4yF/C82n8CE7ZlubCrhsD4rW/detkPL04XgCFANh33drk0+uXKWG5e8Lr91VD
	 Slpf/AXKho6vm9fMVZL0yFv4oT1WC78qYkbVXWiKDzy/qqBL63avkfL7bru4uZjkcjjF4
	 reIapmMmXnAZZXyj1ol1BT9xItjO/aD/jU62RAno9YhwuCFuLRH2iTWBIHSUx4Vh6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHNfmPkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BF6606A33A;
	Mon, 14 Dec 2026 14:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHNfmPkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C3D1F01563;
	Mon, 14 Dec 2026 14:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259710;
	bh=2XnvkignFYcvgLpWD9OJAz2FxDCVOqNqGW41PUram1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AHNfmPkgUeZwjZVwGYTMm5rVmD7WfbeZTXswihfbxbrr/Fpk0F2/xaBCwdyrLWwnt
	 Bot3GICdLlqrKhHtSHAUFtVOdHrkZ8PqpTXezR1ooavDbKDpEx7d5pRJ1zLTT+6680
	 ggRa9yU8cKbV/mZnk1RJn01/bP2Op2DGK1I8lSDqbf8VwZBe7BUqg++VgKU6uwn/fH
	 KelOEJ9fwTmugWMQgmQGTUF88PGArreKfIQcp9+Mq51F27m74QXzUH5LR05hLcmtCY
	 SNBU2evfdHlsoBY7d+aJ71w1pu03mvketG0synDGgQUKaKV8xIqa8YUuJsFjfSfR89
	 ZBOAcT9NWZ3PA==
Message-ID: <sashiko-outbox-268764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and
 LM5066H2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-5-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-5-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:48:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: ti,lm25066: missing fallback compatible for
  ti,lm5066h2
--

commit c5732b5e248b333b03049bde03c181fe9b03162f
Author: Julien Panis (TI) <jpanis@baylibre.com>

dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and LM5066H2

This commit adds the LM5066H1 and LM5066H2 compatibles to the ti,lm25066
binding, along with the ti,current-limit-microvolt and
ti,adc-full-scale-ratio properties for their current limit and ADC range
settings.

> diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yam=
l b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
> index 30e17bca56144..8b88e0bf2885a 100644
> --- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
> @@ -15,7 +15,12 @@ description: |
>    controllers or eFuses in various contexts) are PMBus devices that
>    offer temperature, current, voltage, and power monitoring.
> =20
> +  The LM5066H1 and LM5066H2 are the single and the dual gate drive
> +  variant of the same die. They are otherwise identical from a PMBus
> +  point of view.
> +
>    Datasheet: https://www.ti.com/lit/ds/symlink/lm25066.pdf
> +  Datasheet: https://www.ti.com/lit/ds/symlink/lm5066h.pdf
> =20
>  properties:
>    compatible:
> @@ -25,6 +30,8 @@ properties:
>        - ti,lm5064
>        - ti,lm5066
>        - ti,lm5066i
> +      - ti,lm5066h1
> +      - ti,lm5066h2

[Severity: Low]
Should ti,lm5066h2 use ti,lm5066h1 as a fallback compatible instead of
being a standalone entry in the enum?

Both variants share the same die and PMBus programming interface, so
Documentation/devicetree/bindings/writing-bindings.rst expects a fallback
compatible (or an explanation in the commit message if they are not
compatible).

Defining ti,lm5066h2 as a standalone compatible locks in an ABI that
cannot later require ti,lm5066h1 as a fallback without breaking existing
device trees, and duplicates matching in the schema conditionals and
driver.

Using oneOf with an items list pairing ti,lm5066h2 and ti,lm5066h1 would
match sibling PMBus bindings such as
Documentation/devicetree/bindings/hwmon/pmbus/adi,vt7505.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D5
