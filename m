Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575163;
	b=b+5Aul+CBJR7wyYskjCRSN51xHswO97cEFBTobpWquNteVxl35ES4crAcvlXW12kzxeF
	 fyP8TC9XUEdo/FGlAGz+Rlsff5n3Q0kVRIG39/S00OK98+xpmjI+vhMOqVrSolYiZLqT6
	 NgbdqPMNUzr+UK2dYdDpeZJj+4XVFAMMFnBpeDWeKzcFQtlFcEe0NiAdGV1NZqk37BIda
	 x86bbuexbHuYi5FBPML6vTUvZ4ZNKVa8eejQ01VrZe4cdmVFH2XIs7KpBjor7pDN6bzZp
	 zeWBkhEthFneB7/z4AfGYgvCAlInu+LCML0ZnIcHm+b1u9vvOPhDbwfXzoqpZ3NwJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1K4Xpoy7QDJNVPPFXvisFzOmLqKrrMjfbWkeJAjVDM4=;
	b=IjdYiC14LjhFvhSU5+iMVufF3Aoh9WPTjVYKnGR+BPKTKF/jCGVN4lNxhSlhfjH4iIXz
	 iWugVGXkgT623GcM8pFXqNzwFCm5p3xHnPj2poPWIBeAXOC2/wofpEAymtWbePUu34fpd
	 OFjKg0nHAqdAzfguRgeMbs0HnGl/ZyJVruyB2sv0NE4CIHHxAszNpMwCEZQb+b4EPeEPt
	 3QGuSIqcxkpBR+RnNG+B1nW7KDddUDBnGCqdUAcx0u2+8Gu5/cRX6dpPHkX+P5S14zdPv
	 7KRor0DFt4zQhzkc8+Vw0WQOkQXpXgjbQugTOx4K4bw+5EfXud+vRLdx3jpOzlElYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgFaZMAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17376606A32E;
	Fri, 18 Dec 2026 06:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgFaZMAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527AB1F000D9;
	Fri, 18 Dec 2026 06:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575162;
	bh=1K4Xpoy7QDJNVPPFXvisFzOmLqKrrMjfbWkeJAjVDM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IgFaZMAGHSsRnTBetHVREmUszDKuum2TQYBzrZGkth5B+wRXq0p24la35hexiM99j
	 1Tl4cNpaLu/MUFvNgU7N0h+8nUOefoZ3zCK9tCAENNayqQDAYphYHbISr12xlwLeW7
	 Bii0fHXpjdFFMStBvoZBkB3Q6qv64NVY0IVYmvdWdRRwhs4ZpyVjjs61J8Da4Bk8fB
	 w7xQaVTiax+Sw6ZW8SYy/aFFGay7Yw3F98wA0IwDPnCiv6+vnsNLW2B+MuxOzhhdzN
	 j8TcZc2e8+seQb/tLk2BnWqMj5nPPinyX2i784FJn6jnDhEirpngjop0+HJoPoJoqo
	 iHxD+65LhOqNA==
Date: Fri, 18 Dec 2026 07:25:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Charles Hsu <ythsu0511@gmail.com>, linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, Debjit Ghosh <debjit.ghosh@hpe.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: pmbus: Add mps,mpq8645p
 compatible
Message-ID: <20261218-amusing-umber-civet-f32f8c@quoll>
References: <20261213201746.4057929-1-dghosh@juniper.net>
 <20261213201746.4057929-2-dghosh@juniper.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213201746.4057929-2-dghosh@juniper.net>

On Sun, Dec 13, 2026 at 12:17:45PM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> The MPS MPQ8645P is a PMBus compatible synchronous buck converter and
> uses the same mps,vout-fb-divider-ratio-permille property (with
> contraints maximum 1023, default 706) as used for mps,mpq8785, so add
> mps,mpq8645p compatible to the existing schema.

I do not see how this explains Conor's question.

Best regards,
Krzysztof

