Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749329;
	b=CcasFe8jLiO8q3KhQCIA0WHR1MDanaPmWZzyZ1IZiRGFOh+rNyQrUwcBFIO55Ti0RBkp
	 7XB844DsKS75F8nioquQsNI+Jyq2a7rCBBzoivJxbH2u7ayeHwy6pbiKPwt5CY6H2MGA7
	 VBpdTR4xv+lvy7BKtZ7eDa5okIvEL/JJZYq7xtT95IP4xpR8Jo/d9CO3CgzqdSSMHqqaq
	 QnuOK0fjgzOUrs3e3XZ78XrxSD6zFWV3QvM9dXjcD7L2ug2Bthl8DwNUnXOMl6oAqXnky
	 YOZN9bcc/5egEXhEAOxPgvn38NotXVbi/yiMzlVz4v/HXIfx6xQyzJKVo0bHCiN0yWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l/8wnkUiJTpasSmJZbpjqrWiCO9DRG8VhBbx3fvGt/8=;
	b=5gtezS8ykj9LF8QL2LRcO5GMDxetYKw1WM62UhinNmmNcYoww9/7Y9rHBogsrtjmg+8n
	 lKiFhgg0bK/WvhDyr8+onjnRGBiywQUr6EZlzp64DIMATPB3ZjYMFyCrtqkESQun3HnX2
	 FNItwkpeHH1b/Tbt9wdFegSNZW4B7R5EN6c5AATiApJW7DBRYYJdyyxtkNQ5L8Owj5Ie1
	 1XTZIcCtov2nldPNz+lKjco2vGSlmGczD1Z7gKxvTzhynSrAQOHOT5/pPd8Y2mSNRb5eM
	 m78JJ5g9qaOaoMyxU9/pDcP0VL66vBooYuxHhPhHOQDCXdt50cPxCEuyBSbP2MpoMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXDxemJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFDC606A687;
	Tue,  8 Dec 2026 17:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXDxemJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E239D1F00A10;
	Tue,  8 Dec 2026 17:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749329;
	bh=l/8wnkUiJTpasSmJZbpjqrWiCO9DRG8VhBbx3fvGt/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TXDxemJaqszoJf7HfhaSp+Sl3RDe9xpxeiKxXiHNnOyRpQeqAdDzu7S+Brr1rJt72
	 Aq0Ql1I06YwHWUbMqbLOP7BML2KBndOc3XUD2RkpwiBpSWsGJeOOnUMTRESBK9yXgs
	 euGMfFbBIut2EdNOxqaTe9mwNTlV7s9Id5q6Htl3Ved9nGXgmpRDDBkYpdF7i44tIE
	 9tIYB2EFLcZujkNbKUAdQ+pWRB5dBWMdoc/U7iX2LRcFAzDNC+SuN/WgaqNf8XtDHA
	 NyCBQXp4biRn+rPvQo/4ho1nS4Dx8KjqNOBmAJKwyeLZuP9omRjSS4Dnxhb7Qos5Yo
	 CTsSzCb2PX1PQ==
Date: Tue, 8 Dec 2026 11:02:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: rdunlap@infradead.org, devicetree@vger.kernel.org, conor+dt@kernel.org,
	linux@roeck-us.net, linux-hwmon@vger.kernel.org,
	debjit.ghosh@hpe.com, linux-doc@vger.kernel.org, corbet@lwn.net,
	krzk+dt@kernel.org, skhan@linuxfoundation.org
Subject: Re: [PATCH v3 3/3] dt-bindings: trivial-devices: add maxim,max20754
 compatible
Message-ID: <179674932710.958054.14533641359789758638.robh@kernel.org>
References: <20261202012744.2802478-1-dghosh@juniper.net>
 <20261202012744.2802478-4-dghosh@juniper.net>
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
In-Reply-To: <20261202012744.2802478-4-dghosh@juniper.net>


On Tue, 01 Dec 2026 17:27:44 -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> Add maxim,max20754 compatible to documentation.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> ---
> Changes in v3:
> - no changes to this patch
> Changes in v2:
> - changed subject to reflect trivial-devices instead of hwmon patch
> 
>  Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

