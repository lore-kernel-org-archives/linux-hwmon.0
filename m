Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607365;
	b=HyKS9ciSBicwZdNs7wKWEIR+X9aezhB6qTHDLPMO04s/SnXG+kwb8xeFFZ9yAnCUr8kJ
	 2c1gobEoGoT31CoY4YJgWrZ6HHJXauZ95RPoFK3SZ37h9hYHRtUdQ6XxYI7VaAN0Ebs0w
	 0l0aC8F+tQjuxJixtKfBJX8bv4PRpfcUA2lohgrcHDSdEjymrDwAGG25loSKGfauDSx1P
	 c821s3hnPJjeIrDUfA9eMReLfLyMhYunNYmUIh8GHq3LkoqIhKhhPYC4cHNv4V6rx6wBV
	 z4i53uZcc2yTDWi2szr/SSGwT2cfVsOhKvy5VjDGb/0KD036j8w4mGieqpjB5+hOkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607365;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=35kbfsYlXjf+NCxu9Ca2owJIuX785ZytDy6/EMAhFL8=;
	b=1t7Ay7JHnnkzSa14OsKNsVIwsr7YAAOHxidV475z15cKIbPKxwoG0opgdY7ik/paO7Tf
	 pw82cfZ9v6kdC18FmQH3bYP44AvQMT2Lz5f8PuYLyp34EAGLgQGy9Dj97P74KMV+Kn3ce
	 cAfXpvEMOtpZa8rN6XOS9kVxk1tok0p0DTDVzBSCW6ziWASBuauppqTWytg4pt9YN4SHd
	 EbX5wvLFhIjoPIHmEQSGC8evAKREGEiC/w01dce1//a2b0/eYtvMcyBsfiuwP+q44Upid
	 I4+1TsnfquacgKjsFX2mbaKvMuZNvqKnGWLv1Jx6HlDtsfbiUWH1CU/4L8qkNiA6Zbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="PEj/haQc";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F3F606A338;
	Fri, 18 Dec 2026 15:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F3F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=PEj/haQc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=35kbfsYlXjf+NCxu9Ca2owJIuX785ZytDy6/EMAhFL8=; t=1797607363; x=1798816963; 
	b=PEj/haQcBGh6FRve3HOpea8gj6RQ+ZNhSJexIfNWd6nQnNp6+J7rksAhMJQxdxGucYsVj6iAdRU
	IJ+ltu0sbNoN9lZ27vhn2TtgDOauCKaz2znve8eQG5HJ38mOvdQDsWNT9Yfo1kt7TlkaK1inBdC9Z
	zMjBYpc7OZwynQHxM5YodCykXHbFjzogfuX4Mah/6UEALpQ3NZhBDgwe6G+Sn2y3tmaoxz5Vzplbb
	cMR7lX6p7GUztZHG9HwrhInR1eVdxKJLr16T/X+30JGyZisVBZRJk584CNAk5SPDleNiF4DApr9+4
	hL6lxW7h9aiTzj0GVHpvCLtgbNF51St29KHg==;
Date: Fri, 18 Dec 2026 16:22:38 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Michiel van Beers via B4 Relay
 <devnull+michielvanbeers.gmail.com@kernel.org>
Cc: michielvanbeers@gmail.com, Liam Girdwood <lgirdwood@gmail.com>, Mark
 Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Guenter
 Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, Pablo Mazzini
 <pmazzini@gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
Message-ID: <20261218162238.765007e8@kemnade.info>
In-Reply-To: <20261218-max17135-v3-1-812e15abee9d@gmail.com>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
	<20261218-max17135-v3-1-812e15abee9d@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:22:03 +0100
Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org> wrote:

[...]
> +      vcom:
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          The VCOM output. The voltage is negative; it is given as a
> +          positive magnitude from 500000 to 3050000 microvolts. If no
> +          voltage is given, the value preset in the non-volatile memory is
> +          used.
> +
> +        properties:
> +          vposneg-supply:
> +            description:
> +              The vposneg regulator of this chip.

it is hardwired internally, what about just adding .desc.supply_name
to the driver?

Regards,
Andreas
