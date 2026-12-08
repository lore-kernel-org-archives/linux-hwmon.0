Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749408;
	b=X8U2jPygKymDfp4PUJfhH4l8RuyNQ3eDhikh1WVal1S/DG60SVFbVJXySqrkFHHYCdmD
	 WKL742bjeYDC503uPLMrL+GlDWoH5hhIgTwbqW+SuGyue63gZAb8HknSArc8BUxbWsUZg
	 +QXbokJdO8L69woKc+meTTGlyQWf6/UodTo3otFwa8bUrUrd50nmnTqcQskTMGD204wQC
	 CbfG/lB1Rw351efB4PDSD4tW+cW3Bj1EvzMnO392wLsb4xTdQeWqvxPjRqnAEvP4EYPWN
	 6f5oxhAvwS2THOknPG4ODJcrI5/bfVVL1yIIvv8S6q0X50BoJd8LrM7oZrAiGFFO1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749408;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2nRPNFYlFYjRIpWYLOb7is03F9PALWDQfBmh+4b+b0U=;
	b=MrwCuBJz65jtfsN5rdiM+CNAGdIqDdDRAosGYxnuFYHXXD8il87yEbm2uvKbe3Ov8pT4
	 M+NsHDZEf0Iccr0DhIcmMg8H/Db5nP+7fYjB2Z9JNtF+Dzr0XIP4g5n/7rtCG0HOIfQCS
	 J1cCCHs/LnVptcncsM/M9l40bfldweU5rGMJgRkc6Zg6rulfem4b2iePmZtSQnAPcpS71
	 P59gSCJOZl41Jl323Pw9UXM/ij02r2pF6+pg/LoLFr4qwwfcLGkqOLraSYxo2gwk6ZQxq
	 LZsHaiQwKY78/XU/W0jhcQNrE3FaNe+6Dq80fuH4HA/w4Bb8RXpv0Wb9F+BoDQG7lNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCxey9CU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44325606A333;
	Tue,  8 Dec 2026 17:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCxey9CU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2D91F0092B;
	Tue,  8 Dec 2026 17:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749408;
	bh=2nRPNFYlFYjRIpWYLOb7is03F9PALWDQfBmh+4b+b0U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCxey9CU/Du6RFbpGx258kj+tcaRlQygvcsi1z7oLpl7OuhIlHq1nJn9O9bCwmkLN
	 +1WwIjA4h8vM8IBVn5N4iss9IVbnRgoGp+xjp5/ekrrfIqGDB5UN45TpYbM6AF+bqF
	 gDVaf4YZ5eVvTMoZvKHoc25r/Wf1Ft9OGcOOc2d55MyV3GWAGyEOhPQsK8RlolHmMU
	 Cy5JAJShztLGJNS3HnyE0VpNGH4VtJu1FgdfQYgHVwUTykflDKoCm/6RmZIc3ISmw3
	 a8EynHPkcdiK+Qlrh9GcZta5j0e0Sh8M3kZBs4LQGn1R3GHPd5uoVVPGXOjP1TZNJr
	 tgbqpx0cUwNwg==
Date: Tue, 8 Dec 2026 11:03:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: cy_huang@richtek.com
Cc: Colin Huang <u8813345@gmail.com>, linux-doc@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	linux-kernel@vger.kernel.org,
	Ziming Zhu <ziming.zhu@silergycorp.com>,
	Wensheng Wang <wenswang@yeah.net>, lucas_tsai@richtek.com,
	Ashish Yadav <ashish.yadav@infineon.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Charles Hsu <hsu.yungteng@gmail.com>, linux-hwmon@vger.kernel.org,
	Vincent Jardin <vjardin@free.fr>,
	Randy Dunlap <rdunlap@infradead.org>, oliver_tai@richtek.com,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Carlos Jones Jr <carlosjr.jones@analog.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, devicetree@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	Sanman Pradhan <psanman@juniper.net>,
	Brian Chiang <chiang.brian@inventec.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek
 RTQ2886B support
Message-ID: <179674940577.960165.6386929556162699327.robh@kernel.org>
References: <cover.1796191594.git.cy_huang@richtek.com>
 <3232ef067b6d4dd6028fe47c1906031aa7e01dce.1796191596.git.cy_huang@richtek.com>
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
In-Reply-To: <3232ef067b6d4dd6028fe47c1906031aa7e01dce.1796191596.git.cy_huang@richtek.com>


On Wed, 02 Dec 2026 14:13:05 +0800, cy_huang@richtek.com wrote:
> From: ChiYuan Huang <cy_huang@richtek.com>
> 
> Add a Devicetree binding schema for the Richtek RTQ2886B PMBus
> buck regulator.
> 
> The RTQ2880B and RTQ2882B are register-compatible derivatives of the
> RTQ2886B and use "richtek,rtq2886b" as a fallback compatible string.
> 
> Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>
> ---
>  .../hwmon/pmbus/richtek,rtq2886b.yaml         | 60 +++++++++++++++++++
>  1 file changed, 60 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

