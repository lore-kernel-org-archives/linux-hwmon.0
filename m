Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756356;
	b=pVS2XqdVQaz4lnQg60ZviYNdNcSP2jnDdpLZQ0iTMB0pz10IZrx++8y/n0cEngCPXXsP
	 mpYWdo9HmUOM8qkMpvk0XO1sRKYD+FyIFin5HrA+RQA8B51miu78UNoK+uk4QHyYTMcYU
	 4jNF1r3wvFKE/lsi3k4upjnhwCprO/imNHAmUkK2Ere5TKXFslERfpbjuC4P7+DtsI2py
	 tS6sJJV5gGhdyVZoPQrkFa9AZKIU/MF8dcij5knLKuU8tVkA5Tdamw6l+aqNBtv7IBAc6
	 9Mcg0TSPr4cVU/vtiaaUGq/WC0vssIdxVLGg3bhoQBpUw7vYTGgEZiEHxRNTRzC22LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hXpBG9oq3Uax/Pv8uC40OsiV0RrPD8PRMweppmJCFew=;
	b=ea2qTlj0ZSqujjmYs5c0CJqf8vI8u/HQqzVPqLRkFoVdjF0CIdrlB8jrUvKn8NMz4CKy
	 OSekHdU0T76cGYDw86WYClDaYrO0cnI/s3sPoVvo2IPL/47x06wH+VzRK6jmRlUU7wutY
	 gXxv0RQm0Er1MvedroUxXODCHa8OmbNpdoA5kKwDDw1zL3YpgncZ4bdb4jeKet76M5KDT
	 Bz+8y90m8XOcf7EPSVk2cG8AGITNhi2DpDhg8FIv/gCKBchfzjFzcKXWxa3AgYbecx972
	 IP5cOGO9xNYkP2QijB4bjKVMdVQZHjOKOMjilPryO1UseCk5icV1zgewlrZa+jspK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As2gDyLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CB8606A686;
	Tue,  8 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As2gDyLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6751F0092B;
	Tue,  8 Dec 2026 18:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756356;
	bh=hXpBG9oq3Uax/Pv8uC40OsiV0RrPD8PRMweppmJCFew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=As2gDyLrYgL03VF9nJLEgHnE9u+1a+GdQnhMlnzujYKJRTK8NxiWyrCtL9V959fQg
	 h4Sph7h8+Ym8IaF+u2/tlNJXroM7ezWi7dx7e6mOcvZdZNxzbUil1z/crsNcc6ynIx
	 5COSCjrcMGZ4DQw4/dqDsT+TO2Np+6ODcd3/q00nYAoaHTFeR76+0sv9sBAqNStmvF
	 QkTN/Y1L+XFlaA4Trd04Z9vsu7EZeNOP/Y9bvnJFpSyjkjPt+dTMZujgz+tw/a6vPi
	 bAJbMgWi/S+C1BK32q+l/aPYgUeM69uBIa/GSJLeDvUVlLuTlncgOzvGaItStTg0oI
	 N9PshylKtLBAQ==
Date: Tue, 8 Dec 2026 12:59:14 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Andreas Kemnade <andreas@kemnade.info>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Pablo Mazzini <pmazzini@gmail.com>, Mark Brown <broonie@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>, devicetree@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 1/3] regulator: dt-bindings: Add Maxim MAX17135
Message-ID: <179675635399.1881602.15550756741801568310.robh@kernel.org>
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-1-beae6b70d575@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-max17135-v1-1-beae6b70d575@gmail.com>


On Wed, 02 Dec 2026 17:43:38 +0100, Michiel van Beers wrote:
> The MAX17135 is a power management IC for E-paper displays. It provides
> the source and gate driver rails, a VCOM amplifier with a non-volatile
> preset and a temperature sensor.
> 
> Describe the whole chip, including the pins and settings that a first
> driver does not use yet.
> 
> Signed-off-by: Michiel van Beers <michielvanbeers@gmail.com>
> ---
>  .../bindings/regulator/maxim,max17135.yaml         | 155 +++++++++++++++++++++
>  1 file changed, 155 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

