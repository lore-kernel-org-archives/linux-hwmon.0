Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894962;
	b=rprHC8ZsR2lZXY/UdonEs1jePyhtmWcwcbCvFOa1cuVyVtGwUPXY3EAY4BQWG4940SGC
	 z4giv8IJuZr3jeStHFM5rUoMq/4q5RGnADfNovdYIM7z8KM7D/whfmqDD3v1KHXk30n9O
	 7OMfJ4aEJuoLJg59Qe8b4nZg2MqGlcJPa8Z6PkbV4H5mENJi/yKXPIgy/lLK9Eys8kMa7
	 gBih/hYDqAhWBSrdH9v4GZUyUx5ShsmjapHu1lOSdj6L6umaYAmN9k1DtzxqwTHkPB7JF
	 NS1Cec5phX6wR+UwBFHp2PeTSPmUA1HaUfZ151h0EPgGyi022gTjuHNQ3WnFlXRnvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X9uHsNFYZUOzqJAF4Qq0HySbtC2X6zHPqL1YMkCcRRk=;
	b=Zx0fXpMtYHbY7idR3DEfClhWI3CtTBJmgREIyOoJsaHuzx+QQQeqeeraoEfZo+WDibBu
	 dwVgToJ8D9CrfCK3+iULLh3I+X5ZrzNUEQqirR8G1WjrEKHU286fgyl6g94iuxJSrtFGg
	 Be26R9scyIWJs8C83Hh3tWc/i2xyyqYf4BIPlaQigAmcWA9y5+M+ocTocFVi5DnKes8uZ
	 Ta4RP4lFlc/jvqRJmDL4gcH7nrdk8FB4bCUTHrGUGl2sZQwJBiX/0hbxH430YYcoeDrWv
	 vBCl4QddoQdQ1nHvnCHD2OmlKeuwOpsTuSG8GtPI3qzXecgBgtKXNSboFs6gKRx9mzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYKALLDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54898606A31A;
	Thu, 10 Dec 2026 09:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYKALLDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053E31F0092B;
	Thu, 10 Dec 2026 09:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894961;
	bh=X9uHsNFYZUOzqJAF4Qq0HySbtC2X6zHPqL1YMkCcRRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QYKALLDN4X7DEkPY1dnSB4hVjASDgcInZW7Xd23baCh6eZmC6eMXQ8udVcwMO+ww4
	 IxaJxi3f8PrAfJMZJb849TgHubpOqD4eBE2bsGYHww9hPuF/TT0RgHd8DE3URQJ0Oz
	 56gdDn7ZuxUOXjPXsW3Xg3uzN4MGD8UIGPcg3eqYQa5OEVHW2UJiEApAWLnFpqi+Tc
	 LyCcP+r1zzFZemf7kCTF3rMsMeoTizvrcsGiJMvmP6Wplp61ZDhtRmz+jhgYCgG1LN
	 Ql4SzyHFdo5s0k8l3dkaEzJq1YkEeMy9iOOd3+NQtgEdwiRcFLUC8AWjy5iJ2nsgXj
	 Lag/3dsJsNqhA==
Date: Thu, 10 Dec 2026 10:29:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: hsyemail2@gmail.com
Cc: Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Message-ID: <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
 <20261203084635.5694-2-syhuang3@nuvoton.com>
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
In-Reply-To: <20261203084635.5694-2-syhuang3@nuvoton.com>

On Thu, Dec 03, 2026 at 04:46:34PM +0800, hsyemail2@gmail.com wrote:
>  required:
>    - compatible
>    - reg
> @@ -105,3 +118,13 @@ examples:
>          ti,beta-compensation = <0x7>;
>        };
>      };
> +  - |
> +    i2c {
> +      #address-cells = <1>;
> +      #size-cells = <0>;
> +
> +      sensor@4d {
> +        compatible = "nuvoton,nct7719w";

No need for new example. Also, Sashiko comments were not answered so
dropping from DT patchwork.

Best regards,
Krzysztof

